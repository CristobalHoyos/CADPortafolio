# Parametric CAD Portfolio — OpenSCAD

A set of four parametric models authored in [OpenSCAD](https://openscad.org).
Every model is driven entirely by named parameters at the top of its file, so
any dimension, tolerance, or proportion can be changed in one place and the
whole part updates. Each file is self-contained and renders with no external
libraries.

| File | Part | Skills shown |
|------|------|--------------|
| `stool.scad` | Three-piece interlocking X-stool | Cross-lap joinery, slip-fit tolerancing, flat-pack design |
| `moat_basin.scad` | Castle-moat basin with a sluice gate | Containment geometry, captive sliding part, functional clearance |
| `glasses_case.scad` | Hard two-piece telescoping glasses case | Shelling, registration tongue, tapered hull footprint |
| `northwestern_n_trophy.scad` | Stylised block-N trophy on a plinth | Letterform construction, lofted/tapered solids, presentation modelling |

## How to render and export

1. Open any `.scad` file in OpenSCAD.
2. **F5** for a fast preview, **F6** for a full (mesh) render.
3. Each file has a `show` variable near the top that switches between views —
   for example `"assembled"` vs `"exploded"`, or an individual part for export.
4. To export a printable part, set `show` to that part, press **F6**, then
   **File ▸ Export ▸ Export as STL**.

All units are millimetres. Clearances are exposed as parameters
(`fit_clear`, `groove_clr`, `fit_clr`) so the fit can be tuned to your printer
or machining process.

## The pieces

### 1. Interlocking X-stool
Two flat leg panels meet in a central cross-lap (egg-crate) joint and cross at
90°, reading as an X in plan. The round seat has a cross groove on its
underside that captures both leg tops and stops the legs from spreading, so the
stool holds together with no glue or hardware. An arched cut at the foot of
each panel yields a stable two-foot stance, four contact points in total. 
DTC client said no nails or glue could be used in the design for sustainability purposes
so joinery techniques were used instead and wood use and waste was minimized as well
during the design and fabrication of the prototype.
`show` options: `assembled`, `exploded`, `seat`, `leg`.

### 2. DTC Project 2 (Easy Clean Design)
A perimeter channel — the moat — runs around a raised centre island inside an
outer wall, so liquid is contained on all sides. One wall carries a lift-out
sluice gate that drops into side grooves: seated, the moat holds liquid; lifted,
the channel drains through the opening down to the floor. The gate is a separate
part with a finger-slot handle and is captured by the grooves so liquid pressure
seats it rather than pushing it out. Purpose was to provide an easy clean design
for a sensory toy for a client in DTC project class where the toy simulated a 
volcano eruption. So there would be liquid and foam often, so making the design easy
to clean was crucial to make it convenient for teachers and caretakers of patients.
`show` options: `assembled`, `open` (gate raised, draining), `body`, `gate`.

### 3. Hard Sunglasses case
A rigid clamshell made from a lower shell and an upper shell that telescope
together over a thin registration tongue, closing positively without a separate
hinge or clasp. The footprint is a tapered lozenge — wider at the lens end,
narrower at the bridge — built as the hull of two circles to cradle folded
glasses. A thumb scallop at the front edge lets you part the halves.
`show` options: `closed`, `open`, `base`, `lid`.

### 4. Block-N trophy
A bold block letter N standing on a two-tier tapered plinth — an original
stylised tribute to a collegiate purple N rather than a reproduction of any
trademarked wordmark. The letter is constructed from two uprights and a
diagonal, lightly filleted, with a gentle front-to-back taper for visual weight.
The plinth includes a recessed nameplate panel ready for engraving. Preview
colours approximate purple and a silver base; colour is for preview only and
does not affect exported geometry.
`show` options: `trophy`, `n`, `base`.

## Notes
- Models are written for clarity and editability: parameters first, then small
  named modules, then a render selector.
- The trophy is an independent design inspired by a collegiate aesthetic; it
  does not copy any protected logo artwork.
