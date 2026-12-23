## Intermediate mesh instance used during scene import. Inspect its skin, skeleton and visibility settings before generating the runtime scene.
class ImporterMeshInstance3D extends Node3D:
  ## Cast shadow for `ImporterMeshInstance3D`. Defaults to `1`. Use a value from `GeometryInstance3D.ShadowCastingSetting`. Change it with `set_cast_shadows_setting()`.
  var cast_shadow: int
  ## Layer mask for `ImporterMeshInstance3D`. Defaults to `1`. Change it with `set_layer_mask()`.
  var layer_mask: int
  ## Mesh for `ImporterMeshInstance3D`. Change it with `set_mesh()`.
  var mesh: ImporterMesh
  ## Skeleton path for `ImporterMeshInstance3D`. Defaults to `NodePath("")`. Change it with `set_skeleton_path()`.
  var skeleton_path: NodePath
  ## Skin for `ImporterMeshInstance3D`. Change it with `set_skin()`.
  var skin: Skin
  ## Visibility range begin for `ImporterMeshInstance3D`. Defaults to `0.0`. Change it with `set_visibility_range_begin()`.
  var visibility_range_begin: float
  ## Visibility range begin margin for `ImporterMeshInstance3D`. Defaults to `0.0`. Change it with `set_visibility_range_begin_margin()`.
  var visibility_range_begin_margin: float
  ## Visibility range end for `ImporterMeshInstance3D`. Defaults to `0.0`. Change it with `set_visibility_range_end()`.
  var visibility_range_end: float
  ## Visibility range end margin for `ImporterMeshInstance3D`. Defaults to `0.0`. Change it with `set_visibility_range_end_margin()`.
  var visibility_range_end_margin: float
  ## Visibility range fade mode for `ImporterMeshInstance3D`. Defaults to `0`. Use a value from `GeometryInstance3D.VisibilityRangeFadeMode`. Change it with `set_visibility_range_fade_mode()`.
  var visibility_range_fade_mode: int
