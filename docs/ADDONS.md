# Pixidot add-ons

Pixidot is a standalone art application, not a Godot game project. Its drawing canvas, layers, animation timeline, voxel editor, project format and export pipeline remain native Pixidot features.

## Vendored optional integration

### Voxel Tool — MagicaVoxel `.vox` interoperability

- **Source:** https://github.com/Maicarons/voxel-tool-godot
- **Upstream version:** 0.1.0 (upstream `main` snapshot added on 2026-12-07)
- **License:** MIT; see [the vendored license](../addons/voxel_tool/LICENSE)
- **Purpose:** Read/write MagicaVoxel `.vox` files, build meshes, import `.vox` assets in the Godot editor, and preview models.
- **Status:** Source added, plugin deliberately **not enabled by default**. Pixidot has not yet been tested against this add-on in Godot.

The add-on targets Godot 4.3. It is an early-stage project with limited repository history, so treat it as experimental. Test it in a separate project before enabling it in Pixidot. It is an interoperability layer only; it does not implement Pixidot's own interactive voxel-modeling tools.

To enable it after testing, open **Project → Project Settings → Plugins** in Godot and enable **Voxel Tool**. To remove it, disable the plugin first and then delete `addons/voxel_tool/`.

## Not included

[Aseprite Wizard](https://github.com/viniciusgerevini/godot-aseprite-wizard) is not bundled. It is a Godot-editor importer for external Aseprite files, not a runtime pixel-art editor component, so it does not directly implement Pixidot's native canvas, layers or animation workflow.

## Integration requirements

Before adding more third-party add-ons:

1. Confirm the exact Godot version and supported platforms.
2. Review source, license, dependencies and maintenance status.
3. Test in a separate project.
4. Check desktop and Android export implications.
5. Keep upstream license and attribution with copied source.
6. Pin a release or commit and document how to update or remove it.

## Native development priorities

Implement Pixidot's native 2D canvas and editable layer/cel data first. Then implement its native voxel document and editing tools. Add import/export adapters only when there is a concrete format to support.
