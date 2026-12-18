# Changelog

Each release has a section `## [x.y.z]`; the release workflow publishes that section as the
release notes and refuses a tag without one.

## [Unreleased]

## [0.1.1] - 2026-12-17

Fixes, more checks, a score, and Make mold; tested with SolidCraft 0.67.0.

- New: **Fix draft** and **Round corners**, one undo step each (CamCraftLabs#583).
- New: **Make mold** in the panel: the mold of `mold make` (block, cuts, split, sprue, runner, gate) with the chosen injection machine, refused with its reason when it does not fit (CamCraftLabs#599, CamCraftLabs#604).
- New: a verdict and a score, like Machinability's rating (CamCraftLabs#584).
- New: gate, weld-line and vent hints in a **Hints** table (CamCraftLabs#592).
- New: **Export report** writes the findings as a short Markdown report for a shop (CamCraftLabs#597).
- New: any pull direction: typed as x,y,z or taken from a picked flat face or straight edge (CamCraftLabs#587).
- New: side actions; an undercut that a side action frees becomes a costed finding (CamCraftLabs#585).
- New checks: rib spacing, and bosses joined to a wall or rib (CamCraftLabs#586).
- The panel says when the check is out of date after a design change (CamCraftLabs#582).
- The panel has whole sentences, no empty rows, and names the plugin once (CamCraftLabs#581).
- Workshop listing: a cover and gallery pictures (CamCraftLabs#559, CamCraftLabs#562).

## [0.1.0] - 2026-12-11

- First release: the mold checks (draft, undercuts, walls, corners, ribs, bosses; gravity casting) in a SolidCraft panel.
