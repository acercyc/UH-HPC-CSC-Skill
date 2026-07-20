---
name: helsinki-hpc-csc-manual
description: Use when the user asks about or requests work involving University of Helsinki HPC (Turso), CSC (Puhti, Mahti, Roihu, LUMI), CSC cloud/data (Pouta, Allas), accounts, jobs, storage, Finnish HPC in general, or refreshing and maintaining the bundled UH/CSC documentation. Answer questions and perform HPC-related tasks using the local hpc-wiki and csc-docs; cite specific files/sections, suggest the live docs for current information, and follow the bundled maintenance procedure for updates.
---

# Helsinki HPC / CSC manual

## Which manual to use

Both **hpc-wiki** and **csc-docs** live in the same folder as this SKILL.md.

- **UH / Turso:** Use the **hpc-wiki** folder. Covers Turso, HILE, access, Garage support, software modules, basic usage, parallel processing, Open On Demand, storage, interoperability, and containers. Start at hpc-wiki/home.md and read hpc-wiki/UPSTREAM.md for snapshot provenance.
- **CSC (national):** Use the **csc-docs** folder. Covers accounts, Puhti/Mahti/Roihu/LUMI, cloud (Pouta, Pukki, Rahti, Satama), data (Allas, sensitive data), support, apps, and FirecREST. Start at csc-docs/index.md and search the relevant topic folder. Read csc-docs/UPSTREAM.md for the snapshot revision.

## How to answer

- Prefer answering from the relevant local markdown files (read or search the hpc-wiki or csc-docs subfolders of this skill as needed).
- Cite specific files and, when useful, section headings (e.g. hpc-wiki/2.0-Access.md, csc-docs/computing/connecting/ssh-keys.md).
- For "latest" or "official" info, add a short note and link to the live manual: [UH HPC Wiki](https://version.helsinki.fi/it-for-science/hpc/-/wikis/home) or [docs.csc.fi](https://docs.csc.fi).
- Treat retirement notices, migration deadlines, service availability, limits, and partition details as time-sensitive. Verify them against the live manual even when the local snapshot contains an answer.

## Working in the HPC environment

- When the user asks the agent to produce or modify HPC-related artifacts (Slurm scripts, SSH/config snippets, module loads, storage/Allas commands, container or app setup, etc.), consult the relevant hpc-wiki or csc-docs pages so that commands, options, partition names, paths, and conventions match the target system (Turso vs Puhti/Mahti/LUMI, etc.).
- Cite or mention the manual sections used so the user can verify or follow up.

## Scope

- Use this skill for (a) questions clearly about UH HPC (Turso/HILE) or CSC services, or (b) tasks that involve doing work in those environments. Do not force it for unrelated topics.

## Where to look

| Topic                        | Prefer   | Key paths                                           |
| ---------------------------- | -------- | --------------------------------------------------- |
| Turso access, SSH, accounts  | hpc-wiki | 2.0-Access.md, 1.0-Support-Functions.md             |
| Turso storage, Lustre, Vakka | hpc-wiki | 7.0-Working-Storage-User-Guide.md, 8.0-Interoperability-&-Compatibilities.md |
| Turso jobs, Slurm, GPU       | hpc-wiki | 4.0-Basic-User-Guide.md, 5.0-Parallel-Processing.md |
| CSC accounts, MyCSC, BUs     | csc-docs | accounts/                                           |
| Puhti/Mahti/Roihu/LUMI       | csc-docs | computing/                                          |
| Allas, data                  | csc-docs | data/                                               |
| CSC cloud (Pouta, etc.)      | csc-docs | cloud/                                              |

## Maintaining the documentation snapshots

Before refreshing either snapshot, read [references/maintenance.md](references/maintenance.md)
completely and follow its preflight, source-specific sync, review, verification, and handoff
procedure. Do not improvise a page-by-page copy or mix the two upstream sources.

Every completed refresh must also prepend a concise entry to
[references/update-history.md](references/update-history.md). Compare documentation content with
the immediately preceding bundled snapshot; do not describe only file counts or sync mechanics.

- Refresh CSC with `scripts/sync-csc-docs.sh`. Treat the official `CSCfi/csc-user-guide`
  `master` branch as authoritative and mirror only its English `docs/` tree.
- Refresh UH with `scripts/sync-uh-hpc-wiki.sh`. Authenticate before attempting the update and
  include both the current Markdown API export and every referenced `uploads/` asset. Prefer an
  access token; if token or terminal access is unavailable, use the in-app browser fallback in
  `references/maintenance.md` and ask the user to log in when required.

Never rewrite upstream documentation to make it cleaner. Preserve upstream bytes and report
upstream defects separately. Update this routing file only when current service names, paths, or
topic locations actually changed.
