# Documentation maintenance procedure

Use this procedure whenever refreshing `csc-docs/`, `hpc-wiki/`, or both. The two bundles have
different upstreams and access methods; update and verify them independently.

## 1. Preflight

1. Read `SKILL.md`, `references/update-history.md`, both snapshot `README.md` files, and both
   `UPSTREAM.md` files.
2. Run `git status --short`. Preserve all existing user changes and identify the baseline for the
   bundle being updated.
3. Confirm the requested scope: CSC, UH HPC, or both. Do not change the other documentation tree
   during a single-source refresh.
4. Confirm required tools: `git`, `rsync`, `jq`, `curl`, and `shasum`.
5. Establish source access before changing files. CSC is public. The UH GitLab wiki requires an
   authenticated session or access token; do not assume that a visible web page implies terminal
   Git access.

## 2. Refresh CSC

The source of truth is the `master` branch of
`https://github.com/CSCfi/csc-user-guide.git`. The live site at `https://docs.csc.fi` is for
validation, not scraping.

From the repository root, run:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh
```

To reuse an inspected checkout:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh \
  --source /path/to/csc-user-guide
```

The script must mirror the complete upstream English `docs/` tree, remove files deleted upstream,
copy the upstream CC-BY-4.0 license, exclude the generated Finnish translation, and record the exact
upstream commit and synchronization date.

## 3. Refresh UH HPC

The source of truth is the authenticated GitLab wiki at
`https://version.helsinki.fi/it-for-science/hpc/-/wikis/home`.

Preferred token-based refresh:

```bash
UH_GITLAB_TOKEN=... \
  skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh
```

Never save or commit the token.

### In-app browser fallback

Use this fallback whenever a token is unavailable, terminal Git/API authentication fails, or the
UH GitLab wiki is accessible only through the user's authenticated browser session:

1. Open the UH HPC wiki in the in-app browser. If the session is not authenticated, ask the user
   to log in and wait until they confirm that the wiki is visible.
2. In that same authenticated browser session, request the official GitLab Wiki API endpoint with
   `with_content=1`:

```text
https://version.helsinki.fi/api/v4/projects/it-for-science%2Fhpc/wikis?with_content=1&per_page=100
```

3. Save the complete JSON response to a temporary file. Do not copy rendered page HTML and do not
   scrape pages individually.
4. Extract every relative `uploads/...` reference from the exported Markdown and download each
   asset through the same authenticated browser session. Preserve the relative paths beneath one
   temporary uploads directory.
5. Confirm the JSON contains every current wiki page and that every referenced local asset was
   downloaded. Then run:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh \
  --source-json /path/to/uh-hpc-wikis.json \
  --assets-dir /path/to/uh-hpc-uploads
```

The GitLab wiki API does not expose the wiki repository commit SHA. Pin the deterministic content
SHA-256 recorded by the script instead. Do not substitute page timestamps or a guessed commit.
If the in-app browser or authenticated API endpoint is unavailable, stop before changing the
snapshot and report the access blocker. Never use an unauthenticated partial export as a refresh.

## 4. Review the update

1. Inspect `git status --short`, `git diff --stat`, file deletions, type changes, and untracked
   files for the updated bundle.
2. Treat upstream renames as delete/add pairs unless Git recognizes them. Update `SKILL.md` routing
   only if a referenced path or service name changed.
3. Inspect unexpectedly large or binary additions. Confirm every bundled binary is referenced by
   current documentation.
4. Search current operational topics: access, storage, Slurm/batch jobs, GPUs, migrations,
   retirement notices, service availability, quotas, partitions, and support channels.
5. Preserve upstream wording and formatting. Record malformed links or other upstream defects in
   the handoff; do not silently rewrite the mirrored source.

## 5. Record the content changes

After reviewing the diff, prepend one entry to `references/update-history.md` for each refreshed
source. Keep this single reverse-chronological history outside `csc-docs/` and `hpc-wiki/` so it
does not interfere with mirror comparisons or clutter the source snapshots.

Each entry must contain:

1. Source name, refresh date, and exact pinned upstream identity (Git commit for CSC; deterministic
   content SHA-256 for UH HPC).
2. The previous bundled identity, or `unknown` if the older snapshot did not record one.
3. A short content-level summary: new or materially changed services, procedures, commands,
   limits, migration/retirement guidance, and support information.
4. Important page or topic renames and upstream deletions.
5. Known upstream defects that affect use of the snapshot.

Derive the entry from the actual before/after diff. Do not claim that formatting-only changes are
new guidance, and do not use file counts as a substitute for explaining what changed. If there is
no substantive content change, say so explicitly. Do not edit older entries except to correct a
factual error.

## 6. Verify

1. Run the same sync command a second time with the same source and confirm it changes no files.
2. Compare the CSC tree byte-for-byte with upstream `docs/`, allowing only `README.md`,
   `UPSTREAM.md`, and `LICENSE.txt`. Compare every UH Markdown file with its API `content` field and
   confirm the page counts match.
3. Check relative Markdown links and verify every referenced local image or asset exists. Distinguish
   real failures from malformed links already present upstream.
4. Confirm the other documentation bundle did not change during a single-source refresh.
5. Run:

```bash
python3 /Users/acer/.codex/skills/.system/skill-creator/scripts/quick_validate.py \
  skills/helsinki-hpc-csc-manual
```

6. Run `git diff --check` on locally maintained files. If mirrored upstream files contain whitespace
   defects, preserve their bytes and document that distinction.

## 7. Finish

Report the upstream identity, refresh date, page/file and asset counts, important additions,
renames and deletions, validation results, known upstream defects, and whether changes remain
uncommitted. Confirm that the update-history entry was added. Do not stage, commit, push, or open a
pull request unless explicitly requested.
