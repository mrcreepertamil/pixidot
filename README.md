# Pixidot

**A 2D pixel-art editor and 3D voxel-modeling studio.**

Pixidot is an ambitious creative application built with **Godot 4**, with a mobile-first direction and Android support as a key goal.

## Planned workspaces

### 2D Pixel Art
- Pixel drawing tools, selection, fill, eraser and color picker
- Layer stack, visibility, reordering and groups
- Frame-by-frame animation timeline
- Onion skinning, animation tags and sprite-sheet export
- PNG export

### 3D Voxel Studio
- Build models from editable voxels
- Paint voxel colors
- Organize model parts
- Orbit, pan and zoom the 3D camera
- Export models

## Current status

The repository contains the first **UI prototype**:
- Godot project configuration and main scene
- 2D / 3D workspace switching
- Starter tools panel
- Basic layer list with visibility toggles and an add-layer action
- Timeline frame placeholders

The drawing canvas, voxel editing engine, real layer data, animation system, project file format and exporters are not implemented yet.

## Run the prototype

1. Install Godot 4.
2. Clone or download this repository.
3. Import the folder containing project.godot in Godot.
4. Run the project.

The project uses the Compatibility renderer as a starting point for broad device support. Android 8.1 compatibility must still be tested on real devices.

## Development principles

- Build a usable foundation before adding advanced features.
- Keep 2D and 3D editing systems modular.
- Design touch-friendly controls without sacrificing desktop usability.
- Save projects in a documented, versioned format.
- Do not claim export or editing features until they are implemented and tested.

## Roadmap

1. **Foundation:** responsive editor shell, workspace navigation and project structure.
2. **2D canvas:** pixel grid, zoom/pan, pencil, eraser, fill and color palette.
3. **Layers and animation:** real layer data, groups, cels, frames and onion skinning.
4. **3D voxel editor:** voxel grid, add/remove/paint tools and camera controls.
5. **Projects and export:** save/load, PNG/sprite sheets and 3D export.
6. **Mobile polish:** touch gestures, compact panels, performance and Android testing.

## License

No license has been selected yet. All rights are reserved by default until a license is added.
