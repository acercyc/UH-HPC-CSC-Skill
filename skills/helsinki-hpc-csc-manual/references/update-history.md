# Documentation update history

This is the reverse-chronological, content-level history of the bundled CSC and University of
Helsinki HPC documentation snapshots. Provenance files inside each snapshot remain authoritative
for the currently pinned revision.

## 2026-07-20 — University of Helsinki HPC wiki

- **Current identity:** content SHA-256
  `ea00748c1725e3481ab4b53a5cd880b725adb5028e781f80409913468a9f65ce`.
- **Previous identity:** unknown; the previous bundle did not record deterministic provenance.
- **Content changes:** refreshed access and service descriptions for Turso and HILE; expanded the
  software-module and virtual-environment instructions; added current Open OnDemand, JupyterLab,
  Conda, and PyTorch guidance; expanded Vakka/Turso storage, quota, cleanup, Lustre, and parallel-I/O
  guidance; and updated CSC Allas/IDA and Helsinki Datacloud interoperability information.
- **Jobs and hardware:** added DMTCP checkpoint/restart guidance, overlapping interactive sessions,
  current CPU/GPU allocation examples, updated Slurm/MPI/affinity material, a 2026 Q2 deprecation
  notice for multiple-partition submission, and a list of current Turso node flavors.
- **Renames/deletions:** current upstream titles replaced the older software, OpenOnDemand, storage,
  and interoperability filenames. Upstream no longer includes the old archive, crash course,
  standalone FAQ, or GDB cheat-sheet pages.
- **Known upstream defects:** draft/internal review markers remain in some pages, and two CSC
  helpdesk links in the interoperability page are malformed. They are preserved verbatim.

## 2026-07-20 — CSC user guide

- **Current identity:** Git commit `19b481ea9246603eb27ef943db8a9ff922f2b033` from `master`.
- **Previous identity:** unknown; the previous bundle did not record a pinned commit.
- **Content changes:** introduced Roihu as the current CSC supercomputer across access, storage,
  compilation, batch-job examples, Allas integration, datasets, tutorials, and support guidance.
  Added current FirecREST material and refreshed account, application, cloud, data, web-interface,
  and sensitive-data documentation from the complete upstream English source tree.
- **Migration/retirement changes:** added Roihu migration and data-preparation guidance and current
  Puhti/Mahti retirement notices. Puhti-specific access and Puhti-to-Allas FAQ pages were replaced
  by their Roihu equivalents where upstream removed them.
- **Additions/deletions:** added current applications and services including Satama-related content;
  removed pages deleted upstream, including obsolete Puhti-era FAQs and superseded tutorials.
- **Known upstream defects:** mirrored upstream whitespace, symlink/type changes, and documentation
  defects are preserved rather than locally rewritten.
