---
title: 0.0 Introduction
---
# Welcome to the Generic Resource Pool of University of Helsinki

**NOTE: Hardware has been moved to Viikki, and we are in progress to migrate users from old storage systems to new one. This will be announced in the Issues list.**

**After the storage migration, Turso software stack will undergo updates, during which there will be further changes on several matters. Mostly related to accounting, user access and reduction of bureaucracy.**

**<span dir="">If there are discrepancies, or uncertainties please do ask.</span>**

University of Helsinki HPCCF provides a pool of flexible resources for researchers to use for data storage, analysis, automated workflows, number crunching, AI work, software development, courses, studies and other purposes free of charge.

For number crunching and AI, Turso provides tools generic and NVIDIA hardware, and HILE(\* is fully LUMI compatible environment with HPE/Cray programming environment for experimentation, development and other purposes.

In addition to the number crunching side, HPCCF includes graphical user interface tools, readily installed software, option to use containers, libraries and storage solutions.

## What you can do with the Generic Resources?

* You may access and use your files from your laptops and other computers through NFS and Samba network drives.
* You can have a Desktop
* You may work with graphical user interface (Jupyter, Matlab, R-Studio, VSCode Studio, Mathemathica and others)
* You may work on shell/terminal, in interactive mode
* You can work on a batch mode
* You may work with datasets of any size and shape
* You may work with serial processes
* You may work with parallel processes
* You may work with NVIDIA and AMD GPU's (both development and number crunching)
* You may work with NVIDIA and AMD GPU's in parallel
* You can use containers
* You may do software development, debugging and profiling
* You may use wide range of pre-installed software, both Open Source and commercially licensed
* You may install and create your own software installations
* You may create timed and automated workflows and pipelines that require no human touch (For example NextFlow through Open On Demand).
* You may create virtual machine that launches tasks on the resources for analysis.
* You can store and process data produced by instruments
* You may request pool of resources for courses, workshops etc

## What you cannot do with the Generic Resources?

* You cannot run Windows system or Windows software on the number crunching side. You can still store data and access and process data directly from your windows machine though.
* You cannot have elevated privileges (_but you can get pretty far, and safely with containers and virtual environments_)
* You cannot have dedicated resources and then _keep them on idle._
* You cannot use Turso or HILE for sensitive computing yet. (_Arkku however can be used_).

This user guide assumes elementary understanding of Linux. For your own benefit, [take the time and familiarise yourself with basic concepts](https://docs.csc.fi/support/tutorials/env-guide/). It will take you a long way to really use the resources.

This guide will walk you through the environment with examples and use cases but _will not teach you basic Linux_. We will help you as much as we can along the way.

## How can I acknowledge the use of the resources in a publication?

In science, funding is everything. In order to secure the continuity for our HPC resources, we have to be able to show the significance of HPC capabilities in our funding applications. It is urgent to add in the Acknowledgements section of your every paper the wording

"The authors wish to thank the Finnish Computing Competence Infrastructure (FCCI) for supporting this project with computational and data storage resources."

\*) _HILE is funded by ERC grant (ILLUMINATOR, 101114623)_

## How can I identify what kind of node I used?

You can use add a line on your batch job, or execute the script in interactive session, or Open On Demand session to identify the details of the host you are currently running, if you need to collect the details for later use, or for other reasons:

`/appl/bin/hostinfo`

## What are the available Node Flavors?

You can use the command `slurm features` to see the features associated to the nodes. Node types for Turso are as follows:

* kale-600 series are Intel(R) Xeon(R) Gold 6148 CPU @ 2.40GHz, 376G
* kale-800 series are Intel(R) Xeon(R) Gold 6248 CPU @ 2.50GHz, 376G
* carrington-800 series are AMD EPYC 7302 16-Core Processor, 503G
* ukko3-800 series are AMD EPYC 7452 32-Core Processor, 503G
* bigmem (pekka, paavo, honka) nodes are Intel(R) Xeon(R) CPU E7-8890 v4 @ 2.20GHz, 3TB
* dgx are Intel(R) Xeon(R) CPU E5-2698 v4 @ 2.20GHz, 8xV100, 503G
* ukko3-g series are AMD EPYC 7543 32-Core Processor, 4xA100, 503G
* kale-g series are Intel(R) Xeon(R) Gold 6144 CPU @ 3.50GHz, 4xV100, 376G

These nodes have Hyperthreading eabled. Use --hint=nomutlthread to disable.