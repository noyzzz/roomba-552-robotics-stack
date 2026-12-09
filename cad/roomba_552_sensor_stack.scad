/*
  Roomba 500/600 series robotics stack

  Reuses the CC BY-SA iRobot cover mesh by Orion Lawlor / Andreas Weidlinger.
  Select one value for `part`, render (F6), then export STL.

  Coordinate convention: +Y is the front / lighthouse side of the Roomba.
*/

$fn = 64;
part = "assembly"; // assembly, clip_test, base_full, base_q1..base_q4, lower_deck, lidar_deck, d415_bracket

base_mesh = "../reference/base-faceplate/files/irobot_cover_v4.stl";

// General print clearances
eps = 0.1;
m4_clear = 4.5;
m3_clear = 3.4;
m25_clear = 2.9;

// Deck geometry. 180 mm long so the deck fits a 180 x 180 mm bed (Bambu Lab A1 mini).
lower_size = [180, 120, 4];
lower_corner_r = 10;
base_mount_x = 80;
base_mount_y = 45;

// Raspberry Pi 5: 85 x 56 mm PCB, 58 x 49 mm mounting pattern.
pi_center = [-47, 0]; // keeps the 85 mm PCB inside the 180 mm deck
pi_pattern = [58, 49];

// Waveshare UPS Module 3S: 60 x 93 mm, 46 x 86 mm mounting pattern.
ups_center = [48, 0];
ups_pattern = [46, 86];

// Upper deck and tower
lidar_deck_d = 130;
tower_pattern = [90, 70];
lower_deck_z = 16;
lidar_deck_z = 86;

// Lightening cutouts in both decks: less plastic and print time. Set false for
// solid decks. Every hole keeps a solid ring and the edges keep a solid frame.
lighten_decks = true;
lighten_rib = 3;      // minimum web between cutouts
lighten_edge = 8;     // solid frame around each deck's outline

module rounded_plate(size, radius) {
    hull() {
        for (x = [-size[0]/2 + radius, size[0]/2 - radius])
            for (y = [-size[1]/2 + radius, size[1]/2 - radius])
                translate([x, y, 0]) cylinder(h=size[2], r=radius);
    }
}

module deck_outline_2d(size, radius) {
    hull()
        for (x = [-size[0]/2 + radius, size[0]/2 - radius])
            for (y = [-size[1]/2 + radius, size[1]/2 - radius])
                translate([x, y]) circle(r=radius);
}

module hex_grid_2d(cell, pitch, extent) {
    row = pitch * sqrt(3) / 2;
    for (j = [-ceil(extent[1]/row) : ceil(extent[1]/row)])
        for (i = [-ceil(extent[0]/pitch) - 1 : ceil(extent[0]/pitch) + 1])
            translate([i * pitch + (j % 2) * pitch / 2, j * row])
                rotate(30) circle(d=cell / cos(30), $fn=6);
}

// Removes slivers narrower than 2*r and rounds the cutout corners.
module open_2d(r) { offset(r=r) offset(delta=-r) children(); }

module ring_keepout_2d(center, spacing, d) {
    for (x = [-spacing[0]/2, spacing[0]/2])
        for (y = [-spacing[1]/2, spacing[1]/2])
            translate([center[0] + x, center[1] + y]) circle(d=d);
}

module lower_deck_cutouts_2d() {
    open_2d(2.5) difference() {
        intersection() {
            offset(delta=-lighten_edge) deck_outline_2d(lower_size, lower_corner_r);
            hex_grid_2d(14, 14 + lighten_rib, lower_size / 2);
        }
        ring_keepout_2d([0,0], [2*base_mount_x, 2*base_mount_y], m4_clear + 10);
        ring_keepout_2d([0,0], tower_pattern, m4_clear + 12);
        ring_keepout_2d(pi_center, pi_pattern, m25_clear + 9);
        ring_keepout_2d(ups_center, ups_pattern, m3_clear + 9);
        circle(d=22 + 8);                                   // central cable hole
        translate([-lower_size[0]/2, 29]) square([lower_size[0], 34]);  // D415 bracket flange and front edge
        translate([-lower_size[0]/2, -28]) square([30, 38]);  // mini-DIN notch and strain-relief slots
    }
}

module lidar_deck_cutouts_2d() {
    open_2d(1.5) difference() {
        difference() { circle(r=48); circle(r=21); }
        for (a = [0:45:315]) rotate(a) translate([0, -5.5]) square([lidar_deck_d, 11]);  // LiDAR slot spokes
        ring_keepout_2d([0,0], tower_pattern, m4_clear + 14);
    }
}

