---
name: helsinki-hpc-csc-manual
description: Use when the user asks about or requests work involving University of Helsinki HPC (Turso), CSC (Puhti, Mahti, Roihu, LUMI), CSC cloud/data (Pouta, Allas), accounts, jobs, storage, or Finnish HPC in general. Answer questions and perform HPC-related tasks (e.g. scripts, job files, configs) using the local hpc-wiki and csc-docs; cite specific files/sections and suggest the live docs for the latest info.
---

# Helsinki HPC / CSC manual

## Which manual to use

Both **hpc-wiki** and **csc-docs** live in the same folder as this SKILL.md.

- **UH / Turso:** Use the **hpc-wiki** folder. Covers Turso cluster, HILE, access, support (Garage), software modules, basic user guide, parallel processing, Open On Demand, storage (Vakka), interoperability, containers, FAQ, etc. Key entry: hpc-wiki/home.md; section list in hpc-wiki/README.md.
- **CSC (national):** Use the **csc-docs** folder. Covers accounts, Puhti/Mahti/Roihu/LUMI, cloud (Pouta, Pukki, Rahti), data (Allas, sensitive data), support, apps. Key entry: csc-docs/index.md; section map in csc-docs/README.md.

## How to answer

- Prefer answering from the relevant local markdown files (read or search the hpc-wiki or csc-docs subfolders of this skill as needed).
- Cite specific files and, when useful, section headings (e.g. hpc-wiki/2.0-Access.md, csc-docs/computing/connecting/ssh-keys.md).
- For "latest" or "official" info, add a short note and link to the live manual: [UH HPC Wiki](https://version.helsinki.fi/it-for-science/hpc/-/wikis/home) or [docs.csc.fi](https://docs.csc.fi).

## Working in the HPC environment

- When the user asks the agent to produce or modify HPC-related artifacts (Slurm scripts, SSH/config snippets, module loads, storage/Allas commands, container or app setup, etc.), consult the relevant hpc-wiki or csc-docs pages so that commands, options, partition names, paths, and conventions match the target system (Turso vs Puhti/Mahti/LUMI, etc.).
- Cite or mention the manual sections used so the user can verify or follow up.

## Scope

- Use this skill for (a) questions clearly about UH HPC (Turso/HILE) or CSC services, or (b) tasks that involve doing work in those environments. Do not force it for unrelated topics.

## Where to look

| Topic                        | Prefer   | Key paths                                           |
| ---------------------------- | -------- | --------------------------------------------------- |
| Turso access, SSH, accounts  | hpc-wiki | 2.0-Access.md, 1.0-Support-Functions.md             |
| Turso storage, Lustre, Vakka | hpc-wiki | 7.0-Storage.md, 8.0-Interoperability                |
| Turso jobs, Slurm, GPU       | hpc-wiki | 4.0-Basic-User-Guide.md, 5.0-Parallel-Processing.md |
| CSC accounts, MyCSC, BUs     | csc-docs | accounts/                                           |
| Puhti/Mahti/LUMI, connecting | csc-docs | computing/                                          |
| Allas, data                  | csc-docs | data/                                               |
| CSC cloud (Pouta, etc.)      | csc-docs | cloud/                                              |
