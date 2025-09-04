// Lidfinity - Gridfinity base grid for Framework Desktop
// A gridfinity base that fits over the Framework Desktop case like a hat

// Parameters
framework_inner_width = 97;     // Framework Desktop case top width
framework_inner_depth = 205;    // Framework Desktop case top depth
overhang = 3;                   // Overhang on all sides
lip_height = 8;                 // Height of the lip that goes down over case edges
base_thickness = 2;             // Thickness of the main base plate
wall_thickness = 2;             // Thickness of the lip walls

// Gridfinity specifications
gridfinity_unit = 42;           // Standard gridfinity unit size
gridfinity_height_unit = 7;     // Standard gridfinity height unit
magnet_hole_diameter = 6.5;     // Magnet hole diameter (with tolerance)
magnet_hole_depth = 2.3;        // Magnet hole depth (with tolerance)
screw_hole_diameter = 3.2;      // Screw hole diameter (with tolerance)

// Calculated dimensions
outer_width = framework_inner_width + (2 * overhang);
outer_depth = framework_inner_depth + (2 * overhang);

// Grid calculations - 2x5 gridfinity units (on inner dimensions)
grid_units_x = 2;
grid_units_y = 5;
grid_spacing_x = framework_inner_width / grid_units_x;
grid_spacing_y = framework_inner_depth / grid_units_y;

echo("Outer dimensions:", outer_width, "x", outer_depth);
echo("Inner dimensions:", framework_inner_width, "x", framework_inner_depth);
echo("Grid spacing:", grid_spacing_x, "x", grid_spacing_y);

module lidfinity() {
    union() {
        // Lip walls (bottom of model, Z=0 to Z=lip_height)
        difference() {
            linear_extrude(height = lip_height) {
                square([outer_width, outer_depth], center = true);
            }
            // Hollow out inner area for Framework Desktop
            translate([0, 0, -1]) {
                linear_extrude(height = lip_height + 2) {
                    square([framework_inner_width, framework_inner_depth], center = true);
                }
            }
        }
        
        // Flat bezel around the grid area - full height to match grid ribs
        translate([0, 0, lip_height]) {
            linear_extrude(height = base_thickness + 1.8) {
                difference() {
                    // Outer bezel shape (103x211)
                    square([103, 211], center = true);
                    // Remove inner grid area (97x205) - creates 3mm bezel all around
                    square([97, 205], center = true);
                }
            }
        }
        
        // Add gridfinity grid ribs on top surface
        translate([0, 0, lip_height]) {
            gridfinity_pattern();
        }
    }
}

module gridfinity_holes() {
    for (x = [0:grid_units_x-1]) {
        for (y = [0:grid_units_y-1]) {
            // Calculate position for each grid unit
            pos_x = -framework_inner_width/2 + grid_spacing_x/2 + (x * grid_spacing_x);
            pos_y = -framework_inner_depth/2 + grid_spacing_y/2 + (y * grid_spacing_y);
            
            translate([pos_x, pos_y, -1]) {
                // Center screw hole
                cylinder(d = screw_hole_diameter, h = base_thickness + 2);
                
                // Four magnet holes around center
                for (angle = [45, 135, 225, 315]) {
                    rotate([0, 0, angle]) {
                        translate([13, 0, 0]) {
                            cylinder(d = magnet_hole_diameter, h = magnet_hole_depth + 1);
                        }
                    }
                }
            }
        }
    }
}

module gridfinity_pattern() {
    // Create raised grid walls/ribs that include holes
    rib_height = 1.8;
    rib_width = 1.0;
    
    difference() {
        union() {
            // Vertical ribs (running along Y axis) - on top surface
            for (x = [0:grid_units_x]) {
                pos_x = -framework_inner_width/2 + (x * grid_spacing_x);
                translate([pos_x - rib_width/2, -framework_inner_depth/2, base_thickness]) {
                    cube([rib_width, framework_inner_depth, rib_height]);
                }
            }
            
            // Horizontal ribs (running along X axis) - on top surface  
            for (y = [0:grid_units_y]) {
                pos_y = -framework_inner_depth/2 + (y * grid_spacing_y);
                translate([-framework_inner_width/2, pos_y - rib_width/2, base_thickness]) {
                    cube([framework_inner_width, rib_width, rib_height]);
                }
            }
        }
        
        // Add gridfinity holes to the ribs
        gridfinity_holes();
    }
}

// Generate the model
lidfinity();