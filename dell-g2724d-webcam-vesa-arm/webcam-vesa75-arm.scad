// Kobra S1 (250x250x250mm) Edition: 2-Piece Bolted Arm + Vertical Head + Printable Fasteners
// Every part fits easily inside 250x250mm flat on the bed!
// Set `plate = 1` for the 2 arm halves, `plate = 2` for the vertical head & all fasteners.

plate = 1; // Change to 2 to export Plate 2!

$fn = 64;

// --- Main Geometry Parameters ---
vesa75_spacing   = 75;
recess_clearance = 21;     // Clears the ~17mm pocket depth + rear shell ridge
arm_reach        = 301;    // Puts inner edge of swivel deck at x = 269mm (exact 250mm clear span after the 19mm riser!)
arm_height       = 26;
arm_thickness    = 5.5;
rib_depth        = 6;

// Split joint location (x = 150mm splits the 326mm arm into ~159mm + ~167mm pieces!)
split_x          = 150;
lap_len          = 36;     // 36mm overlapping keyed lap joint (super rigid!)

deck_width       = 64;
deck_depth       = 58;
yaw_radius       = 24;
yaw_max_angle    = 45;
lat_slide        = 16;

vert_wall_width  = 34;
vert_wall_height = 42;
vert_slot_travel = 14;

hole_vesa_pin    = 4.3;
hole_m6_clear    = 6.4;
hole_tripod_clr  = 6.7;

// ==========================================
// PART 1A: REAR ARM HALF (Cleared for 20mm Pocket Wall + Circular Dome Relief)
// ==========================================
module arm_rear_half() {
    flange_thick = 5.5;
    pin_grip_thick = 4.0;
    z_offset = recess_clearance; // 15mm step-out clears the ~12mm Dell pocket depth

    // VESA center is 37.5mm inward (-X) from the VESA 75 holes.
    vesa_center_x = -vesa75_spacing / 2; // -37.5mm
    dome_clear_r  = 46.5;

    difference() {
        union() {
            // Two VESA 75 mounting bosses (at x = 0, y = +/-37.5mm)
            translate([0,  vesa75_spacing/2, 0]) cylinder(d=18, h=flange_thick);
            translate([0, -vesa75_spacing/2, 0]) cylinder(d=18, h=flange_thick);

            // Curved outer bridge connecting top & bottom VESA 75 bosses (stays inside x <= 19mm pocket wall!)
            hull() {
                translate([0,  vesa75_spacing/2, 0]) cylinder(d=16, h=flange_thick);
                translate([11,  18, 0]) cylinder(d=16, h=flange_thick);
                translate([11, -18, 0]) cylinder(d=16, h=flange_thick);
                translate([0, -vesa75_spacing/2, 0]) cylinder(d=16, h=flange_thick);
            }

            // Step-out riser block positioned at x = 8..19mm (clears the 20mm Dell VESA pocket edge!)
            translate([8, -arm_height/2, 0])
                cube([11, arm_height, z_offset + arm_thickness]);

            // Wide sloped ramp gusset bridging the curved flange (x=5) up to the step-out riser (x=8..19)
            hull() {
                translate([5, -arm_height/2 - 4, 0]) cube([4, arm_height + 8, flange_thick]);
                translate([8, -arm_height/2, 0]) cube([11, arm_height, z_offset + arm_thickness]);
            }

            // Upper & lower diagonal gusset fins tying VESA 75 bosses into the step-out riser (all <= x=19mm)
            for (sy = [-1, 1]) {
                hull() {
                    translate([2, sy * (vesa75_spacing/2 - 6), 0]) cylinder(d=9, h=flange_thick);
                    translate([8, sy * (arm_height/2 - 2), 0]) cube([11, 4, z_offset + arm_thickness]);
                }
            }

            // Main horizontal beam starting at x=8 (elevated at z = 15mm, clearing the 20mm pocket wall cleanly)
            beam_end = split_x + lap_len/2;
            translate([8, -arm_height/2, z_offset])
                cube([beam_end - 8, arm_height, arm_thickness]);

            // C-channel ribs starting at x=8 up to the lap joint
            rib_end = split_x - lap_len/2;
            translate([8, -arm_height/2, z_offset + arm_thickness])
                cube([rib_end - 8, 4.0, rib_depth]);
            translate([8,  arm_height/2 - 4.0, z_offset + arm_thickness])
                cube([rib_end - 8, 4.0, rib_depth]);
        }

        // Circular cutout clearing the raised central dome on the VESA bracket
        translate([vesa_center_x, 0, -1])
            cylinder(r=dome_clear_r, h=flange_thick + 3);

        // VESA 75 pin holes + counterbores (4.0mm clamping grip)
        for (vy = [-vesa75_spacing/2, vesa75_spacing/2]) {
            translate([0, vy, -1]) cylinder(d=hole_vesa_pin, h=10);
            translate([0, vy, pin_grip_thick]) cylinder(d=12.5, h=flange_thick);
        }

        // Recessed half-lap pocket on the back (+Z) face
        translate([split_x - lap_len/2, -arm_height/2 - 1, z_offset + arm_thickness/2])
            cube([lap_len + 2, arm_height + 2, arm_thickness]);

        // Two M6 bolt holes through the lap joint
        for (bx = [split_x - 10, split_x + 10]) {
            translate([bx, 0, z_offset - 2]) cylinder(d=hole_m6_clear, h=15);
        }
    }
}

