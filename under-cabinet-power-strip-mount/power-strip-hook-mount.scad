// ==========================================
// Uchwyt listwy zasilającej pod szafkę
// (Kieszeń uwzględniająca pełny skok montażowy)
// ==========================================

// --- 1. Wymiary listwy (sprawdzone w v2.1) ---
w_bottom = 48.5;      // szerokość listwy na dole [mm]
w_top    = 49.5;      // szerokość listwy na górze [mm]
h_inner  = 40.2;      // wysokość wewnętrzna listwy [mm]
r_bottom = 2.5;       // promień dolnych narożników [mm]
r_top    = 1.2;       // promień górnych narożników [mm]

// --- 2. Wymiary obejmy ---
wall     = 2.8;       // grubość ścianki obejmy [mm]
lip      = 4.5;       // długość wargi na górze listwy [mm]
depth    = 20.0;      // szerokość uchwytu (do szybkiego testu daj 10.0) [mm]
outer_r  = 1.2;       // zaokrąglenie zewnętrzne obejmy [mm]

// --- 3. Wymiary haka w rynience ---
lip_front_h   = 5.0;  // rzeczywista wysokość przedniego rantu blachy [mm]
inner_drop    = 3.5;  // głębokość zachodzenia wewnętrznego zęba za rant [mm]
mount_clear   = 1.2;  // luz pionowy potrzebny do przełożenia zęba nad rantem [mm]

// Całkowita wysokość wewnętrznej kieszeni (góra obejmy -> spód mostka haka)
rail_front_h  = lip_front_h + inner_drop + mount_clear; // = 9.2 mm

sheet_slot    = 2.0;  // szerokość szczeliny na blachę przedniego rantu [mm]
neck_thick    = 3.6;  // grubość zewnętrznej pionowej szyjki [mm]
foot_len      = 8.5;  // całkowita długość części wchodzącej do rynienki [mm]
foot_thick    = 3.6;  // grubość górnej belki haka [mm]
hook_x_pos    = 20.0; // odległość od tylnej (lewej) ścianki obejmy do szyjki haka [mm]

$fn = 48;

// Profil 2D przekroju wewnętrznego listwy
module inner_profile() {
    hull() {
        translate([-w_bottom/2 + r_bottom, r_bottom]) circle(r = r_bottom);
        translate([ w_bottom/2 - r_bottom, r_bottom]) circle(r = r_bottom);
        translate([-w_top/2 + r_top, h_inner - r_top]) circle(r = r_top);
        translate([ w_top/2 - r_top, h_inner - r_top]) circle(r = r_top);
    }
}

// Obejma listwy (lewa krawędź na X = 0, górna powierzchnia na Y = 0)
module oriented_clamp_2d() {
    translate([0, -w_bottom/2 - wall])
    rotate([0, 0, -90])
    difference() {
        offset(r = outer_r)
        offset(delta = wall - outer_r)
        inner_profile();

        inner_profile();

        gap_width = w_top - 2 * lip;
        translate([-gap_width/2, h_inner - r_top])
        square([gap_width, wall + r_top + 2]);
    }
}

// Hak tworzący kieszeń obejmującą 5 mm przedni rant z uwzględnieniem prześwitu montażowego
module locked_basin_hook_2d() {
    x_neck_left  = hook_x_pos;
    x_neck_right = hook_x_pos + neck_thick;
    x_slot_left  = x_neck_left - sheet_slot;
    x_foot_tip   = x_neck_left - foot_len;

    y_bridge_bot = rail_front_h;
    y_bridge_top = rail_front_h + foot_thick;
    y_tooth_bot  = y_bridge_bot - inner_drop;

    union() {
        // 1. Zewnętrzna pionowa szyjka (z żebrem u podstawy przy obejmie)
        polygon(points = [
            [x_neck_left - 0.5,  -1.5],
            [x_neck_right + 1.8, -1.5],
            [x_neck_right,        2.5],
            [x_neck_right,        y_bridge_top - 1.0],
            [x_neck_left,         y_bridge_top - 1.0],
            [x_neck_left,         2.5]
        ]);

        // 2. Górny masywny mostek nad rantem
        hull() {
            translate([x_neck_right - 1.0, y_bridge_top - 1.0]) circle(r = 1.0);
            translate([x_neck_right - 1.0, y_bridge_bot + 0.5]) circle(r = 0.5);
            translate([x_foot_tip + 1.0,   y_bridge_top - 1.0]) circle(r = 1.0);
            translate([x_foot_tip + 1.0,   y_bridge_bot + 0.5]) circle(r = 0.5);
        }

        // 3. Wewnętrzny ząb schodzący do wnętrza rynienki za rant
        hull() {
            translate([x_slot_left - 0.5, y_bridge_bot + 0.6]) circle(r = 0.5);
            translate([x_foot_tip + 1.0,  y_bridge_bot + 0.6]) circle(r = 1.0);
            translate([x_slot_left - 0.8, y_tooth_bot + 0.8])  circle(r = 0.8);
            translate([x_foot_tip + 1.0,  y_tooth_bot + 0.8])  circle(r = 0.8);
        }
    }
}

linear_extrude(height = depth) {
    oriented_clamp_2d();
    locked_basin_hook_2d();
}
