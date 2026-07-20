#!/usr/bin/env bash

set -euo pipefail

readonly UPSTREAM_SITE="https://version.helsinki.fi/it-for-science/hpc/-/wikis/home"
readonly API_URL="https://version.helsinki.fi/api/v4/projects/it-for-science%2Fhpc/wikis?with_content=1&per_page=100"
readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SKILL_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly DEST_DIR="${SKILL_DIR}/hpc-wiki"

usage() {
  printf 'Usage: %s [--source-json PATH] [--assets-dir PATH]\n' "$(basename -- "$0")"
  printf '\nWith --source-json, sync from an authenticated GitLab wiki API export.\n'
  printf 'With --assets-dir, mirror a directory of referenced wiki uploads.\n'
  printf 'Without it, UH_GITLAB_TOKEN must contain a GitLab token with read access.\n'
}

source_json=""
assets_dir=""
using_token=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --source-json|--assets-dir)
      if [[ $# -lt 2 ]]; then
        usage >&2
        exit 2
      fi
      if [[ "$1" == "--source-json" ]]; then
        source_json="$2"
      else
        assets_dir="$2"
      fi
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      exit 2
      ;;
  esac
done

temp_dir="$(mktemp -d "${TMPDIR:-/tmp}/uh-hpc-wiki.XXXXXX")"
cleanup() {
  rm -rf -- "${temp_dir}"
}
trap cleanup EXIT

if [[ -z "${source_json}" ]]; then
  if [[ -z "${UH_GITLAB_TOKEN:-}" ]]; then
    printf 'error: set UH_GITLAB_TOKEN or pass --source-json PATH\n' >&2
    exit 1
  fi
  source_json="${temp_dir}/wiki.json"
  using_token=true
  curl --fail --silent --show-error \
    --header "PRIVATE-TOKEN: ${UH_GITLAB_TOKEN}" \
    --output "${source_json}" "${API_URL}"
fi

source_json="$(cd -- "$(dirname -- "${source_json}")" && pwd)/$(basename -- "${source_json}")"
if ! jq -e 'type == "array" and length > 0 and all(.[]; .format == "markdown" and (.slug | type == "string") and (.content | type == "string"))' "${source_json}" >/dev/null; then
  printf 'error: %s is not a valid UH HPC wiki API export\n' "${source_json}" >&2
  exit 1
fi

render_dir="${temp_dir}/rendered"
mkdir -p -- "${render_dir}"
page_count="$(jq 'length' "${source_json}")"
for ((index = 0; index < page_count; index++)); do
  slug="$(jq -r ".[${index}].slug" "${source_json}")"
  if [[ ! "${slug}" =~ ^[A-Za-z0-9._\&-]+$ ]]; then
    printf 'error: unsafe wiki slug: %s\n' "${slug}" >&2
    exit 1
  fi
  jq -j ".[${index}].content" "${source_json}" >"${render_dir}/${slug}.md"
done

if [[ "${using_token}" == true ]]; then
  assets_dir="${temp_dir}/uploads"
  mkdir -p -- "${assets_dir}"
  while IFS= read -r asset_path; do
    [[ -z "${asset_path}" ]] && continue
    if [[ ! "${asset_path}" =~ ^uploads/[A-Za-z0-9._/-]+$ ]]; then
      printf 'error: unsafe wiki asset path: %s\n' "${asset_path}" >&2
      exit 1
    fi
    asset_rel="${asset_path#uploads/}"
    mkdir -p -- "${assets_dir}/$(dirname -- "${asset_rel}")"
    curl --fail --silent --show-error \
      --header "PRIVATE-TOKEN: ${UH_GITLAB_TOKEN}" \
      --output "${assets_dir}/${asset_rel}" \
      "https://version.helsinki.fi/it-for-science/hpc/-/wikis/${asset_path}"
  done < <(rg -o 'uploads/[^) }"]+' "${render_dir}"/*.md | sed 's/^[^:]*://' | sort -u)
fi

manifest_sha256="$(jq -S '[.[] | {slug, title, format, content}] | sort_by(.slug)' "${source_json}" | shasum -a 256 | awk '{print $1}')"
sync_date="$(date -u +%Y-%m-%d)"
if [[ -f "${DEST_DIR}/UPSTREAM.md" ]] \
  && grep -Fq -- "Content SHA-256: \`${manifest_sha256}\`" "${DEST_DIR}/UPSTREAM.md"; then
  existing_date="$(sed -n 's/^- Synced: `\([^`]*\)`.*$/\1/p' "${DEST_DIR}/UPSTREAM.md")"
  if [[ -n "${existing_date}" ]]; then
    sync_date="${existing_date}"
  fi
fi

mkdir -p -- "${DEST_DIR}"
rsync -a --delete \
  --exclude README.md \
  --exclude UPSTREAM.md \
  --exclude uploads/ \
  "${render_dir}/" "${DEST_DIR}/"

if [[ -n "${assets_dir}" ]]; then
  assets_dir="$(cd -- "${assets_dir}" && pwd)"
  mkdir -p -- "${DEST_DIR}/uploads"
  rsync -a --delete "${assets_dir}/" "${DEST_DIR}/uploads/"
else
  printf 'warning: no --assets-dir supplied; preserving the existing uploads cache\n' >&2
fi

metadata_file="${temp_dir}/UPSTREAM.md"
cat >"${metadata_file}" <<EOF
# University of Helsinki HPC wiki upstream

- Wiki: ${UPSTREAM_SITE}
- API: ${API_URL}
- Content SHA-256: \`${manifest_sha256}\`
- Pages: \`${page_count}\`
- Synced: \`${sync_date}\` (UTC)

This directory is a snapshot of the current Markdown pages returned by the official authenticated
GitLab wiki API. GitLab does not expose the wiki repository commit SHA through this API, so the
canonicalized page content is pinned with the SHA-256 value above. The live wiki is authoritative.
Files under \`uploads/\` are locally cached copies of assets referenced by these pages.
EOF
mv -- "${metadata_file}" "${DEST_DIR}/UPSTREAM.md"

readme_file="${temp_dir}/README.md"
cat >"${readme_file}" <<EOF
# University of Helsinki HPC wiki snapshot

This directory mirrors the current Markdown pages from the official
[University of Helsinki HPC wiki](${UPSTREAM_SITE}). The wiki requires authentication; this local
copy is an offline snapshot and may become stale. See [UPSTREAM.md](UPSTREAM.md) for provenance.

Content SHA-256: \`${manifest_sha256}\`

Refresh date: \`${sync_date}\` (UTC)

## Refreshing the snapshot

Export the official wiki API response using an authenticated session, then run:

\`\`\`bash
skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh \\
  --source-json /path/to/uh-hpc-wikis.json \\
  --assets-dir /path/to/uh-hpc-uploads
\`\`\`

Alternatively, provide a GitLab access token without saving it in the repository:

\`\`\`bash
UH_GITLAB_TOKEN=... skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh
\`\`\`

Review additions, modifications, renames, deletions, and referenced \`uploads/\` assets before
committing. Re-running the script with identical source content is idempotent.
EOF
mv -- "${readme_file}" "${DEST_DIR}/README.md"

printf 'Synced %s UH HPC wiki pages (content SHA-256 %s)\n' "${page_count}" "${manifest_sha256}"
