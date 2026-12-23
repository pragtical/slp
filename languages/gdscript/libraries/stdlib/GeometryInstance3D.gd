## Base node for geometry-based visual instances.
class GeometryInstance3D extends VisualInstance3D:

  ## Get the value of a shader parameter as set on this instance.
  func get_instance_shader_parameter(name: StringName) -> Variant: pass

  ## Set the value of a shader uniform for this instance only ([url=$DOCS_URL/tutorials/shaders/shader_reference/shading_language.html#per-instance-uniforms]per-instance uniform[/url]). See also `ShaderMaterial.set_shader_parameter` to assign a uniform on all instances using the same `ShaderMaterial`.
  func set_instance_shader_parameter(name: StringName, value: Variant) -> void: pass

  ## The mode used to cast shadows from this instance.
  var cast_shadow: int

  ## Overrides the bounding box of this node with a custom one. This can be used to avoid the expensive `AABB` recalculation that happens when a skeleton is used with a `MeshInstance3D` or to have precise control over the `MeshInstance3D`'s bounding box. To use the default AABB, set value to an `AABB` with all fields set to `0.0`. To avoid frustum culling, set `custom_aabb` to a very large AABB that covers your entire game world such as `AABB(-10000, -10000, -10000, 20000, 20000, 20000)`. To disable all forms of culling (including occlusion and layer culling), call `RenderingServer.instance_set_ignore_culling` on the `GeometryInstance3D`'s `RID`.
  var custom_aabb: AABB

  ## The extra distance added to the GeometryInstance3D's bounding box (`AABB`) to increase its cull box.
  var extra_cull_margin: float

  ## The texel density to use for lightmapping in `LightmapGI`.
  var gi_lightmap_scale: int

  ## The texel density to use for lightmapping in `LightmapGI`. Greater scale values provide higher resolution in the lightmap, which can result in sharper shadows for lights that have both direct and indirect light baked. However, greater scale values will also increase the space taken by the mesh in the lightmap texture, which increases the memory, storage, and bake time requirements. When using a single mesh at different scales, consider adjusting this value to keep the lightmap texel density consistent across meshes.
  var gi_lightmap_texel_scale: float

  ## The global illumination mode to use for the whole geometry. To avoid inconsistent results, use a mode that matches the purpose of the mesh during gameplay (static/dynamic).
  var gi_mode: int

  ## If `true`, disables occlusion culling for this instance. Useful for gizmos that must be rendered even when occlusion culling is in use.
  var ignore_occlusion_culling: bool

  ## Changes how quickly the mesh transitions to a lower level of detail. A value of 0 will force the mesh to its lowest level of detail, a value of 1 will use the default settings, and larger values will keep the mesh in a higher level of detail at farther distances.
  var lod_bias: float

  ## The material overlay for the whole geometry.
  var material_overlay: Material

  ## The material override for the whole geometry.
  var material_override: Material

  ## The transparency applied to the whole geometry (as a multiplier of the materials' existing transparency). `0.0` is fully opaque, while `1.0` is fully transparent. Values greater than `0.0` (exclusive) will force the geometry's materials to go through the transparent pipeline, which is slower to render and can exhibit rendering issues due to incorrect transparency sorting. However, unlike using a transparent material, setting `transparency` to a value greater than `0.0` (exclusive) will not disable shadow rendering.
  var transparency: float

  ## Starting distance from which the GeometryInstance3D will be visible, taking `visibility_range_begin_margin` into account as well. The default value of 0 is used to disable the range check.
  var visibility_range_begin: float

  ## Margin for the `visibility_range_begin` threshold. The GeometryInstance3D will only change its visibility state when it goes over or under the `visibility_range_begin` threshold by this amount.
  var visibility_range_begin_margin: float

  ## Distance from which the GeometryInstance3D will be hidden, taking `visibility_range_end_margin` into account as well. The default value of 0 is used to disable the range check.
  var visibility_range_end: float

  ## Margin for the `visibility_range_end` threshold. The GeometryInstance3D will only change its visibility state when it goes over or under the `visibility_range_end` threshold by this amount.
  var visibility_range_end_margin: float

  ## Controls which instances will be faded when approaching the limits of the visibility range.
  var visibility_range_fade_mode: int

  ## Will not cast any shadows. Use this to improve performance for small geometry that is unlikely to cast noticeable shadows (such as debris).
  const SHADOW_CASTING_SETTING_OFF = 0

  ## Will cast shadows from all visible faces in the GeometryInstance3D.
  const SHADOW_CASTING_SETTING_ON = 1

  ## Will cast shadows from all visible faces in the GeometryInstance3D.
  const SHADOW_CASTING_SETTING_DOUBLE_SIDED = 2

  ## Will only show the shadows casted from this object.
  const SHADOW_CASTING_SETTING_SHADOWS_ONLY = 3

  ## Disabled global illumination mode. Use for dynamic objects that do not contribute to global illumination (such as characters). When using `VoxelGI` and SDFGI, the geometry will receive indirect lighting and reflections but the geometry will not be considered in GI baking.
  const GI_MODE_DISABLED = 0

  ## Baked global illumination mode. Use for static objects that contribute to global illumination (such as level geometry). This GI mode is effective when using `VoxelGI`, SDFGI and `LightmapGI`.
  const GI_MODE_STATIC = 1

  ## Dynamic global illumination mode. Use for dynamic objects that contribute to global illumination. This GI mode is only effective when using `VoxelGI`, but it has a higher performance impact than `GI_MODE_STATIC`. When using other GI methods, this will act the same as `GI_MODE_DISABLED`. When using `LightmapGI`, the object will receive indirect lighting using lightmap probes instead of using the baked lightmap texture.
  const GI_MODE_DYNAMIC = 2

  ## The standard texel density for lightmapping with `LightmapGI`.
  const LIGHTMAP_SCALE_1X = 0

  ## Multiplies texel density by 2× for lightmapping with `LightmapGI`. To ensure consistency in texel density, use this when scaling a mesh by a factor between 1.5 and 3.0.
  const LIGHTMAP_SCALE_2X = 1

  ## Multiplies texel density by 4× for lightmapping with `LightmapGI`. To ensure consistency in texel density, use this when scaling a mesh by a factor between 3.0 and 6.0.
  const LIGHTMAP_SCALE_4X = 2

  ## Multiplies texel density by 8× for lightmapping with `LightmapGI`. To ensure consistency in texel density, use this when scaling a mesh by a factor greater than 6.0.
  const LIGHTMAP_SCALE_8X = 3

  ## Represents the size of the `LightmapScale` enum.
  const LIGHTMAP_SCALE_MAX = 4

  ## Will not fade itself nor its visibility dependencies, hysteresis will be used instead. This is the fastest approach to manual LOD, but it can result in noticeable LOD transitions depending on how the LOD meshes are authored. See `visibility_range_begin` and `Node3D.visibility_parent` for more information.
  const VISIBILITY_RANGE_FADE_DISABLED = 0

  ## Will fade-out itself when reaching the limits of its own visibility range. This is slower than `VISIBILITY_RANGE_FADE_DISABLED`, but it can provide smoother transitions. The fading range is determined by `visibility_range_begin_margin` and `visibility_range_end_margin`.
  const VISIBILITY_RANGE_FADE_SELF = 1

  ## Will fade-in its visibility dependencies (see `Node3D.visibility_parent`) when reaching the limits of its own visibility range. This is slower than `VISIBILITY_RANGE_FADE_DISABLED`, but it can provide smoother transitions. The fading range is determined by `visibility_range_begin_margin` and `visibility_range_end_margin`.
  const VISIBILITY_RANGE_FADE_DEPENDENCIES = 2
