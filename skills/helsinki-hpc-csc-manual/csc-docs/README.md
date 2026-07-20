# CSC documentation snapshot

This directory mirrors the English `docs/` tree from the official
[CSCfi/csc-user-guide](https://github.com/CSCfi/csc-user-guide.git) repository. The live manual is
[Docs CSC](https://docs.csc.fi).

Pinned upstream commit: `19b481ea9246603eb27ef943db8a9ff922f2b033`

Refresh date: `2026-07-20` (UTC)

The upstream `master` branch is authoritative. This local copy is an offline snapshot
for agent retrieval and may become stale. It includes the complete English documentation tree and
referenced assets, but not the automatically generated Finnish translation. See
[UPSTREAM.md](UPSTREAM.md) for provenance and [LICENSE.txt](LICENSE.txt) for the upstream CC-BY-4.0
license.

## Refreshing the snapshot

From the repository root, run:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh
```

To use an existing upstream checkout without downloading it again:

```bash
skills/helsinki-hpc-csc-manual/scripts/sync-csc-docs.sh --source /path/to/csc-user-guide
```

Review all additions, modifications, and deletions before committing the refreshed snapshot.
Running the script again against the same upstream commit is idempotent.