module hole_pattern(center, spacing, diameter, height=20) {
    for (x = [-spacing[0]/2, spacing[0]/2])
        for (y = [-spacing[1]/2, spacing[1]/2])
            translate([center[0] + x, center[1] + y, -eps])
                cylinder(h=height, d=diameter);
}

module base_with_mount_holes() {
    difference() {
        // Source mesh is modeled with its clips in +Z. Flip it so the smooth
        // face is upward and the 13 mm factory-style clips enter the Roomba.
        mirror([0,0,1]) import(base_mesh, convexity=10);

        // Through-holes must span the negative-Z clip geometry.
        for (x=[-base_mount_x,base_mount_x])
            for (y=[-base_mount_y,base_mount_y])
                translate([x,y,-20]) cylinder(h=50,d=m4_clear);

        // Keep the Roomba 7-pin mini-DIN/cable area open and removable.
        translate([-86,-10,-20]) cylinder(h=50,d=22);
    }
}

// Four pieces fit a 180 x 180 mm printer (Bambu Lab A1 mini). The lower deck ties them together.
module base_quadrant(xsign=1, ysign=1) {
    intersection() {
        base_with_mount_holes();
        translate([
            xsign > 0 ? 0.2 : -170,
            ysign > 0 ? 0.2 : -170,
            -20
        ]) cube([169.8,169.8,50]);
    }
}

// Small section around one factory-style snap clip. Print this before the full
// faceplate to verify PETG shrinkage and clip engagement on the actual Roomba.
module clip_test() {
    intersection() {
        base_with_mount_holes();
        translate([101,64,-20]) cube([38,38,25]);
    }
}

module lower_deck() {
    difference() {
        rounded_plate(lower_size, lower_corner_r);

        // Four M4 fasteners down to the four cover quadrants.
        hole_pattern([0,0], [2*base_mount_x, 2*base_mount_y], m4_clear);

        // Raspberry Pi 5 mounting holes.
        hole_pattern(pi_center, pi_pattern, m25_clear);

        // Waveshare UPS Module 3S mounting holes.
        hole_pattern(ups_center, ups_pattern, m3_clear);

        // Four M4 tower holes for the RPLIDAR deck.
        hole_pattern([0,0], tower_pattern, m4_clear);

        // D415 bracket: two M4 bolts at the front edge.
        for (x=[-50,50])
            translate([x, 52, -eps]) cylinder(h=20, d=m4_clear);

        // Cable pass-throughs between Pi, UPS and upper sensor deck.
        translate([0, 0, -eps]) cylinder(h=20, d=22);
        translate([6, 40, -eps]) hull() {
            translate([-10,0,0]) cylinder(h=20, d=10);
            translate([ 10,0,0]) cylinder(h=20, d=10);
        }

        // Side-open route directly above the Roomba OI mini-DIN connector.
        // The plug can be removed without taking apart the tower.
        hull() {
            translate([-86,-10,-eps]) cylinder(h=20,d=22);
            translate([-105,-10,-eps]) cylinder(h=20,d=22);
        }

        // Pair of slots for a small reusable cable tie / strain relief.
        for (y=[-18,-2])
            translate([-70,y,-eps]) hull() {
                translate([-3,0,0]) cylinder(h=20,d=3.5);
                translate([ 3,0,0]) cylinder(h=20,d=3.5);
            }

        if (lighten_decks)
            translate([0,0,-eps]) linear_extrude(height=20) lower_deck_cutouts_2d();

        // Ventilation slots, kept clear of all mounting patterns.
        if (!lighten_decks) for (y=[-36,36])
            translate([-5,y,-eps]) hull() {
                translate([-10,0,0]) cylinder(h=20,d=6);
                translate([ 10,0,0]) cylinder(h=20,d=6);
            }
    }
}

module radial_slot(angle, r1=27, r2=52, width=3.6) {
    rotate([0,0,angle]) hull() {
        translate([r1,0,-eps]) cylinder(h=20,d=width);
        translate([r2,0,-eps]) cylinder(h=20,d=width);
    }
}

module lidar_deck() {
    difference() {
        cylinder(h=4, d=lidar_deck_d);

        // Tower mounting holes.
        hole_pattern([0,0], tower_pattern, m4_clear);

        // Universal radial slots for common RPLIDAR A/C/S-series bases.
        for (a=[0,45,90,135,180,225,270,315]) radial_slot(a);

        // Central cable passage. Side exit remains available around the plate edge.
        cylinder(h=20, d=28, center=false);

        if (lighten_decks)
            translate([0,0,-eps]) linear_extrude(height=20) lidar_deck_cutouts_2d();
    }
}

