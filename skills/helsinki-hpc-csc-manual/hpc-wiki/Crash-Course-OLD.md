# Crash Course (OLD)

**Source:** [Crash Course (OLD)](https://version.helsinki.fi/it-for-science/hpc/-/wikis/Crash-Course) · Wiki · It-for-science / hpc · GitLab

---

JUN2024 / FCCI Summer KICKSTART. Part of the Scientific Computing in Practice lecture series at Aalto University. Audience: All FGCI consortium members looking for the HPC crash course.

**About the course:** FGCI-wide kickstart. Three-day kickstart for researchers to get started with computational resources at FGCI and CSC. Day 1: basic HPC intro, CSC resources, FGCI practicalities. Days 2–3: get started on local clusters (learning by doing). By the end: hints, ready solutions and copy/paste examples for finding, running and monitoring applications and managing data; optimizing workflow (filesystem traffic, memory, etc.). Aalto users: course is obligatory for new Triton users.

**Times:** Tue 6 Jun – Thu 7 Jun 11:50–16:00 EEST, online (Zoom TBA). Lecturers: Aalto Science IT and CSC. Registration: see registration link.

**Schedule (summary):** Day 1: introduction, data storage and science, parallel computing analogy, measuring resource needs, connecting to HPC, shell and files. Day 2: Slurm, running first jobs (interactive, serial), monitoring, software modules, storage, remote access. Day 3: parallel computing, array jobs, MPI, laptops to Lumi, GPU computing, Q&A.

**UH-specific:** Access to Kale & Turso for examples. SSH required; VDI for convenient access. Request account per HPC Environment Guide. Log in and verify access. Within university firewall (VDI, jumphost, or VPN); eduroam on UH premises is within firewall. Jumphosts: e.g. markka.it.helsinki.fi, pangolin.it.helsinki.fi, melkki.cs.helsinki.fi. Connect: `ssh turso.cs.helsinki.fi` or `ssh username@turso.cs.helsinki.fi`. Directory structure: PROJ → /proj/USER, WRKDIR → /wrk/users/USER, $HOME for profile only; cache/data to $WRKDIR or $PROJ. Load Aalto repos: `module load fgci-common`. Use 'short' queue instead of 'interactive' for course jobs. Storage: $WRKDIR Lustre, not backed up, temporary; $PROJ NFS, slower, for binaries/source; $PROJ shared across clusters. More: it4sci helsinki fi.
