## Node that projects a texture onto a `MeshInstance3D`.
class Decal extends VisualInstance3D:

  ## Returns the `Texture2D` associated with the specified `DecalTexture`. This is a convenience method, in most cases you should access the texture directly.
  func get_texture(type: int) -> Texture2D: pass

  ## Sets the `Texture2D` associated with the specified `DecalTexture`. This is a convenience method, in most cases you should access the texture directly.
  func set_texture(type: int, texture: Texture2D) -> void: pass

  ## Blends the albedo `Color` of the decal with albedo `Color` of the underlying mesh. This can be set to `0.0` to create a decal that only affects normal or ORM. In this case, an albedo texture is still required as its alpha channel will determine where the normal and ORM will be overridden. See also `modulate`.
  var albedo_mix: float

  ## Specifies which `VisualInstance3D.layers` this decal will project on. By default, Decals affect all layers. This is used so you can specify which types of objects receive the Decal and which do not. This is especially useful so you can ensure that dynamic objects don't accidentally receive a Decal intended for the terrain under them.
  var cull_mask: int

  ## The distance from the camera at which the Decal begins to fade away (in 3D units).
  var distance_fade_begin: float

  ## If `true`, decals will smoothly fade away when far from the active `Camera3D` starting at `distance_fade_begin`. The Decal will fade out over `distance_fade_begin` + `distance_fade_length`, after which it will be culled and not sent to the shader at all. Use this to reduce the number of active Decals in a scene and thus improve performance.
  var distance_fade_enabled: bool

  ## The distance over which the Decal fades (in 3D units). The Decal becomes slowly more transparent over this distance and is completely invisible at the end. Higher values result in a smoother fade-out transition, which is more suited when the camera moves fast.
  var distance_fade_length: float

  ## Energy multiplier for the emission texture. This will make the decal emit light at a higher or lower intensity, independently of the albedo color. See also `modulate`.
  var emission_energy: float

  ## Sets the curve over which the decal will fade as the surface gets further from the center of the `AABB`. Only positive values are valid (negative values will be clamped to `0.0`). See also `upper_fade`.
  var lower_fade: float

  ## Changes the `Color` of the Decal by multiplying the albedo and emission colors with this value. The alpha component is only taken into account when multiplying the albedo color, not the emission color. See also `emission_energy` and `albedo_mix` to change the emission and albedo intensity independently of each other.
  var modulate: Color

  ## Fades the Decal if the angle between the Decal's `AABB` and the target surface becomes too large. A value of `0` projects the Decal regardless of angle, a value of `1` limits the Decal to surfaces that are nearly perpendicular.
  var normal_fade: float

  ## Sets the size of the `AABB` used by the decal. All dimensions must be set to a value greater than zero (they will be clamped to `0.001` if this is not the case). The AABB goes from `-size/2` to `size/2`.
  var size: Vector3

  ## `Texture2D` with the base `Color` of the Decal. Either this or the `texture_emission` must be set for the Decal to be visible. Use the alpha channel like a mask to smoothly blend the edges of the decal with the underlying object.
  var texture_albedo: Texture2D

  ## `Texture2D` with the emission `Color` of the Decal. Either this or the `texture_albedo` must be set for the Decal to be visible. Use the alpha channel like a mask to smoothly blend the edges of the decal with the underlying object.
  var texture_emission: Texture2D

  ## `Texture2D` with the per-pixel normal map for the decal. Use this to add extra detail to decals.
  var texture_normal: Texture2D

  ## `Texture2D` storing ambient occlusion, roughness, and metallic for the decal. Use this to add extra detail to decals.
  var texture_orm: Texture2D

  ## Sets the curve over which the decal will fade as the surface gets further from the center of the `AABB`. Only positive values are valid (negative values will be clamped to `0.0`). See also `lower_fade`.
  var upper_fade: float

  ## `Texture2D` corresponding to `texture_albedo`.
  const TEXTURE_ALBEDO = 0

  ## `Texture2D` corresponding to `texture_normal`.
  const TEXTURE_NORMAL = 1

  ## `Texture2D` corresponding to `texture_orm`.
  const TEXTURE_ORM = 2

  ## `Texture2D` corresponding to `texture_emission`.
  const TEXTURE_EMISSION = 3

  ## Max size of `DecalTexture` enum.
  const TEXTURE_MAX = 4
