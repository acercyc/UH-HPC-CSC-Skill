# UH-HPC-CSC-Skill

AI agent skills for two Finnish HPC ecosystems:

1. **University of Helsinki HPC (Turso)** – UH’s federated cluster (`turso.cs.helsinki.fi`). Manual: [version.helsinki.fi/it-for-science/hpc/-/wikis/home](https://version.helsinki.fi/it-for-science/hpc/-/wikis/home)
2. **CSC** – National IT center for science; supercomputers (Puhti, Mahti, Roihu, LUMI), cloud, and data services. Manual: [docs.csc.fi](https://docs.csc.fi)

Skills answer questions, point to the right parts of these manuals, and help the agent work in the HPC environment (e.g. scripts, job files, configs).

**Folder layout:** The skill is a self-contained bundle under `skills/helsinki-hpc-csc-manual/`. It contains the skill file (`SKILL.md`) and the manual copies: `hpc-wiki/` (the current Markdown pages and referenced assets from the authenticated UH HPC GitLab wiki) and `csc-docs/` (the complete English `docs/` tree from [CSCfi/csc-user-guide](https://github.com/CSCfi/csc-user-guide)). Each snapshot records its provenance in `UPSTREAM.md`. Refresh UH with `scripts/sync-uh-hpc-wiki.sh` and CSC with `scripts/sync-csc-docs.sh`. You can copy or symlink the skill folder into an agent's supported skills location.
