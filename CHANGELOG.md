# Changelog

Each release has a section `## [x.y.z]`; the release workflow publishes that section as the
release notes and refuses a tag without one.

## [Unreleased]

## [0.3.9] - 2026-12-25

- The finding for a boss (MOLD-BOSS) now gives the whole height of a boss with a rounded top in the cases where 0.3.8 left the rounding out. A boss of 12 mm radius and 8 mm height with a 1 mm rounding said 7 mm; now it says 8 mm. The raised center of our test medallion says 1.6 mm, not 0.6 mm. The finding itself was right before, and the score does not change (CamCraftLabs#1229).
- A boss close to a wall (MOLD-BOSS-GAP) is reported when the wall is more than half as high as the boss. This uses the same height, so for such a rounded boss a wall just under half as high no longer gives a false finding (CamCraftLabs#1229).
- The false "undercut that must be stripped off" on the narrow step of a round part is gone from the panel. An example is a part of 18 mm radius with 3 mm roundings and a step out to 18.3 mm radius half way up, pulled so that the wide end leaves last. It goes from 68 to 76 points. A narrow collar no longer shows a second, false undercut on its free side. Its real undercut is still found, also on a collar that stands out only 0.2 mm (CamCraftLabs#1231).
- Bodies whose name begins with `Fixture: ` are left out of the check, of the two fixes and of **Make mold**. These are the vise jaws that the Machinability plugin draws round a part, and also your own bodies with such a name. You no longer need to undo the jaws before you check the part (CamCraftLabs#1085).
- A known fault: **Round corners** stops with an error when an edge of a `Fixture: ` body lies exactly on an edge of the part that it rounds. Nothing is changed then. Remove that body, round the corners, and add it again. For the jaws of the Machinability plugin, undo them and draw them again (CamCraftLabs#1305).
- Main walls (MOLD-WALL-VAR) find the thick rim of more wheels, and of plates with a frame, when the rim stands out on both sides of a thinner middle. An example is a wheel of 20 mm radius with a 2 mm web and a rim 2.6 mm wide that stands out about 1 mm on each side: 0.3.8 gave no finding, now it says 2.00 to 2.69 mm. Such a part can have a lower score than before. The finding is right; 0.3.8 missed it (CamCraftLabs#1213).
- What can be found too much: a shallow tray on a low foot ring looks like such a wheel to this check, so more of these trays now get a false main walls finding than in 0.3.8. We saw new ones only where the wall of the tray, measured from its floor, is at most 1.5 times as high as it is thick, and most often on rectangular trays. An example is a tray of 50 x 36 mm with floor and wall of 2 mm, a wall 2 mm high and a ring 3 mm wide and about 1 mm high: it now says 2.00 to 3.00 mm (CamCraftLabs#1203, CamCraftLabs#1213).
- A known fault, as in 0.3.8: under cups and deeper trays too, the width of a low foot ring can still be reported as a main wall (MOLD-WALL-VAR). Whether it shows can depend on the angle of the part. On any cup or tray, if only the ring is thicker than the rest, you can ignore this finding (CamCraftLabs#1230, CamCraftLabs#1284).
- For authors of other plugins, already in the 0.3.8 download but not in its notes: the entry `check-part` checks the bodies you name with your own process, material, pull direction and parting plane, and returns the findings. It writes no file, needs no work folder, and leaves the user's settings and panel alone (CamCraftLabs#1228). It leaves `Fixture: ` bodies out too. On the narrow step or collar of a round part it can still return the false undercut that is gone from the panel (CamCraftLabs#1304).
- These notes hold for a part that stands straight in the design and for the same part at an angle, with the pull direction turned with it. Where the angle matters, the entry says so.
- The plugin uses one more SolidCraft command, `file.export`, to export the part without the `Fixture: ` bodies. It is in the `file` group that the plugin already asks for, so the update needs no new permission. SolidCraft may ask you to approve the update again. The oldest SolidCraft version it runs on is still 0.60.2.

## [0.3.8] - 2026-12-24

- With the parting plane height left at -1, the plane now also goes up over the rounded lower edge of a round part with a straight hole or a shallow recess in the bottom. 0.3.7 often left it at the bottom and reported the rounding as an undercut, so the part had no score. A bushing of 20 mm outside radius, 6 mm bore radius and 12 mm height with a 2 mm rounding now has no undercut and a score of 82. You no longer need to type the height for such a part (CamCraftLabs#1173).
- The false "undercut that must be stripped off" on round parts with smoothly rounded ends is gone from posts, bushings, caps and knobs. If the round wall has no draft, the part now gets that finding instead. An example is a post of 20 mm radius and 40 mm height with 2 mm roundings. Real undercuts on such parts, for example a groove, a collar or a side hole, are still found (CamCraftLabs#1169).
- Main walls (MOLD-WALL-VAR): a disc, tube or plate whose wall halves over a taper gets its finding again. We tested 100 such parts, each straight and at an angle. In 48 of these 200 checks, 0.3.7 gave neither this finding nor the one for a thick section; now that is so in 2. A disc of 40 mm radius that goes from 6 to 3 mm at 3.1 : 1 is found again (CamCraftLabs#1170).
- Main walls also find the full thickness of the rim on more wheels, for example a 2 mm web with a low 3 mm rim that has thinner tips. They also find a narrow thick edge behind a gentle taper on both sides of the wall; 0.3.7 found that one at some angles only (CamCraftLabs#1183, CamCraftLabs#1194).
- The finding for a boss (MOLD-BOSS) now gives the height up to the top of a chamfered edge, and of most rounded ones. A boss 8 mm high with a 1.5 mm chamfer said 6.5 mm; now it says 8 mm. Some rounded tops are still left out, for example on a boss of 12 mm radius with a 1 mm rounding, which then shows 1 mm too little (CamCraftLabs#1112, CamCraftLabs#1229).
- A boss close to a wall (MOLD-BOSS-GAP) is reported when the wall is at least half as high as the boss. This now uses the same new height, so in the same cases a wall just under half as high as the boss no longer gives a finding (CamCraftLabs#1112).
- What can look worse: a part that gets its main walls finding back has a lower score, mostly by 8 points. The disc above goes from 84 to 76. The finding is right; 0.3.7 missed it.
- A known fault: the width of a low foot ring under a cup or a tray can still be reported as a main wall. On cups this is as in 0.3.7. On a few shallow trays it is new, for example on a tray of 30 mm radius with a 2 mm floor, a wall 2.1 mm thick, a height of 4 mm without the ring, and a ring 3 mm wide. Whether it shows can depend on the angle of the part. If only the ring is thicker than the rest, you can ignore this finding (CamCraftLabs#1203, CamCraftLabs#1230).
- A known fault: a round part with a step 1 mm wide or less can still show a small false "undercut that must be stripped off" on the step. 0.3.7 had this fault too (CamCraftLabs#1231).
- Already in the 0.3.7 download, but not in its notes: main walls find a few more very narrow thick edges behind a taper. An example is a 3 mm plate with an edge 4 mm thick and 0.96 mm wide. At an angle that edge can still be missed (CamCraftLabs#1053).
- These notes hold for a part that stands straight in the design and for the same part at an angle, with the pull direction turned with it. Where the angle matters, the entry says so.
- The update needs no new SolidCraft permission, and the oldest SolidCraft version it runs on is still 0.60.2.

## [0.3.7] - 2026-12-23

- With the parting plane height left at -1, the plane now goes up over a rounded or chamfered lower edge in more cases. These can be parts with a straight hole through them, drafted walls with a side hole, a shallow recess in the bottom, a sharp vertical edge that reaches the bottom, or a rounding made of several faces one above the other. Before, the rounding was reported as an undercut there. A test box with a 2 mm rounding and a side hole, checked from the side, now gets its plane 2 mm up; only the hole is still an undercut (CamCraftLabs#1071, CamCraftLabs#1097).
- The plane is still not raised on some round parts with a straight hole or a shallow recess in the bottom. The rounding is then still reported as an undercut, and the part has no score. An example is a bushing of 20 mm outside radius and 6 mm bore radius, 12 mm high, with a 2 mm rounding; some parts with a rounding of 1 mm or less have it too. Type the height of the top of the rounding as the parting plane height. The undercut finding then goes away, but some of these parts then show a small "undercut that must be stripped off" (CamCraftLabs#1173).
- A slightly sloped end face is no longer an undercut when it is the face the part stands on. A flat test plate with 2-degree drafted sides, checked along its length, had an undercut and no score; now it has a score of 92 (CamCraftLabs#1071).
- Fewer false sharp corners. Whether an edge is sharp now comes from the exact surfaces of its two faces, not from the triangles. A rounding that blends smoothly into the next face is no corner, nor is the seam of a round face that the file splits in two, nor a place where two faces only nearly touch. The fluted test cup goes from 14 reported sharp inside edges to none, and from 52 to 76 points. A ring with a cone-shaped inside goes from 6 sharp edges to 4, and for casting it loses two false hot spots (CamCraftLabs#1064, CamCraftLabs#1078, CamCraftLabs#1081).
- The false "undercut that must be stripped off" on the test float, a cylinder with smoothly rounded ends, is gone. The float now gets the finding that its cylinder has no draft (CamCraftLabs#1064). Other round posts with smoothly rounded ends show the false undercut less often, but some still do, and those do not get the draft finding either. An example is a post of 20 mm radius, 40 mm high, with 2 mm roundings (CamCraftLabs#1169).
- Main walls (MOLD-WALL-VAR) no longer count the height of a rim, the width of a bar, or the length of a solid ring as a wall. A grooved test ring loses its "main walls vary too much" finding, and so does the fluted cup (CamCraftLabs#1068, CamCraftLabs#1081, CamCraftLabs#1099, CamCraftLabs#1100).
- Wall steps (MOLD-WALL-UNIFORM) that repeat around the part now give the size of the step at each place, as "a like step of 1.37 to 1.39 mm". They count only the places where the step really is over the limit, and name the spacing only when the step is at every one. A test medallion now says "30 places", not "36 places, every 10 degrees". A taper on a round tube that the rule allows (gentler than 3 : 1) is reported less often, but a taper near that limit often still is (CamCraftLabs#1060, CamCraftLabs#1061, CamCraftLabs#1062, CamCraftLabs#1098).
- What can look worse, wall steps: a step that is over the limit at only some of the copies is now listed once for each copy, so some parts show more rows. The fluted cup shows 18 wall step rows, where 0.3.6 showed 7 (CamCraftLabs#1163). A round tube with a taper near the 3 : 1 limit can also show more rows: one with 20 mm inside radius and a wall that goes from 3 to 2 mm at 3.1 : 1 goes from 3 to 7.
- What can look worse, sharp corners: a round tube with a taper can get a new "sharp inside edge" finding where the cone meets the cylinder, and a lower score, mostly by 8 points. The edge is real; 0.3.6 missed it on many tubes. A tube with 20 mm inside radius and a wall that goes from 4 to 2.5 mm at 4 : 1 can go from 82 to 74 points. An inside rounding that is too small can now also get a row for each rounded corner patch: a tray with 0.5 mm roundings at the floor and larger upright corners goes from 4 to 8 such rows, but loses a false row of sharp inside edges.
- A known fault: some parts whose wall halves over a short taper can lose their correct "main walls vary too much" finding, and the score then goes up, for example from 76 to 84 points. This was seen on round discs and tubes with a taper of 3.1 : 1 to 3.8 : 1, which get no other finding for the change of thickness, and on a flat plate with a 1 : 1 ramp, which still gets the wall step finding. Check the walls of such a part yourself (CamCraftLabs#1170).
- The update needs no new SolidCraft permission, and the oldest SolidCraft version it runs on is still 0.60.2.

## [0.3.6] - 2026-12-22

- In most cases, a part with a rounded or chamfered lower edge is no longer called "cannot be made as designed" only because of that edge. For injection molding, with the parting plane height left at -1, the plane now goes to the top of the rounding or chamfer when that is the only thing under the first vertical wall. The summary in the panel gives the new height and the reason. A test box with a 2 mm rounding had an undercut finding and no score; now it has no undercut and a score of 84. A side hole above the rounding is still reported (CamCraftLabs#971).
- **Make mold** uses the same raised plane. Before, it refused such a part with "no side of the part at the parting plane has a wall to gate into" unless you typed a height (CamCraftLabs#971).
- The plane is not raised when a vertical face reaches the bottom of the part, for example a straight hole through it, or when all walls are drafted and there is also a side hole. The rounding is then still reported as an undercut. Type the height of the top of the rounding as the parting plane height (CamCraftLabs#1071).
- Some small false undercuts on curved faces are gone, for example one of 0.12 % on a test cup checked for gravity casting. The other side of this change: a very small hook on a curved face, less than 0.1 mm, can now be missed (CamCraftLabs#971, CamCraftLabs#1071).
- An undercut finding no longer shows a value of 1000 % or more, such as "6140.00 % undercut". It says "no sideways move frees it" (CamCraftLabs#971).
- Two different changes of wall thickness near each other (MOLD-WALL-UNIFORM) are now kept apart in more cases. Before, they could be joined into one finding that showed only the larger one. So a part can have more of these findings than in 0.3.5, and a slightly lower score: a test medallion goes from 2 to 4 findings, and from 56 to 52 points (CamCraftLabs#1059).
- For scripts and other tools that call the plugin: the check reply has a new field `parting_raised`, with the old height, the new height and the faces, or null when the plane was not raised (CamCraftLabs#971).
- The update needs no new SolidCraft permission, and the oldest SolidCraft version it runs on is still 0.60.2.

## [0.3.5] - 2026-12-22

- The length of a solid part is no longer taken for a main wall (MOLD-WALL-VAR). Before, a solid block 10 mm thick and 13 mm high was reported as "variation 30.0 % (10.00 to 13.00 mm)"; now it has one wall thickness and no such finding (CamCraftLabs#1034).
- An abrupt change of wall thickness (MOLD-WALL-UNIFORM) that is the same on every copy of a feature round the pull direction, such as the flutes of a cup, is now one finding instead of one for each spot. It gives the largest change, the number of places and the angle between them, and a click on it selects the faces of all the places. A test cup with 16 flutes goes from 46 of these findings to 7. Where the copies differ, for example arms of two thicknesses in turn, equal steps can still be listed one by one (CamCraftLabs#967).
- On a large part, the faces with such a step are now measured again at more points before it is reported. So a finding of 0.3.4 can be gone, or show other numbers, on the same part. With fewer findings the score can be higher (CamCraftLabs#967).
- The update needs no new SolidCraft permission, and the oldest SolidCraft version it runs on is still 0.60.2.

## [0.3.4] - 2026-12-22

- The machine picker has four more small injection presses: the EMCO Model 999 and the Buster Beagle MK1, MK2 and MK3. The Buster Beagle shot capacities come from the designer's FAQ. A limit that no source gives is shown as unknown, not guessed: the EMCO 999 has no volume capacity, and the Buster Beagle presses have no clamp force or mold size (CamCraftLabs#972).
- For scripts and other tools that call the plugin: the check and fix replies now name their form (reply schema 1), also when the plugin refuses, and each finding gives its measured value and its limit where it has them. Versions before 0.3.4 do not name a schema (CamCraftLabs#984).
- Behind the scenes, more texts moved into the plugin's English text catalog: casting parts, casting feed and melt, mold check settings, and the material and rule tables. The plugin is still in English only, and the checks, limits and wording are the same (CamCraftLabs#711).
- The update needs no new SolidCraft permission.

## [0.3.3] - 2026-12-21

- A part with a drill point whose cone ends in its tip is now read. Before, it was refused with "a boundary point is not on its surface" (CamCraftLabs#668).
- Behind the scenes, the texts of the gravity casting checks and notes, the feeder sizing, and the casting mold layout and creation moved into the plugin's English text catalog, ready for translations later. The plugin is still in English only, and the checks, limits and wording are the same (CamCraftLabs#711).
- The same move for the rubber hole, corner and parting-edge messages. It was already in the 0.3.2 download but not in its notes (CamCraftLabs#711).
- The update needs no new SolidCraft permission.

## [0.3.2] - 2026-12-21

- Behind the scenes, the texts of the rubber checks (hardness, undercuts, knife edges and the refusal to make a rubber mold) moved into the plugin's English text catalog, ready for translations later. The plugin is still in English only, and the checks, limits and wording are the same (CamCraftLabs#711).
- The update needs no new SolidCraft permission.

## [0.3.1] - 2026-12-20

- The MOLD-SHRINK card and the MOLD-SHRINK-ANISO finding now show both cavity scale factors of a glass-filled resin where the flow runs one way: (1 + s) across the flow and (1 + f s) along it, with f commonly about 0.2 and in some cases of strongly linear flow under 0.06 (Beaumont's handbook, PDF p. 42) (CamCraftLabs#645).
- A hot spot at a wall junction of a casting (`CAST-JUNCTION`) no longer says "page not yet checked" after its source: the two cited pages were read against the rule (CamCraftLabs#646).
- A texture depth that no draft can allow, such as 25 for 0.025 mm, is refused with a message that names the largest depth. Before, it could crash the check (CamCraftLabs#711).
- A design that is too large is refused sooner and with a clear message. The plugin stops reading at 200,000 mesh triangles, and it estimates the memory of a check, a fix or **Make mold** before it starts; before, such a design could use up the plugin's memory and stop it with SolidCraft's own message (CamCraftLabs#760).
- The update needs no new SolidCraft permission.

## [0.3.0] - 2026-12-19

- New check, MOLD-RIB-TIP: draft makes a rib thinner towards its edge. A rib that thins to less than the material's least wall is reported as costly, for example a rib 1.2 mm at its base, 15 mm high with 1.5 degrees per side, which ends at 0.41 mm. A rib taller than 3 x its base thickness is a note: consider two shorter ribs. The thin edge is checked only for plastics with a known wall range, so not for acetal, nylon, polycarbonate or TPU. The book pages behind the rule are not checked yet (CamCraftLabs#643).
- New check, MOLD-HOLE-FLOOR: the floor under a round blind hole along the pull. A floor thinner than 0.2 x the hole's diameter is costly, and one thinner than the nominal wall is a note. A floor under the material's least wall is reported as a thin wall (MOLD-WALL) instead (CamCraftLabs#627).
- The thickness limit of ribs and boss walls now depends on the plastic and on the finish. ABS, polycarbonate and nylon have their own limits, and a stricter one for a rib or boss behind a show face; other plastics keep 0.6 x the wall. Name the show faces in the dialog's new **Cosmetic (show) faces** field, as `F0,F7`; a textured face is not counted as one. **Make mold** does not use this field yet, so look at where it puts the gate. At a nominal wall of 1 mm or less the thickness is not checked (CamCraftLabs#648).
- A picked snap-fit arm is checked where it joins its wall too (MOLD-SNAP-ROOT): an arm thicker than 2/3 of the wall it stands on is costly, from 1/2 to 2/3 a note says that a sink may show, and an inside corner at its root that is sharp or under 0.38 mm gets a note. Use the **Snap-fit arms** field as before. The book pages behind the rule are not checked yet (CamCraftLabs#615).
- The dialog takes the shut-off faces of a stepped parting line (`F3,F7`, in the Parting plane section). Each is checked for its angle to the pull (MOLD-DRAFT-SHUTOFF): under 3 deg costly, from 3 to 5 deg a note (it molds but wears and flashes), and the fix designs to about 7 deg. The panel marks the face and shows its angle and limit; a marked face is no longer also reported as a draft finding (MOLD-DRAFT), but a textured one keeps its texture draft finding (MOLD-DRAFT-TEXTURE). Making the mold refuses shut-off faces, because it splits the mold at one flat plane (CamCraftLabs#623).
- A new process, **Rotational molding**, for large hollow parts (tanks, bins, floats, cases) in HDPE or LDPE. The part's outside skin is checked for corners tighter than 4.8 mm, corners narrower than 90 degrees, walls under 1.3 mm, hollow ribs or passages narrower than 4 x the wall, solid bosses, and large flat panels (a note), with draft and undercuts as before; no gate, runner, shot or clamp advice. The numbers are from the 1975 Engineering Design Handbook on rotational molding (AMCP 706-312). An open part (a bin, a shallow tray, an open case) is checked on the outside of each wall, not on the inside of the bin. The panel names the process that was checked. **Make mold** refuses this process with the reason (CamCraftLabs#618).
- Molded threads are checked (MOLD-THREAD). Name each thread in the dialog's new **Molded threads** field by the face of its cylinder and its pitch, as `F8:1.5`: an internal thread needs an unscrewing or collapsible core, an external one off the parting line needs slides, a pitch under 0.8 mm is costly, and a thread that runs into a flat face gets a note. A named thread is not reported again as an undercut or for draft. Threads are not found by themselves (CamCraftLabs#644).
- New check, MOLD-WALL-VAR: the main walls of a part vary too much for the resin, even when each change is tapered. The limit is 25 % of the nominal wall for amorphous and filled resins and 12.5 % for unfilled semicrystalline ones such as PP, for example a PP box with 2.0 mm sides and a 2.6 mm floor (30 %). Ribs, bosses, small pads and the taper of the required draft are left out. The finding says when the gate sits in the thin wall. The dialog has a new field for the faces of an intended flow leader, which are left out too (CamCraftLabs#649).
- Gussets are checked (MOLD-GUSSET): one higher than 95 % of the boss, wall or rib it braces, or thicker than 2/3 of the wall, is costly; thickness from 1/2 to 2/3 of the wall and a sharp inside corner at the boss are notes. Each finding gives the height ratio and the thickness ratio. A gusset is no longer reported as a rib (CamCraftLabs#624).
- The dialog takes living hinges: set **Living hinge** to **Picked faces** and click the flat face of each thin web; gate points are a new field too. A marked hinge is checked by MOLD-HINGE and left out of the wall and thick-section findings, and the panel shows its web, land, shoulder radius and gate distance with their limits: costly when the land is under 3 x the web or the shoulder radius is under 0.38 mm, and, with a gate set, when a gate is within one land length of the hinge or a weld line crosses it; a note when the web is outside 0.38 to 0.51 mm or the material is not PP. The suggested gate keeps away from a marked hinge (CamCraftLabs#626).
- A boss that stands close to a side wall without touching it (clear gap under 3 mm), or two bosses less than 2 x the wall apart, are reported (MOLD-BOSS-GAP). The gap is measured clear, from the outside of the boss; a wall that the boss runs into, or that a rib ties to it, is not reported, and each other wall near the boss still is. Round strokes of raised lettering are left to MOLD-TEXT (CamCraftLabs#625).
- A new process, **Molded rubber**, for seals, grommets and lip seals in one generic rubber, with a hardness field (Shore A). The part is checked for a knife edge that tears (a lip that runs out to 0 mm needs a flat of at least 0.25 mm), a hole deeper than 2 x its diameter or narrower than 1.27 mm, a corner radius under 0.25 mm seen from the top (a note up to 1.27 mm), a round on an edge at the parting line, and an undercut. A rubber stretches off the core, so an undercut is a cost with its measured per cent and no limit, not "Cannot be made as designed"; a hardness under 30 or over 80 Shore A with an undercut gets a note. No rib, boss or gate advice. The numbers are from the Minnesota Rubber and Plastics design guide (2011). **Make mold** refuses this process with the reason (CamCraftLabs#619).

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