// ==========================================
// PART 1B: FRONT ARM HALF (Lap Tongue + Swivel Deck)
// ==========================================
module arm_front_half() {
    z_offset = recess_clearance;
    lap_start = split_x - lap_len/2;
    rib_start = split_x + lap_len/2;
    end_x = arm_reach + deck_width/2;

    difference() {
        union() {
            // Overlapping half-lap tongue (sits on +Z side of rear half's pocket, with 0.25mm fit tolerance)
            translate([lap_start + 0.3, -arm_height/2, z_offset + arm_thickness/2 + 0.15])
                cube([lap_len - 0.3, arm_height, arm_thickness/2 - 0.15]);

            // Full-thickness beam from rib_start out to swivel deck
            translate([rib_start, -arm_height/2, z_offset])
                cube([end_x - rib_start, arm_height, arm_thickness]);

            // C-channel ribs extending over the lap joint for extra bending stiffness!
            translate([lap_start + 0.3, -arm_height/2, z_offset + arm_thickness])
                cube([end_x - lap_start - 0.3, 4.0, rib_depth]);
            translate([lap_start + 0.3,  arm_height/2 - 4.0, z_offset + arm_thickness])
                cube([end_x - lap_start - 0.3, 4.0, rib_depth]);

            // Swivel deck shelf
            deck_start_x = arm_reach - deck_width/2;
            deck_front_z = z_offset - deck_depth + arm_thickness;
            translate([deck_start_x, -arm_height/2, deck_front_z]) {
                cube([deck_width, 5.5, deck_depth]);
                for (gx = [0, deck_width - 5]) {
                    translate([gx, 5.5, deck_depth - 18])
                        cube([5, arm_height - 5.5, 18]);
                }
            }
        }

        // Two M6 bolt holes through the lap joint
        for (bx = [split_x - 10, split_x + 10]) {
            translate([bx, 0, z_offset - 2]) cylinder(d=hole_m6_clear, h=20);
        }

        // Swivel deck slots & ticks
        deck_start_x = arm_reach - deck_width/2;
        deck_front_z = z_offset - deck_depth + arm_thickness;
        piv_x = deck_width / 2;
        piv_z = 16;

        translate([deck_start_x, -arm_height/2, deck_front_z]) {
            hull() {
                translate([piv_x - lat_slide/2, -1, piv_z])
                    rotate([-90, 0, 0]) cylinder(d=hole_m6_clear, h=10);
                translate([piv_x + lat_slide/2, -1, piv_z])
                    rotate([-90, 0, 0]) cylinder(d=hole_m6_clear, h=10);
            }
            for (a = [-yaw_max_angle : 3 : yaw_max_angle - 3]) {
                hull() {
                    translate([piv_x + yaw_radius * sin(a), -1, piv_z + yaw_radius * cos(a)])
                        rotate([-90, 0, 0]) cylinder(d=hole_m6_clear, h=10);
                    translate([piv_x + yaw_radius * sin(a + 3), -1, piv_z + yaw_radius * cos(a + 3)])
                        rotate([-90, 0, 0]) cylinder(d=hole_m6_clear, h=10);
                }
            }
            for (tick = [-45, -30, -15, 0, 15, 30, 45]) {
                translate([piv_x + (yaw_radius + 5.5) * sin(tick), -0.4, piv_z + (yaw_radius + 5.5) * cos(tick)])
                    rotate([0, -tick, 0])
                    cube([0.8, 1.2, 3], center=true);
            }
        }
    }
}

// ==========================================
// PART 2: REINFORCED & FLUSH-TRIMMED VERTICAL L-HEAD
// ==========================================
module vertical_head_footprint(h) {
    hull() {
        translate([-vert_wall_width/2, -11, 0])
            cube([vert_wall_width, 14, h]);
        translate([0, yaw_radius, 0])
            cylinder(d=18, h=h);
    }
}

module vertical_camera_head() {
    base_thick = 6.0;
    wall_thick = 5.5;

    difference() {
        union() {
            // Base plate
            vertical_head_footprint(base_thick);

            // Upright vertical backing wall
            translate([-vert_wall_width/2, -11, 0])
                cube([vert_wall_width, wall_thick, vert_wall_height]);

            // Side gussets trimmed cleanly to follow the exact tapered bottom footprint!
            intersection() {
                vertical_head_footprint(vert_wall_height);
                for (sx = [-vert_wall_width/2, vert_wall_width/2 - 5.5]) {
                    hull() {
                        translate([sx, -11, base_thick - 1])
                            cube([5.5, wall_thick, vert_wall_height - base_thick + 1]);
                        translate([sx, -11, base_thick - 1])
                            cube([5.5, 26, 3]);
                    }
                }
            }

            // Center root fillet rib bridging the wall base to the pivot boss
            hull() {
                translate([-5, -11, base_thick - 1]) cube([10, wall_thick + 4, 5]);
                translate([-5, -11, base_thick - 1]) cube([10, wall_thick, 10]);
            }
        }

        // Front M6 pivot hole
        translate([0, 0, -1]) cylinder(d=hole_m6_clear, h=12);

        // Rear M6 yaw-lock hole
        translate([0, yaw_radius, -1]) cylinder(d=hole_m6_clear, h=12);

        // Vertical slot for 1/4"-20 camera screw
        hull() {
            translate([0, -13, 19]) rotate([-90, 0, 0]) cylinder(d=hole_tripod_clr, h=10);
            translate([0, -13, 19 + vert_slot_travel]) rotate([-90, 0, 0]) cylinder(d=hole_tripod_clr, h=10);
        }
    }
}

