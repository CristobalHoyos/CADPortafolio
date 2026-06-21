// ================================================================
//  INTERLOCKING X-STOOL  -  parametric, flat-pack, 3 pieces
//  ----------------------------------------------------------------
//  A round seat that keys onto two flat legs. The legs join with a
//  central CROSS-LAP (egg-crate) joint, crossing at 90 deg so they
//  read as an X in plan view. No glue or fasteners: a groove on the
//  seat underside captures the leg tops and stops them spreading.
//  An arched cut at the foot of each panel creates a stable two-foot
//  stance, giving four contact points overall.
//
//  Portfolio sample - parametric CAD (OpenSCAD)
//  Units : millimetres
//  Use   : F5 = preview, F6 = full render, then export STL per part
//          (set `show` to "seat" or "leg" to export a single part).
// ================================================================

/* ----------------------- USER PARAMETERS ----------------------- */
seat_dia     = 320;   // seat diameter
seat_th      = 28;    // seat thickness
leg_h        = 440;   // leg height (floor to seat underside)
leg_span     = 300;   // width of each leg panel (foot to foot)
panel_t      = 20;    // panel / board thickness
foot_arch_w  = 150;   // width of arch cut that forms the two feet
foot_arch_h  = 120;   // height of that arch  (must exceed foot_arch_w/2)
recess_depth = 14;    // depth of the seat-underside locking groove
fit_clear    = 0.30;  // slip-fit clearance for every joint

show = "assembled";   // "assembled" | "exploded" | "seat" | "leg"

$fn = 96;

/* ----------------------- DERIVED ------------------------------- */
slot_w = panel_t + fit_clear;   // width of cross-lap and seat grooves
EPS    = 0.01;

/* ----------------------- PARTS --------------------------------- */

// Arch removed from the foot of a panel -> two feet + a clean span.
module foot_cut() {
    r = foot_arch_w / 2;
    union() {
        translate([-r, -1, -1])
            cube([foot_arch_w, panel_t + 2, foot_arch_h - r + 1]);
        translate([0, -1, foot_arch_h - r])
            rotate([-90, 0, 0])
                cylinder(h = panel_t + 2, r = r);
    }
}

// One flat leg panel. top_slot=true  -> cross-lap slot cut from the top.
//                     top_slot=false -> cross-lap slot cut from the base.
module leg_panel(top_slot = true) {
    difference() {
        translate([-leg_span/2, 0, 0])
            cube([leg_span, panel_t, leg_h]);
        foot_cut();
        if (top_slot)
            translate([-slot_w/2, -1, leg_h/2])
                cube([slot_w, panel_t + 2, leg_h/2 + 1]);
        else
            translate([-slot_w/2, -1, -1])
                cube([slot_w, panel_t + 2, leg_h/2 + 1]);
    }
}

// Round seat with a cross groove on the underside (z = 0 face) that
// locks both leg tops and resists the legs spreading apart.
module seat() {
    difference() {
        cylinder(d = seat_dia, h = seat_th);
        translate([-leg_span/2, -slot_w/2, -EPS])
            cube([leg_span, slot_w, recess_depth + EPS]);
        translate([-slot_w/2, -leg_span/2, -EPS])
            cube([slot_w, leg_span, recess_depth + EPS]);
    }
}

/* ----------------------- ASSEMBLIES ---------------------------- */

module legs() {
    translate([0, -panel_t/2, 0]) leg_panel(true);
    rotate([0, 0, 90]) translate([0, -panel_t/2, 0]) leg_panel(false);
}

module stool_assembled() {
    legs();
    translate([0, 0, leg_h - recess_depth]) seat();
}

module stool_exploded() {
    e = 130;
    translate([0, -panel_t/2, 0]) leg_panel(true);
    translate([0, 0, e])
        rotate([0, 0, 90]) translate([0, -panel_t/2, 0]) leg_panel(false);
    translate([0, 0, leg_h - recess_depth + 2*e]) seat();
}

/* ----------------------- RENDER SELECTOR ----------------------- */
if      (show == "assembled") stool_assembled();
else if (show == "exploded")  stool_exploded();
else if (show == "seat")      seat();
else if (show == "leg")       leg_panel(true);
