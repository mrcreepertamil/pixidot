# Pixidot add-on policy

Pixidot is a standalone art application, not a Godot game project. Its drawing canvas, layers, animation timeline, voxel editor, project format and export pipeline must be owned by Pixidot.

## Current decision

No third-party add-on is enabled in the project yet. The initial editor shell does not require one, and adding unrelated editor tools would not implement Pixidot's actual features.

## Candidates for later integration

| Add-on | Potential use | Decision |
| --- | --- | --- |
| [Aseprite Wizard](https://github.com/viniciusgerevini/godot-aseprite-wizard) | Import Aseprite artwork and tagged animations for compatibility testing | Re-evaluate when Pixidot's import pipeline is designed. MIT licensed; requires the full add-on folder. |
| [Voxel Tool](https://github.com/Maicarons/voxel-tool-godot) | Read and write MagicaVoxel files; import and preview existing voxel models | Re-evaluate when Pixidot's voxel document format and interoperability requirements are defined. MIT licensed; early project with limited repository history. |

These are optional interoperability tools, not the core editors. Aseprite Wizard imports external Aseprite work; it does not provide Pixidot's own pixel-art canvas or layer system. Voxel Tool handles MagicaVoxel data; it does not provide Pixidot's own voxel-modeling interface.

## Integration requirements

Before vendoring any third-party add-on:

1. Confirm the exact Godot version and supported platforms.
2. Review the complete source, license, dependencies and maintenance status.
3. Test it in a separate test project.
4. Check desktop and Android export implications.
5. Keep its upstream license and attribution with the copied source.
6. Pin a specific release or commit and document how to update or remove it.

## Current priority

Implement Pixidot's native 2D canvas and editable layer/cel data first. Then implement its native voxel document and editing tools. Add import/export adapters only when there is a concrete file format to support.