# Harmony research working conventions

These instructions apply to research in this folder. Project-wide instructions and the user's current request take precedence.

## Evidence and interpretation

- Read the relevant source, report, or image before drawing conclusions from its filename or summary. Cite the actual source and identify its date, revision or scope where possible.
- Distinguish direct observations, user-reported conditions, static analysis, and hypotheses. A screenshot of a result does not necessarily verify loadout, mod activation or exact runtime bytes.
- Preserve corrections and contradictory findings. A later positive experiment can supersede an earlier negative result without invalidating the earlier record under its conditions.
- Guest Xbox addresses, host process addresses, native DLL RVAs and file offsets are different coordinate systems. Do not translate between them without validated mappings and range checks. A shared displacement or a function registration list does not prove pointer provenance or virtual dispatch.
- Verify loader policy and format against the installed version when possible. References may cover different versions and tool implementations.

## Files and paths

- The user always runs PowerShell from the existing `Research` folder and keeps her scripts there. Her clarification: "Research Folder is only for outputs of ps1 scripts and build results bundled with their reports in the same output folder, anything that is a single file like a normal report gets uniquely named in the root research folder, anything game related sits in the top level harmonyrecomp folder".
- Place single-file outputs directly in the `Research` root under unique filenames; put multi-file build results and their reports together in a dedicated output folder directly under `Research`. Game-related inputs belong to the `harmonyrecomp` installation, not `Research`; resolve the game root as the parent of `Research`, validate inputs, and preserve the installation's actual folder structure. Never create a nested `Research` directory or assume the working directory is the game root. Do not default to the desktop or arbitrary absolute locations.
- Preserve exact folder names, capitalization and extensions, particularly for Linux. Project storage and the user's local installation are separate; a project-file edit does not modify a local file.
- Do not replace original game assets, packaged mods, loader files, SDK files, executables or save data during exploratory work. Use isolated copies and compare hashes where appropriate.
- A narrative summary is not a lossless replacement for source scripts, raw reports or original images. Verify preserved bytes and independent backups before recommending removal. The user keeps and runs `.ps1` scripts locally; standalone project copies can be consolidated when original contents, filenames and paths remain accessible. Inspect the specific script and its local dependencies before recommending it; deletion from the project does not affect local copies.

## Experiments

- Before game tests, use an independently backed-up, disposable save and offline conditions. A successful preview does not establish safe purchase, persistence, removal, compatibility or online behavior.
- Inspect generated package bytes, active mod identity, potentially conflicting mods and exact loaded paths. Report what each check proves and does not prove.
- A successful compile or link is not a successful runtime test. A VFS lookup does not prove a module loader opens the same path. `call_entry=false` does not prove a module load is free of execution or side effects.
- Keep build-only and run steps separate, describe what execution will do, and avoid automatically launching potentially unsafe probes. Do not treat a prior clean shutdown as a guarantee for a different probe.
- Never claim an unverified selector, table offset, patch, bonus, hook, acquisition route or compatibility behavior is established. Do not assume a user `.hodmod` can use built-in-only capabilities.

## Consolidation

- The [index](README.md) points to current references and historical journals. Migrate topic by topic, preserving original sources until each extraction is reviewed and backups are verified.
- Record unresolved questions and any stale or superseded sections explicitly. Avoid inventing evidence to fill gaps.
