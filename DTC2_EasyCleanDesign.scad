// ================================================================
//  CASTLE-MOAT BASIN with SLUICE GATE  -  parametric, 2 pieces
//  ----------------------------------------------------------------
//  A square basin built like a castle moat: a perimeter channel
//  (the moat) runs around a raised centre island, bounded by an
//  outer wall. Fill the channel and liquid is contained on all
//  sides. One wall carries a lift-out SLUICE GATE that drops into
//  side grooves; with the gate seated the moat holds liquid, lift
//  the gate and the channel drains through the opening - exactly a
//  castle moat sluice.
//
//  Portfolio sample - parametric CAD (OpenSCAD)
//  Units : millimetres
//  Use   : F5 preview, F6 render. Set `show` to export each part.
// ================================================================

/* ----------------------- USER PARAMETERS ----------------------- */
S          = 120;  // outer footprint (square side)
floor_t    = 6;    // solid base thickness
wall_h     = 32;   // outer wall height (above the floor)
wall_t     = 6;    // outer wall thickness
moat_w     = 16;   // width of the moat channel
island_h   = 36;   // island height (stands proud of the walls)
drain_w    = 18;   // width of the drain opening / gate
gate_t     = 3;    // gate plate thickness
gate_ovl   = 6;    // gate overlap into the wall on each side
groove_clr = 0.40; // clearance inside the gate grooves
handle_h   = 16;   // gate handle height above the wall

show = "assembled"; // "assembled" | "open" | "body" | "gate"

$fn = 64;

/* ----------------------- DERIVED ------------------------------- */
EPS      = 0.02;
island_S = S - 2*wall_t - 2*moat_w;   // centre island side
gate_w   = drain_w + 2*gate_ovl;      // full gate width

/* ----------------------- BODY ---------------------------------- */
module body() {
    difference() {
        union() {
            // solid base plate
            translate([-S/2, -S/2, 0]) cube([S, S, floor_t]);

            // outer wall (square tube)
            difference() {
                translate([-S/2, -S/2, floor_t - EPS])
                    cube([S, S, wall_h + EPS]);
                translate([-S/2 + wall_t, -S/2 + wall_t, floor_t - 2*EPS])
                    cube([S - 2*wall_t, S - 2*wall_t, wall_h + 4*EPS]);
            }

            // raised centre island
            translate([-island_S/2, -island_S/2, 0])
                cube([island_S, island_S, floor_t + island_h]);
        }

        // --- drain opening through the +X wall (down to the floor) ---
        translate([S/2 - wall_t - EPS, -drain_w/2, floor_t - 1])
            cube([wall_t + 2*EPS, drain_w, wall_h + 1 + EPS]);

        // --- side grooves that capture the gate (open at the top) ---
        // +Y groove
        translate([S/2 - wall_t - EPS, drain_w/2 - groove_clr, floor_t])
            cube([gate_t + groove_clr + EPS,
                  gate_ovl + 2*groove_clr,
                  wall_h + handle_h]);
        // -Y groove
        translate([S/2 - wall_t - EPS, -drain_w/2 - gate_ovl - groove_clr, floor_t])
            cube([gate_t + groove_clr + EPS,
                  gate_ovl + 2*groove_clr,
                  wall_h + handle_h]);
    }
}

/* ----------------------- GATE ---------------------------------- */
module gate() {
    difference() {
        union() {
            // sealing plate (covers the channel height)
            translate([0, -gate_w/2, 0]) cube([gate_t, gate_w, wall_h]);
            // handle extension above the wall
            translate([0, -gate_w/2, wall_h]) cube([gate_t, gate_w, handle_h]);
        }
        // finger slot in the handle
        translate([-EPS, -gate_w*0.30, wall_h + handle_h*0.30])
            cube([gate_t + 2*EPS, gate_w*0.60, handle_h*0.40]);
    }
}

// Seats the gate against the inner face of the +X wall.
module place_gate(lift = 0) {
    translate([S/2 - wall_t, 0, floor_t + lift]) gate();
}

/* ----------------------- RENDER SELECTOR ----------------------- */
if (show == "assembled") {
    body();
    place_gate(0);
} else if (show == "open") {
    body();
    place_gate(wall_h + 14);          // gate lifted -> moat drains
} else if (show == "body") {
    body();
} else if (show == "gate") {
    gate();
}