module d415_bracket() {
    // Fixed forward-facing bracket. Camera is 99 x 23 x 20 mm.
    // Two rear M3 holes are 45 mm apart; use M3x6 screws so insertion is <= 3 mm.
    difference() {
        union() {
            // Base flange
            translate([-58,-12,0]) cube([116,24,4]);

            // Upright camera plate at the forward edge (+Y)
            translate([-56,8,4]) cube([112,4,34]);

            // End gussets
            for (x=[-54,50])
                translate([x,-8,4])
                    hull() {
                        cube([4,18,2]);
                        translate([0,16,0]) cube([4,2,30]);
                    }
        }

        // Bolts to lower deck
        for (x=[-50,50])
            translate([x,0,-eps]) cylinder(h=12,d=m4_clear);

        // D415 rear mounting screws, axes along Y
        for (x=[-22.5,22.5])
            translate([x,7.5,21]) rotate([-90,0,0]) cylinder(h=7,d=m3_clear);

        // Camera USB cable / ventilation relief
        translate([-12,7.5,27]) cube([24,7,8]);
    }
}

module preview_standoff_pattern(spacing, z0, height, diameter=8) {
    for (x=[-spacing[0]/2,spacing[0]/2])
        for (y=[-spacing[1]/2,spacing[1]/2])
            translate([x,y,z0]) difference() {
                cylinder(h=height,d=diameter);
                translate([0,0,-eps]) cylinder(h=height+2*eps,d=m4_clear);
            }
}

// Non-printing component envelopes for placement and clearance checks.
// Official source CAD is stored under reference/components/. These lightweight
// envelopes keep OpenSCAD previews responsive and make the stack easy to read.
module pi5_preview() {
    color([0.05,0.45,0.16]) translate([pi_center[0]-42.5,pi_center[1]-28,lower_deck_z+10])
        cube([85,56,1.6]);
    color("silver") translate([pi_center[0]-30,pi_center[1]-33,lower_deck_z+11.6]) cube([31,8,16]);
    color("silver") translate([pi_center[0]+14,pi_center[1]-33,lower_deck_z+11.6]) cube([22,8,14]);
}

module ups_preview() {
    // 60 x 93 mm PCB with three 18650 cells fitted to the holder.
    color([0.08,0.15,0.22]) translate([ups_center[0]-30,ups_center[1]-46.5,lower_deck_z+10])
        cube([60,93,1.6]);
    for (x=[ups_center[0]-18,ups_center[0],ups_center[0]+18])
        color([0.15,0.35,0.85]) translate([x,ups_center[1]-32,lower_deck_z+13])
            rotate([-90,0,0]) cylinder(h=65,d=18.6);
}

module d415_preview() {
    // Camera sits ahead of the upright; its optical face points toward +Y.
    color([0.08,0.08,0.08]) translate([-49.5,64,31]) cube([99,23,20]);
    for (x=[-31,0,31])
        color([0.15,0.15,0.18]) translate([x,87.1,41]) rotate([90,0,0]) cylinder(h=0.8,d=10);
}

module generic_lidar_preview() {
    // Placeholder only until the exact RPLIDAR model is selected.
    color([0.12,0.12,0.14]) translate([0,0,lidar_deck_z+4]) cylinder(h=38,d=100);
    color([0.18,0.45,0.75,0.45]) translate([0,0,lidar_deck_z+25]) cylinder(h=8,d=104);
}

module assembly() {
    // Preview as one faceplate for fast CSG display. The printable version is
    // divided into four quadrants, joined rigidly by the orange lower deck.
    color([0.30,0.30,0.32]) base_with_mount_holes();
    color("orange") translate([0,0,lower_deck_z]) lower_deck();
    color("silver") preview_standoff_pattern([2*base_mount_x,2*base_mount_y],0,lower_deck_z);
    color("silver") preview_standoff_pattern(tower_pattern,lower_deck_z+4,lidar_deck_z-lower_deck_z-4);
    color("royalblue") translate([0,0,lidar_deck_z]) lidar_deck();
    color("black") translate([0,52,lower_deck_z+4]) d415_bracket();
    pi5_preview();
    ups_preview();
    d415_preview();
    generic_lidar_preview();
}

if (part == "assembly") assembly();
else if (part == "clip_test") clip_test();
else if (part == "base_full") base_with_mount_holes();
else if (part == "base_q1") base_quadrant( 1, 1);
else if (part == "base_q2") base_quadrant(-1, 1);
else if (part == "base_q3") base_quadrant(-1,-1);
else if (part == "base_q4") base_quadrant( 1,-1);
else if (part == "lower_deck") lower_deck();
else if (part == "lidar_deck") lidar_deck();
else if (part == "d415_bracket") d415_bracket();