// ==========================================
// FASTENERS
// ==========================================
module coarse_thread(d_major, pitch, length, internal=false) {
    tol = internal ? 0.35 : 0.0;
    r_maj = (d_major + tol) / 2;
    r_min = r_maj - pitch * 0.45;
    turns = length / pitch;
    steps = ceil(turns * 24);

    union() {
        cylinder(r=r_min, h=length);
        for (i = [0 : steps - 1]) {
            z0 = (i / steps) * length;
            z1 = ((i + 1) / steps) * length;
            a0 = (i / 24) * 360;
            a1 = ((i + 1) / 24) * 360;
            hull() {
                translate([0, 0, z0]) rotate([0, 0, a0])
                    translate([r_min - 0.2, 0, 0]) scale([1, 1, pitch * 0.55]) sphere(r=r_maj - r_min + 0.2, $fn=12);
                translate([0, 0, z1]) rotate([0, 0, a1])
                    translate([r_min - 0.2, 0, 0]) scale([1, 1, pitch * 0.55]) sphere(r=r_maj - r_min + 0.2, $fn=12);
            }
        }
    }
}

module knurled_knob(d=16, h=5) {
    difference() {
        cylinder(d=d, h=h);
        for (a = [0 : 20 : 340]) {
            rotate([0, 0, a]) translate([d/2, 0, -1]) cylinder(d=1.6, h=h+2, $fn=12);
        }
    }
}

module m6_thumbscrew(shaft_len=17.5) {
    knurled_knob(d=16, h=5);
    translate([0, 0, 5]) cylinder(d=5.8, h=3);
    translate([0, 0, 8]) coarse_thread(d_major=5.9, pitch=1.25, length=shaft_len - 3, internal=false);
}

module m6_nut() {
    difference() {
        knurled_knob(d=16, h=5.5);
        translate([0, 0, -0.5]) coarse_thread(d_major=6.0, pitch=1.25, length=6.5, internal=true);
    }
}

module camera_1_4_20_screw() {
    intersection() {
        union() {
            rotate([0, 90, 0]) knurled_knob(d=18, h=5);
            translate([5, 0, 0]) rotate([0, 90, 0]) cylinder(d=6.2, h=6.0);
            translate([11.0, 0, 0]) rotate([0, 90, 0])
                coarse_thread(d_major=6.25, pitch=1.27, length=6.0, internal=false);
        }
        translate([-2, -12, -2.55]) cube([25, 24, 15]);
    }
}

module flat_washer(id=6.6, od=16, h=1.6) {
    difference() {
        cylinder(d=od, h=h);
        translate([0, 0, -1]) cylinder(d=id, h=h+2);
    }
}

module vesa_rivet_pin() {
    difference() {
        union() {
            cylinder(d=11, h=2.5);
            translate([0, 0, 2.5]) cylinder(d=4.15, h=7.5);
            translate([0, 0, 8.8]) cylinder(d1=4.5, d2=4.0, h=1.5);
        }
        translate([0, 0, -1]) cylinder(d=2.1, h=7.5);
        translate([0, 0, 6.5]) cylinder(d1=2.1, d2=1.4, h=4.5);
        translate([-4, -0.35, 4.5]) cube([8, 0.7, 7]);
        translate([-0.35, -4, 4.5]) cube([0.7, 8, 7]);
    }
}

module vesa_wedge_pin() {
    cylinder(d=7, h=2);
    translate([0, 0, 2]) cylinder(d1=2.05, d2=1.85, h=8.2);
}

// ==========================================
// PLATE SELECTOR
// ==========================================
if (plate == 1) {
    arm_rear_half();
    translate([-130, -65, 0]) arm_front_half();
} else {
    vertical_camera_head();

    for (i = [0 : 3]) {
        translate([35 + i*22, 10, 0]) m6_thumbscrew(17.5);
        translate([35 + i*22, -14, 0]) m6_nut();
    }

    translate([35, -38, 2.55]) camera_1_4_20_screw();
    translate([65, -38, 0]) flat_washer(id=6.8, od=16, h=1.6);
    translate([86, -38, 0]) flat_washer(id=6.5, od=15, h=1.5);

    translate([35, -60, 0]) vesa_rivet_pin();
    translate([52, -60, 0]) vesa_rivet_pin();
    translate([69, -60, 0]) vesa_wedge_pin();
    translate([82, -60, 0]) vesa_wedge_pin();
}
