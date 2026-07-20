# University of Helsinki HPC wiki snapshot

This directory mirrors the current Markdown pages from the official
[University of Helsinki HPC wiki](https://version.helsinki.fi/it-for-science/hpc/-/wikis/home). The wiki requires authentication; this local
copy is an offline snapshot and may become stale. See [UPSTREAM.md](UPSTREAM.md) for provenance.

Content SHA-256: `ea00748c1725e3481ab4b53a5cd880b725adb5028e781f80409913468a9f65ce`

Refresh date: `2026-07-20` (UTC)

## Refreshing the snapshot

Export the official wiki API response using an authenticated session, then run:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh \
  --source-json /path/to/uh-hpc-wikis.json \
  --assets-dir /path/to/uh-hpc-uploads
```

Alternatively, provide a GitLab access token without saving it in the repository:

```bash
UH_GITLAB_TOKEN=... skills/helsinki-hpc-csc-manual/scripts/sync-uh-hpc-wiki.sh
```

Review additions, modifications, renames, deletions, and referenced `uploads/` assets before
committing. Re-running the script with identical source content is idempotent.
