// ================================================================
//  BLOCK-N TROPHY  -  parametric monument letter on a plinth
//  ----------------------------------------------------------------
//  A bold block letter "N" standing as a trophy on a two-tier
//  tapered plinth, an original stylised tribute to Northwestern's
//  collegiate purple N (not a reproduction of the trademarked
//  wordmark). The letter is built from two uprights and a diagonal,
//  softly filleted, with a gentle front-to-back taper for weight.
//  The plinth carries a recessed nameplate panel for engraving.
//  Print/CNC in purple, or render with the preview colours below.
//
//  Portfolio sample - parametric CAD (OpenSCAD)
//  Units : millimetres
//  Use   : F5 preview, F6 render. Set `show` to export each part.
// ================================================================

/* ----------------------- USER PARAMETERS ----------------------- */
N_h     = 120;   // letter height
N_w     = 104;   // letter width
stroke  = 27;    // stroke (bar) thickness
Ndepth  = 32;    // letter depth (front to back)
fillet  = 2.5;   // corner softening on the letter
taper   = 0.90;  // back-face scale (1 = no taper)

base_w     = 160;  base_d     = 90;   // plinth footprint (bottom)
base_w_top = 128;  base_d_top = 72;   // plinth footprint (top)
plinth_h   = 24;                      // lower tier height
plate_w    = 120;  plate_d    = 64;   // upper tier footprint
plate_h    = 12;                      // upper tier height

show = "trophy";  // "trophy" | "n" | "base"

$fn = 64;

/* ----------------------- LETTER -------------------------------- */
module N2d() {
    translate([-N_w/2, -N_h/2])
        offset(r = fillet) offset(r = -fillet)
            union() {
                square([stroke, N_h]);                          // left upright
                translate([N_w - stroke, 0]) square([stroke, N_h]); // right upright
                polygon(points = [[0, N_h], [stroke, N_h],
                                  [N_w, 0], [N_w - stroke, 0]]);    // diagonal
            }
}
module N3d()       { linear_extrude(height = Ndepth, scale = taper) N2d(); }
module N_standing(){ rotate([90, 0, 0]) translate([0, 0, -Ndepth/2]) N3d(); }

/* ----------------------- PLINTH -------------------------------- */
module tapered_box(bw, bd, tw, td, h) {
    hull() {
        linear_extrude(0.1) square([bw, bd], center = true);
        translate([0, 0, h - 0.1]) linear_extrude(0.1) square([tw, td], center = true);
    }
}

module base_assembly() {
    difference() {
        union() {
            tapered_box(base_w, base_d, base_w_top, base_d_top, plinth_h);
            translate([0, 0, plinth_h - 0.01])
                tapered_box(base_w_top, base_d_top, plate_w, plate_d, plate_h);
        }
        // recessed nameplate panel on the front face
        translate([0, -base_d/2 + 2, plinth_h*0.45])
            cube([base_w*0.5, 4, plinth_h*0.42], center = true);
    }
}

/* ----------------------- TROPHY -------------------------------- */
module trophy() {
    color("Silver") base_assembly();
    translate([0, 0, plinth_h + plate_h + N_h/2])
        color("#4E2A84") N_standing();   // Northwestern purple (preview only)
}

/* ----------------------- RENDER SELECTOR ----------------------- */
if      (show == "trophy") trophy();
else if (show == "n")      N_standing();
else if (show == "base")   base_assembly();
