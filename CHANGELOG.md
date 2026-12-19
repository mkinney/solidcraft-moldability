# Changelog

Each release has a section `## [x.y.z]`; the release workflow publishes that section as the
release notes and refuses a tag without one.

## [Unreleased]

## [0.2.0] - 2026-12-19

New checks for core pins, snap fits, holes, outside corners, warp and casting hot spots, more plastics, and a better gate in Make mold.

- New check: a round hole too deep for its core pin (MOLD-CORE-PIN). A blind hole is costly over 3 x its diameter (over 2 x below 12.7 mm), a through hole over 6 x (CamCraftLabs#621).
- New check: the bending strain of a snap-fit arm (MOLD-SNAP). Give the faces of each arm in the new **Snap-fit arms** field. ABS, polycarbonate and nylon have a limit; for other plastics a note shows the strain (CamCraftLabs#615).
- New check: a hole too near the edge of the part or another hole (MOLD-HOLE-EDGE), a note, and costly in a glass-filled nylon (CamCraftLabs#613).
- New check: an outside corner that leaves a thick lump behind a rounded inside corner (MOLD-CORNER). **Round corners** now rounds the outside corner too (CamCraftLabs#614).
- New check: warp of a long part in a glass-filled plastic (MOLD-SHRINK-ANISO), which shrinks less along the flow than across it (CamCraftLabs#645).
- New check: molded lettering (MOLD-TEXT). A logo or label that is too high, too steep or too thin in its strokes gets one note, not one finding per letter (CamCraftLabs#620).
- New check for gravity casting: hot spots where walls meet (CAST-JUNCTION), where the metal freezes last and can shrink inside (CamCraftLabs#646).
- New materials: acetal, nylon 6 and 66 (plain and glass-filled), polycarbonate and TPU (CamCraftLabs#628).
- **Make mold** chooses the gate from the part, shows the place and the reason, and notes the weld-line risk behind each hole (CamCraftLabs#578).
- **Make mold** takes the gate type: edge, fan, tab or tunnel (CamCraftLabs#577), or a pin gate with a three-plate mold (CamCraftLabs#608).
- Fixed: the status after a fix or **Make mold** lost its last sentence or left an empty row (CamCraftLabs#607).
- The update needs no new SolidCraft permission.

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
