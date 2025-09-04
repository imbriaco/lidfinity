# Lidfinity

A gridfinity base grid accessory for the Framework Desktop that fits like a hat over the case top.

## Specifications

- **Framework Desktop Dimensions**: 97mm x 205mm (inner cavity)
- **Overall Dimensions**: 103mm x 211mm (with 3mm overhang)
- **Lip Height**: 8mm deep
- **Grid Pattern**: 2x5 gridfinity base units

## Features

- Parametric OpenSCAD design for easy customization
- Standard gridfinity compatibility (42mm grid, 6mm magnet holes, 3mm screw holes)
- Secure fit with 3mm overhang on all sides
- 8mm deep lip for proper retention

## Usage

1. Open `lidfinity.scad` in OpenSCAD
2. Adjust parameters if needed (all dimensions are at the top of the file)
3. Render and export as STL for 3D printing
4. Print with standard gridfinity settings (0.2mm layer height recommended)

## Printing Notes

- Recommended material: PETG or PLA
- Layer height: 0.2mm
- Infill: 15-20%
- Supports: None needed
- Print orientation: Top surface down for best gridfinity pattern quality

## Parameters

Key parameters you can adjust:
- `framework_inner_width/depth`: Framework Desktop case dimensions
- `overhang`: How much the lidfinity overhangs the case
- `lip_height`: Depth of the retaining lip
- `base_thickness`: Thickness of the main plate
- `wall_thickness`: Thickness of the lip walls