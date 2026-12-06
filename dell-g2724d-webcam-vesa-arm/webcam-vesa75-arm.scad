// Kobra S1 (250x250x250mm) Edition: 2-Piece Bolted Arm + Vertical Head + Printable Fasteners
// Every part fits easily inside 250x250mm flat on the bed!
// Set `plate = 1` for the 2 arm halves, `plate = 2` for the vertical head & all fasteners.

plate = 1; // Change to 2 to export Plate 2!

$fn = 64;

// --- Main Geometry Parameters ---
vesa75_spacing   = 75;
recess_clearance = 21;     // Clears the ~17mm pocket depth + rear shell ridge
arm_reach        = 311;    // Puts inner edge of swivel deck at x = 279mm (exact 260mm clear span after the 19mm riser!)
arm_height       = 26;
arm_thickness    = 5.5;
rib_depth        = 6;

// Split joint location (x = 165mm splits the 352mm arm into ~192mm + ~196mm pieces!)
split_x          = 165;
lap_len          = 36;     // 36mm overlapping keyed lap joint (super rigid!)

deck_width       = 64;
deck_depth       = 58;
yaw_radius       = 24;
yaw_max_angle    = 45;
lat_slide        = 16;

vert_wall_width  = 38;     // Widened from 34mm to 38mm for generous inner clearance
vert_wall_height = 44;
vert_slot_travel = 14;

hole_vesa_pin    = 4.3;
hole_m6_clear    = 6.4;
hole_tripod_clr  = 6.7;

// ==========================================
// PART 1A: REAR ARM HALF
// ==========================================
module arm_rear_half() {
    flange_thick = 5.5;
    pin_grip_thick = 4.0;
    z_offset = recess_clearance;

    vesa_center_x = -vesa75_spacing / 2;
    dome_clear_r  = 46.5;

    difference() {
        union() {
            translate([0,  vesa75_spacing/2, 0]) cylinder(d=18, h=flange_thick);
            translate([0, -vesa75_spacing/2, 0]) cylinder(d=18, h=flange_thick);

            hull() {
                translate([0,  vesa75_spacing/2, 0]) cylinder(d=16, h=flange_thick);
                translate([11,  18, 0]) cylinder(d=16, h=flange_thick);
                translate([11, -18, 0]) cylinder(d=16, h=flange_thick);
                translate([0, -vesa75_spacing/2, 0]) cylinder(d=16, h=flange_thick);
            }

            translate([8, -arm_height/2, 0])
            cube([11, arm_height, z_offset + arm_thickness]);

            hull() {
                translate([5, -arm_height/2 - 4, 0]) cube([4, arm_height + 8, flange_thick]);
                translate([8, -arm_height/2, 0]) cube([11, arm_height, z_offset + arm_thickness]);
            }

            for (sy = [-1, 1]) {
                hull() {
                    translate([2, sy * (vesa75_spacing/2 - 6), 0]) cylinder(d=9, h=flange_thick);
                    translate([8, sy * (arm_height/2 - 2), 0]) cube([11, 4, z_offset + arm_thickness]);
                }
            }

            beam_end = split_x + lap_len/2;
            translate([8, -arm_height/2, z_offset])
            cube([beam_end - 8, arm_height, arm_thickness]);

            rib_end = split_x - lap_len/2;
            translate([8, -arm_height/2, z_offset + arm_thickness])
            cube([rib_end - 8, 4.0, rib_depth]);
            translate([8,  arm_height/2 - 4.0, z_offset + arm_thickness])
            cube([rib_end - 8, 4.0, rib_depth]);
        }

        translate([vesa_center_x, 0, -1])
        cylinder(r=dome_clear_r, h=flange_thick + 3);

        for (vy = [-vesa75_spacing/2, vesa75_spacing/2]) {
            translate([0, vy, -1]) cylinder(d=hole_vesa_pin, h=10);
            translate([0, vy, pin_grip_thick]) cylinder(d=12.5, h=flange_thick);
        }

        translate([split_x - lap_len/2, -arm_height/2 - 1, z_offset + arm_thickness/2])
        cube([lap_len + 2, arm_height + 2, arm_thickness]);

        for (bx = [split_x - 10, split_x + 10]) {
            translate([bx, 0, z_offset - 2]) cylinder(d=hole_m6_clear, h=15);
        }
    }
}

