# FAQ

**Source:** [FAQ](https://version.helsinki.fi/it-for-science/hpc/-/wikis/FAQ) · Wiki · It-for-science / hpc · GitLab

---

## How to install software

You cannot gain root privileges to install packaged software as on a laptop. You can install a lot under your own directories, use your own codes, and use containers, Conda, or Python virtual environments. Administrators install system-wide modules when needed by multiple users or for development.

## Parallelization of R

R has parallelization options; look into available packages for your use case.

## Conda

`conda init` adds an entry to .bashrc that can override system defaults (especially modules). If you use conda init, ensure you do not override the default settings required for the system.

## PYTHON VIRTUALENV

1. `module purge`
2. `module load Python`
3. `cd [target directory]`
4. `python -m venv myVirtualEnv`
5. `source myVirtualEnv/bin/activate`
6. `pip install --cache-dir <cache directory> <package>` and any additional packages
7. When done: `deactivate`; to resume: `source myVirtualEnv/bin/activate`

Your environment is inherited when you start a batch job or interactive session. Use `--cache-dir` so pip caches go to the right place.

## Other software (summary)

- **Tensorflow:** See Git Repository example.
- **Comsol:** Batch script example in Git Examples; .comsol is created on first run.
- **MiniSat:** Compile to e.g. $PROJ/MySoftware; load GCC, zlib; set MROOT, make rs in core or simp.
- **CosmoMC, SUMO, etc.:** See FAQ page for step-by-step install notes.
- **IBM ILOG CPLEX:** Free for academic use (see IBM developerworks).
- **Turbomole:** Benefits from fast I/O (/wrk-vakka/users/$USER), exclusive node, MPI tuning; avoid --exclusive if using only a small portion of node.
- **Matlab Kilosort:** Clone repo, load gcccuda, MATLAB, CUDA modules, compile in Matlab with mexGPUall.
- **Containers:** Singularity available on compute nodes; set SINGULARITY_CACHEDIR to e.g. /wrk-vakka/users/$USER; use `srun singularity run --cleanenv -B /wrk:/wrk <container>` (batch jobs do not see /wrk by default without -B).
- **Tmux on Lustre:** Use `alias tmux="tmux -S /run/user/$UID/tmux-socket"` to avoid Lustre /tmp socket issues.
- **Zarr/HDF5 on Lustre:** Yes; adjust stripe count if needed (`lfs getstripe -c filename`).
- **RStudio Server / VSCode on compute node:** Reserve interactive session, start server, then use SSH port forwarding (e.g. `ssh -L 8787:<COMPUTENODE>:8787 melkki.cs.helsinki.fi`) and open localhost:8787 (or configured port) in browser. Proxy setup needed for R package installs. See wiki for full steps.
- **Python libgomp / joblib Parallel:** If you see "libgomp: Thread creation failed: Resource temporarily unavailable", set `MKL_THREADING_LAYER=GNU` before launching.

For full details, software-specific commands and examples, see the original FAQ page at the source URL above.
