// ZHelm original modular concept model.
// Units: millimetres. Coordinate system: +Z up, -Y forward, +X wearer-left.
// This is an industrial-design envelope only: not a fit model, fabrication
// drawing, mechanism, PPE design, or evidence of safe wearable operation.

$fn = 24; // Preview-friendly CGAL complexity; override with -D '$fn=48' for detail.

// Editable envelope assumptions; replace only after headform and fit studies.
helmet_width = 220;
helmet_depth = 285;
helmet_height = 285;
shell_wall_visual = 4;
visor_width = 148;
visor_height = 48;
explode = 0; // 0 = assembled; 1 = presentation exploded
view_mode = "assembled"; // assembled, exploded, front, rear, left, right, top, bottom
show_reference_envelope = false;
show_internal_concept = true;

module ellipsoid(size=[100,100,100]) {
    scale([size[0]/2, size[1]/2, size[2]/2]) sphere(r=1);
}

module shell_outer() {
    translate([0, 7, 4])
        ellipsoid([helmet_width, helmet_depth, helmet_height]);
}

module shell_cavity() {
    translate([0, 9, 4])
        ellipsoid([helmet_width-2*shell_wall_visual,
                   helmet_depth-2*shell_wall_visual,
                   helmet_height-2*shell_wall_visual]);
}

module front_opening_cut() {
    // Removes a broad forward/lower viewing and faceplate region.
    translate([-helmet_width, -helmet_depth/2-30, -helmet_height/2-30])
        cube([2*helmet_width, helmet_depth/2+42, helmet_height*0.70]);
}

module crown_shell() {
    difference() {
        shell_outer();
        shell_cavity();
        front_opening_cut();
        // Rear service opening is a visual seam, not a functional latch.
        translate([-helmet_width*0.34, helmet_depth*0.34, -helmet_height*0.20])
            cube([helmet_width*0.68, helmet_depth*0.24, helmet_height*0.48]);
    }
}

module visor() {
    // Dark, faceted visor placeholder; material and optical performance TBD.
    translate([0, -helmet_depth*0.445, helmet_height*0.105])
        hull() {
            translate([-visor_width/2, 0, -visor_height/2]) sphere(r=2.5);
            translate([ visor_width/2, 0, -visor_height/2]) sphere(r=2.5);
            translate([-visor_width*0.42, 0, visor_height/2]) sphere(r=2.5);
            translate([ visor_width*0.42, 0, visor_height/2]) sphere(r=2.5);
        }
}

module faceplate(explode_amount=0) {
    // Static conceptual lower mask. No hinge, motor, linkage, or pinch geometry.
    translate([0, -helmet_depth*0.455 - explode_amount*22, -helmet_height*0.115])
        hull() {
            translate([-helmet_width*0.36, 0, 18]) sphere(r=7);
            translate([ helmet_width*0.36, 0, 18]) sphere(r=7);
            translate([-helmet_width*0.29, 0, -helmet_height*0.23]) sphere(r=8);
            translate([ helmet_width*0.29, 0, -helmet_height*0.23]) sphere(r=8);
            translate([0, 0, -helmet_height*0.30]) sphere(r=8);
        }
}

module brow_armor() {
    translate([0, -helmet_depth*0.39, helmet_height*0.225])
        hull() {
            translate([-helmet_width*0.39, 0, 0]) sphere(r=9);
            translate([ helmet_width*0.39, 0, 0]) sphere(r=9);
            translate([-helmet_width*0.27, -5, 12]) sphere(r=8);
            translate([ helmet_width*0.27, -5, 12]) sphere(r=8);
        }
}

module side_pods(explode_amount=0) {
    for (side=[-1,1]) {
        translate([side*(helmet_width*0.465 + explode_amount*14), 3, -4])
            ellipsoid([20, helmet_depth*0.48, helmet_height*0.38]);
        // Decorative inset; deliberately contains no electronics or wiring.
        translate([side*(helmet_width*0.478 + explode_amount*14), -4, -7])
            ellipsoid([5, 48, 66]);
    }
}

module rear_service_panel(explode_amount=0) {
    translate([0, helmet_depth*0.455 + explode_amount*12, -helmet_height*0.04])
        ellipsoid([helmet_width*0.55, 8, helmet_height*0.48]);
}

module inner_frame_concept() {
    // Clearance envelope only. Does not represent padding, retention or fit.
    difference() {
        translate([0, 8, -2]) ellipsoid([helmet_width*0.72, helmet_depth*0.70, helmet_height*0.76]);
        translate([0, 8, -2]) ellipsoid([helmet_width*0.66, helmet_depth*0.64, helmet_height*0.70]);
    }
}

module lower_trim() {
    translate([0, -helmet_depth*0.24, -helmet_height*0.37])
        rotate([90,0,0])
            difference() {
                cylinder(h=5, r=helmet_width*0.31, center=true);
                cylinder(h=7, r=helmet_width*0.285, center=true);
            }
}

module reference_envelope() {
    %color([0.2,0.7,1,0.16])
        translate([0, 12, -helmet_height*0.05])
            ellipsoid([helmet_width*0.66, helmet_depth*0.62, helmet_height*0.66]);
}

module assembly(explode_amount=0) {
    color([0.72,0.76,0.82]) crown_shell();
    color([0.12,0.16,0.22]) visor();
    color([0.48,0.53,0.60]) faceplate(explode_amount);
    color([0.62,0.67,0.74]) brow_armor();
    color([0.42,0.48,0.56]) side_pods(explode_amount);
    color([0.55,0.60,0.68]) rear_service_panel(explode_amount);
    if (show_internal_concept)
        color([0.2,0.55,0.65,0.35]) inner_frame_concept();
    color([0.32,0.37,0.44]) lower_trim();
    if (show_reference_envelope) reference_envelope();
}

// Orthographic modes use projection() so OpenSCAD can export clean SVG previews.
// Front is viewed from -Y; rear from +Y; left/right refer to wearer orientation.
if (view_mode == "assembled") {
    assembly(explode_amount=explode);
} else if (view_mode == "exploded") {
    assembly(explode_amount=1);
} else if (view_mode == "front") {
    projection(cut=false) rotate([-90,0,0]) assembly();
} else if (view_mode == "rear") {
    projection(cut=false) rotate([90,0,0]) assembly();
} else if (view_mode == "left") {
    projection(cut=false) rotate([0,-90,0]) assembly();
} else if (view_mode == "right") {
    projection(cut=false) rotate([0,90,0]) assembly();
} else if (view_mode == "top") {
    projection(cut=false) assembly();
} else if (view_mode == "bottom") {
    projection(cut=false) rotate([180,0,0]) assembly();
} else {
    assert(false, "Unsupported view_mode. See cad/README.md.");
}