// ==========================================
// PART 1B: FRONT ARM HALF
// ==========================================
module arm_front_half() {
    z_offset = recess_clearance;
    lap_start = split_x - lap_len/2;
    rib_start = split_x + lap_len/2;
    end_x = arm_reach + deck_width/2;

    difference() {
        union() {
            translate([lap_start + 0.3, -arm_height/2, z_offset + arm_thickness/2 + 0.15])
            cube([lap_len - 0.3, arm_height, arm_thickness/2 - 0.15]);

            translate([rib_start, -arm_height/2, z_offset])
            cube([end_x - rib_start, arm_height, arm_thickness]);

            translate([lap_start + 0.3, -arm_height/2, z_offset + arm_thickness])
            cube([end_x - lap_start - 0.3, 4.0, rib_depth]);
            translate([lap_start + 0.3,  arm_height/2 - 4.0, z_offset + arm_thickness])
            cube([end_x - lap_start - 0.3, 4.0, rib_depth]);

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

        for (bx = [split_x - 10, split_x + 10]) {
            translate([bx, 0, z_offset - 2]) cylinder(d=hole_m6_clear, h=20);
        }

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
// PART 2: REDESIGNED VERTICAL L-HEAD (Full Nut Clearance!)
// ==========================================
module vertical_head_footprint(h) {
    hull() {
        translate([-vert_wall_width/2, -12, 0])
        cube([vert_wall_width, 16, h]);
        translate([0, yaw_radius, 0])
        cylinder(d=20, h=h);
    }
}

module vertical_camera_head() {
    base_thick = 5.5;
    wall_thick = 5.5;

    difference() {
        union() {
            // Base plate (38mm wide at front -> 30mm clear span between outer gussets for 16mm nut!)
            vertical_head_footprint(base_thick);

            // Upright vertical backing wall
            translate([-vert_wall_width/2, -12, 0])
            cube([vert_wall_width, wall_thick, vert_wall_height]);

            // Slimmer outer side gussets (4mm thick at outer edges, leaving 30mm clear pocket inside)
            intersection() {
                vertical_head_footprint(vert_wall_height);
                for (sx = [-vert_wall_width/2, vert_wall_width/2 - 4.0]) {
                    hull() {
                        translate([sx, -12, base_thick - 1])
                        cube([4.0, wall_thick, vert_wall_height - base_thick + 1]);
                        translate([sx, -12, base_thick - 1])
                        cube([4.0, 26, 3]);
                    }
                }
            }
        }

        // Front M6 pivot hole (shifted slightly back relative to wall so 16mm nut clears wall cleanly)
        translate([0, 2, -1]) cylinder(d=hole_m6_clear, h=12);

        // Rear M6 yaw-lock hole (maintains exact yaw_radius = 24mm from front pivot!)
        translate([0, 2 + yaw_radius, -1]) cylinder(d=hole_m6_clear, h=12);

        // Vertical slot for 1/4"-20 camera screw
        hull() {
            translate([0, -14, 19]) rotate([-90, 0, 0]) cylinder(d=hole_tripod_clr, h=10);
            translate([0, -14, 19 + vert_slot_travel]) rotate([-90, 0, 0]) cylinder(d=hole_tripod_clr, h=10);
        }
    }
}

// ==========================================
// FASTENERS (Updated M6 Radial Clearance + Lead-in Chamfers!)
// ==========================================
module coarse_thread(d_major, pitch, length, internal=false) {
    // Sweet spot: 0.50mm diametral clearance (0.25mm per side) — snug fit with zero slop!
    tol = internal ? 0.50 : 0.0;
    r_maj = (d_major + tol) / 2;
    r_min = r_maj - pitch * 0.45;
    turns = length / pitch;
    steps = ceil(turns * 24);

    intersection() {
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
        // Tapered lead-in chamfer at tip of external screws so they start easily in the nut!
        if (!internal) {
            union() {
                cylinder(r=r_maj + 0.5, h=length - 1.4);
                translate([0, 0, length - 1.4])
                cylinder(r1=r_maj + 0.5, r2=r_min - 0.1, h=1.45);
            }
        } else {
            cylinder(r=r_maj + 1, h=length);
        }
    }
}

// Knurled thumb knob WITH 4mm Imbus (Allen) hex socket
module knurled_hex_knob(d=16, h=6.0, hex_af=4.15, hex_depth=3.8) {
    difference() {
        cylinder(d=d, h=h);
        for (a = [0 : 20 : 340]) {
            rotate([0, 0, a]) translate([d/2, 0, -1]) cylinder(d=1.6, h=h+2, $fn=12);
        }
        translate([0, 0, -0.1])
        cylinder(r = hex_af / sqrt(3), h = hex_depth + 0.1, $fn=6);
    }
}

// M6 Screw: Slightly slimmed major diameter (5.85mm) + chamfered tip for effortless threading
module m6_thumbscrew(shaft_len=16) {
    knurled_hex_knob(d=16, h=6.0);
    translate([0, 0, 6.0])
    coarse_thread(d_major=5.85, pitch=1.25, length=shaft_len, internal=false);
}

// Round Knurled M6 Nut with entry chamfers on both faces
module m6_nut() {
    difference() {
        cylinder(d=16, h=5.5);
        for (a = [0 : 20 : 340]) {
            rotate([0, 0, a]) translate([8, 0, -1]) cylinder(d=1.6, h=7.5, $fn=12);
        }
        translate([0, 0, -0.5]) coarse_thread(d_major=6.0, pitch=1.25, length=6.5, internal=true);
        // Entry chamfers top & bottom so screw catches immediately
        translate([0, 0, -0.1]) cylinder(d1=6.9, d2=5.6, h=0.9);
        translate([0, 0, 4.7]) cylinder(d1=5.6, d2=6.9, h=0.9);
    }
}

// Square Captive M6 Nut with entry chamfers on both faces
module m6_square_nut() {
    difference() {
        hull() {
            for (sx = [-6.0, 6.0], sy = [-6.0, 6.0]) {
                translate([sx, sy, 0]) cylinder(r=1.75, h=5.5, $fn=24);
            }
        }
        translate([0, 0, -0.5]) coarse_thread(d_major=6.0, pitch=1.25, length=6.5, internal=true);
        // Entry chamfers top & bottom
        translate([0, 0, -0.1]) cylinder(d1=6.9, d2=5.6, h=0.9);
        translate([0, 0, 4.7]) cylinder(d1=5.6, d2=6.9, h=0.9);
    }
}

// Flat-Printed 1/4"-20 Camera Screw: Thread right up to head + 4mm Imbus socket!
module camera_1_4_20_screw() {
    intersection() {
        union() {
            // Knob head with 4mm Imbus socket facing outward (-X)
            rotate([0, 90, 0]) knurled_hex_knob(d=18, h=6.0, hex_af=4.15, hex_depth=3.8);
            // 1/4"-20 thread starting right at the head (x = 6.0) for full clamping range!
            translate([6.0, 0, 0]) rotate([0, 90, 0])
            coarse_thread(d_major=6.25, pitch=1.27, length=11.5, internal=false);
        }
        // Flat bottom cut for supportless horizontal printing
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
    translate([-135, -65, 0]) arm_front_half();
} else {
    vertical_camera_head();

    // 4x M6 Screws with 4mm Imbus hex sockets & full-length threads
    for (i = [0 : 3]) {
        translate([38 + i*22, 12, 0]) m6_thumbscrew(16);
    }

    // 3x Square M6 nuts (2 for C-channel lap joint + 1 for front pivot against vertical head wall)
    for (i = [0 : 2]) {
        translate([38 + i*22, -12, 0]) m6_square_nut();
    }

    // 1x Round knurled M6 nut (matches the rounded tail of the vertical head base!)
    translate([38 + 3*22, -12, 0]) m6_nut();

    // Flat-printed 1/4"-20 camera screw (with Imbus socket & full thread) + washers
    translate([38, -36, 2.55]) camera_1_4_20_screw();
    translate([68, -36, 0]) flat_washer(id=6.8, od=16, h=1.6);
    translate([89, -36, 0]) flat_washer(id=6.5, od=15, h=1.5);

    // 2x VESA 75 Expansion Rivets + 2x Wedge Pins
    translate([38, -58, 0]) vesa_rivet_pin();
    translate([55, -58, 0]) vesa_rivet_pin();
    translate([72, -58, 0]) vesa_wedge_pin();
    translate([85, -58, 0]) vesa_wedge_pin();
}
