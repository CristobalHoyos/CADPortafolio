// ================================================================
//  HARD GLASSES CASE  -  parametric, 2-piece telescoping clamshell
//  ----------------------------------------------------------------
//  A rigid protective case for eyeglasses: a lower shell and an
//  upper shell (lid) that telescope together over a registration
//  tongue, so the case closes positively without a separate hinge
//  or clasp. The footprint is a tapered lozenge - wider at the lens
//  end, narrower at the bridge - to cradle folded glasses. A thumb
//  scallop at the front lets you part the halves to open it.
//
//  Portfolio sample - parametric CAD (OpenSCAD)
//  Units : millimetres
//  Use   : F5 preview, F6 render. Set `show` to export each part.
// ================================================================

/* ----------------------- USER PARAMETERS ----------------------- */
L        = 165;   // overall length
w_lens   = 64;    // width at the lens (wide) end
w_bridge = 44;    // width at the bridge (narrow) end
H        = 40;    // overall height (closed)
wall     = 2.6;   // shell wall thickness
lid_h    = 17;    // height of the lid portion
lip_h    = 9;     // height of the registration tongue
fit_clr  = 0.35;  // clearance between tongue and lid

show = "closed";  // "closed" | "open" | "base" | "lid"

$fn = 72;

/* ----------------------- DERIVED ------------------------------- */
base_h = H - lid_h;
EPS    = 0.02;

/* ----------------------- 2D FOOTPRINT -------------------------- */
// Tapered lozenge as the hull of two circles; `shrink` insets it.
module foot2d(shrink = 0) {
    offset(r = -shrink)
        hull() {
            translate([-L/2 + w_lens/2,  0]) circle(d = w_lens);
            translate([ L/2 - w_bridge/2, 0]) circle(d = w_bridge);
        }
}
module ext(shrink, h) { linear_extrude(height = h) foot2d(shrink); }

/* ----------------------- PARTS --------------------------------- */

// Lower shell: closed floor, open top, with a thin tongue ring on
// top that the lid telescopes over.
module case_base() {
    union() {
        difference() {
            ext(0, base_h);                          // outer body
            translate([0, 0, wall]) ext(wall, base_h);   // hollow, keeps floor
        }
        // registration tongue (thin upstand, set in by wall + clearance)
        translate([0, 0, base_h - EPS])
            difference() {
                ext(wall + fit_clr, lip_h);                 // tongue outer
                translate([0, 0, -1]) ext(2*wall + fit_clr, lip_h + 2); // hollow
            }
    }
}

// Upper shell (lid): closed top, open bottom, cavity wraps the tongue.
// A thumb scallop at the front-bottom edge aids opening.
module case_lid() {
    difference() {
        ext(0, lid_h);                       // outer cap
        ext(wall, lid_h - wall);             // cavity, leaves the top closed
        translate([-L/2 + 1, 0, 4])          // thumb scallop at the front
            rotate([0, 90, 0]) cylinder(d = 18, h = 12, center = true);
    }
}

/* ----------------------- RENDER SELECTOR ----------------------- */
if (show == "closed") {
    case_base();
    translate([0, 0, base_h]) case_lid();
} else if (show == "open") {
    case_base();
    translate([0, 0, base_h + 70]) case_lid();   // lid lifted for clarity
} else if (show == "base") {
    case_base();
} else if (show == "lid") {
    case_lid();
}
