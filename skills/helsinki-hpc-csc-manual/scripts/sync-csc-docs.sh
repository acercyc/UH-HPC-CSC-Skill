#!/usr/bin/env bash

set -euo pipefail

readonly UPSTREAM_URL="https://github.com/CSCfi/csc-user-guide.git"
readonly UPSTREAM_BRANCH="master"
readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SKILL_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly DEST_DIR="${SKILL_DIR}/csc-docs"

usage() {
  printf 'Usage: %s [--source PATH]\n' "$(basename -- "$0")"
  printf '\nWithout --source, clone the official CSC repository from GitHub.\n'
  printf 'With --source, sync from an existing csc-user-guide checkout.\n'
}

source_dir=""
case "${1:-}" in
  "")
    ;;
  --source)
    if [[ $# -ne 2 ]]; then
      usage >&2
      exit 2
    fi
    source_dir="$2"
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

temp_dir=""
cleanup() {
  if [[ -n "${temp_dir}" && -d "${temp_dir}" ]]; then
    rm -rf -- "${temp_dir}"
  fi
}
trap cleanup EXIT

if [[ -z "${source_dir}" ]]; then
  temp_dir="$(mktemp -d "${TMPDIR:-/tmp}/csc-user-guide.XXXXXX")"
  git clone --quiet --depth 1 --branch "${UPSTREAM_BRANCH}" \
    "${UPSTREAM_URL}" "${temp_dir}/csc-user-guide"
  source_dir="${temp_dir}/csc-user-guide"
fi

source_dir="$(cd -- "${source_dir}" && pwd)"
if [[ ! -d "${source_dir}/docs" || ! -f "${source_dir}/LICENSE.txt" ]]; then
  printf 'error: %s is not a csc-user-guide checkout\n' "${source_dir}" >&2
  exit 1
fi

upstream_commit="$(git -C "${source_dir}" rev-parse HEAD)"
upstream_commit_date="$(git -C "${source_dir}" show -s --format=%cI HEAD)"
sync_date="$(date -u +%Y-%m-%d)"

# Preserve the original refresh date when re-running against the same commit.
if [[ -f "${DEST_DIR}/UPSTREAM.md" ]] \
  && grep -Fq -- "Commit: \`${upstream_commit}\`" "${DEST_DIR}/UPSTREAM.md"; then
  existing_date="$(sed -n 's/^- Synced: `\([^`]*\)`$/\1/p' "${DEST_DIR}/UPSTREAM.md")"
  if [[ -n "${existing_date}" ]]; then
    sync_date="${existing_date}"
  fi
fi

mkdir -p -- "${DEST_DIR}"
rsync -a --delete \
  --exclude README.md \
  --exclude LICENSE.txt \
  --exclude UPSTREAM.md \
  "${source_dir}/docs/" "${DEST_DIR}/"
cp -- "${source_dir}/LICENSE.txt" "${DEST_DIR}/LICENSE.txt"

metadata_file="$(mktemp "${TMPDIR:-/tmp}/csc-upstream.XXXXXX")"
cat >"${metadata_file}" <<EOF
# CSC documentation upstream

- Repository: ${UPSTREAM_URL}
- Branch: \`${UPSTREAM_BRANCH}\`
- Commit: \`${upstream_commit}\`
- Upstream commit date: \`${upstream_commit_date}\`
- Synced: \`${sync_date}\` (UTC)
- Mirrored path: \`docs/\`

The bundled English documentation is a snapshot. The upstream \`${UPSTREAM_BRANCH}\` branch and
the live site at https://docs.csc.fi are authoritative. The automatically generated Finnish
translation is not included.
EOF
mv -- "${metadata_file}" "${DEST_DIR}/UPSTREAM.md"

readme_file="$(mktemp "${TMPDIR:-/tmp}/csc-readme.XXXXXX")"
cat >"${readme_file}" <<EOF
# CSC documentation snapshot

This directory mirrors the English \`docs/\` tree from the official
[CSCfi/csc-user-guide](${UPSTREAM_URL}) repository. The live manual is
[Docs CSC](https://docs.csc.fi).

Pinned upstream commit: \`${upstream_commit}\`

Refresh date: \`${sync_date}\` (UTC)

The upstream \`${UPSTREAM_BRANCH}\` branch is authoritative. This local copy is an offline snapshot
for agent retrieval and may become stale. It includes the complete English documentation tree and
referenced assets, but not the automatically generated Finnish translation. See
[UPSTREAM.md](UPSTREAM.md) for provenance and [LICENSE.txt](LICENSE.txt) for the upstream CC-BY-4.0
license.

## Refreshing the snapshot

From the repository root, run:

\`\`\`bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh
\`\`\`

To use an existing upstream checkout without downloading it again:

\`\`\`bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh --source /path/to/csc-user-guide
\`\`\`

Review all additions, modifications, and deletions before committing the refreshed snapshot.
Running the script again against the same upstream commit is idempotent.
EOF
mv -- "${readme_file}" "${DEST_DIR}/README.md"

printf 'Synced CSC docs from %s at %s\n' "${UPSTREAM_URL}" "${upstream_commit}"
