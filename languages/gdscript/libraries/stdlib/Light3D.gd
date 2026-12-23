## Provides a base class for different kinds of light nodes.
class Light3D extends VisualInstance3D:

  ## Returns the `Color` of an idealized blackbody at the given `light_temperature`. This value is calculated internally based on the `light_temperature`. This `Color` is multiplied by `light_color` before being sent to the `RenderingServer`.
  func get_correlated_color() -> Color: pass

  ## Returns the value of the specified `Light3D.Param` parameter.
  func get_param(param: int) -> float: pass

  ## Sets the value of the specified `Light3D.Param` parameter.
  func set_param(param: int, value: float) -> void: pass

  ## The distance from the camera at which the light begins to fade away (in 3D units).
  var distance_fade_begin: float

  ## If `true`, the light will smoothly fade away when far from the active `Camera3D` starting at `distance_fade_begin`. This acts as a form of level of detail (LOD). The light will fade out over `distance_fade_begin` + `distance_fade_length`, after which it will be culled and not sent to the shader at all. Use this to reduce the number of active lights in a scene and thus improve performance.
  var distance_fade_enabled: bool

  ## Distance over which the light and its shadow fades. The light's energy and shadow's opacity is progressively reduced over this distance and is completely invisible at the end.
  var distance_fade_length: float

  ## The distance from the camera at which the light's shadow cuts off (in 3D units). Set this to a value lower than `distance_fade_begin` + `distance_fade_length` to further improve performance, as shadow rendering is often more expensive than light rendering itself.
  var distance_fade_shadow: float

  ## If `true`, the light only appears in the editor and will not be visible at runtime. If `true`, the light will never be baked in `LightmapGI` regardless of its `light_bake_mode`.
  var editor_only: bool

  ## The light's angular size in degrees. Increasing this will make shadows softer at greater distances (also called percentage-closer soft shadows, or PCSS). Only available for `DirectionalLight3D`s. For reference, the Sun from the Earth is approximately `0.5`. Increasing this value above `0.0` for lights with shadows enabled will have a noticeable performance cost due to PCSS.
  var light_angular_distance: float

  ## The light's bake mode. This will affect the global illumination techniques that have an effect on the light's rendering.
  var light_bake_mode: int

  ## The light's color in nonlinear sRGB encoding. An overbright color can be used to achieve a result equivalent to increasing the light's `light_energy`.
  var light_color: Color

  ## The light will affect objects in the selected layers.
  var light_cull_mask: int

  ## The light's strength multiplier (this is not a physical unit). For `OmniLight3D` and `SpotLight3D`, changing this value will only change the light color's intensity, not the light's radius.
  var light_energy: float

  ## Secondary multiplier used with indirect light (light bounces). Used with `VoxelGI` and SDFGI (see `Environment.sdfgi_enabled`).
  var light_indirect_energy: float

  ## Used by positional lights (`OmniLight3D` and `SpotLight3D`) when [member ProjectSettings.rendering/lights_and_shadows/use_physical_light_units] is `true`. Sets the intensity of the light source measured in Lumens. Lumens are a measure of luminous flux, which is the total amount of visible light emitted by a light source per unit of time.
  var light_intensity_lumens: float

  ## Used by `DirectionalLight3D`s when [member ProjectSettings.rendering/lights_and_shadows/use_physical_light_units] is `true`. Sets the intensity of the light source measured in Lux. Lux is a measure of luminous flux per unit area, it is equal to one lumen per square meter. Lux is the measure of how much light hits a surface at a given time.
  var light_intensity_lux: float

  ## If `true`, the light's effect is reversed, darkening areas and casting bright shadows.
  var light_negative: bool

  ## `Texture2D` projected by light. Light projectors make the light appear as if it is shining through a colored but transparent object, almost like light shining through stained-glass.
  var light_projector: Texture2D

  ## The simulated size of the light in Godot units, affecting shading and shadows. For `OmniLight3D`s and `SpotLight3D`s, increasing this value simulates a spherical area light, expanding the size of specular highlights. If shadows are enabled, a penumbra is rendered, making shadows appear blurrier. For `AreaLight3D`s, only the shadows are affected. Penumbras are simulated with percentage-closer soft shadows, or PCSS, which has a noticeable performance cost for values above `0.0`.
  var light_size: float

  ## The intensity of the specular blob in objects affected by the light. At `0`, the light becomes a pure diffuse light. When not baking emission, this can be used to avoid unrealistic reflections when placing lights above an emissive surface.
  var light_specular: float

  ## Sets the color temperature of the light source, measured in Kelvin. This is used to calculate a correlated color temperature which tints the `light_color`.
  var light_temperature: float

  ## Secondary multiplier multiplied with `light_energy` then used with the `Environment`'s volumetric fog (if enabled). If set to `0.0`, computing volumetric fog will be skipped for this light, which can improve performance for large amounts of lights when volumetric fog is enabled.
  var light_volumetric_fog_energy: float

  ## Used to adjust shadow appearance. Too small a value results in self-shadowing ("shadow acne"), while too large a value causes shadows to separate from casters ("peter-panning"). Adjust as needed.
  var shadow_bias: float

  ## Blurs the edges of the shadow. Can be used to hide pixel artifacts in low-resolution shadow maps. A high value can impact performance, make shadows appear grainy and can cause other unwanted artifacts. Try to keep as near default as possible.
  var shadow_blur: float

  ## The light will only cast shadows using objects in the selected layers.
  var shadow_caster_mask: int

  ## Enables screen-space contact shadows for this light. Only used when [member ProjectSettings.rendering/lights_and_shadows/contact_shadow/enabled] is enabled.
  var shadow_contact_shadows_allow: bool

  ## Blurs the edges of the contact shadow. `0.0` produces sharp shadows; higher values increase the noise magnitude. Only used when `shadow_contact_shadows_allow` is enabled.
  var shadow_contact_shadows_blur: float

  ## If `true`, the light will cast real-time shadows. This has a significant performance cost. Only enable shadow rendering when it makes a noticeable difference in the scene's appearance, and consider using `distance_fade_enabled` to hide the light when far away from the `Camera3D`.
  var shadow_enabled: bool

  ## Offsets the lookup into the shadow map by the object's normal. This can be used to reduce self-shadowing artifacts without using `shadow_bias`. In practice, this value should be tweaked along with `shadow_bias` to reduce artifacts as much as possible.
  var shadow_normal_bias: float

  ## The opacity to use when rendering the light's shadow map. Values lower than `1.0` make the light appear through shadows. This can be used to fake global illumination at a low performance cost.
  var shadow_opacity: float

  ## If `true`, reverses the backface culling of the mesh. This can be useful when you have a flat mesh that has a light behind it. If you need to cast a shadow on both sides of the mesh, set the mesh to use double-sided shadows with `GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED`.
  var shadow_reverse_cull_face: bool
  ## Returns the value of the specified `Light3D.Param` parameter.
  var shadow_transmittance_bias: float

  ## Constant for accessing `light_energy`.
  const PARAM_ENERGY = 0

  ## Constant for accessing `light_indirect_energy`.
  const PARAM_INDIRECT_ENERGY = 1

  ## Constant for accessing `light_volumetric_fog_energy`.
  const PARAM_VOLUMETRIC_FOG_ENERGY = 2

  ## Constant for accessing `light_specular`.
  const PARAM_SPECULAR = 3

  ## Constant for accessing `OmniLight3D.omni_range` or `SpotLight3D.spot_range`.
  const PARAM_RANGE = 4

  ## Constant for accessing `light_size`.
  const PARAM_SIZE = 5

  ## Constant for accessing `OmniLight3D.omni_attenuation` or `SpotLight3D.spot_attenuation`.
  const PARAM_ATTENUATION = 6

  ## Constant for accessing `SpotLight3D.spot_angle`.
  const PARAM_SPOT_ANGLE = 7

  ## Constant for accessing `SpotLight3D.spot_angle_attenuation`.
  const PARAM_SPOT_ATTENUATION = 8

  ## Constant for accessing `DirectionalLight3D.directional_shadow_max_distance`.
  const PARAM_SHADOW_MAX_DISTANCE = 9

  ## Constant for accessing `DirectionalLight3D.directional_shadow_split_1`.
  const PARAM_SHADOW_SPLIT_1_OFFSET = 10

  ## Constant for accessing `DirectionalLight3D.directional_shadow_split_2`.
  const PARAM_SHADOW_SPLIT_2_OFFSET = 11

  ## Constant for accessing `DirectionalLight3D.directional_shadow_split_3`.
  const PARAM_SHADOW_SPLIT_3_OFFSET = 12

  ## Constant for accessing `DirectionalLight3D.directional_shadow_fade_start`.
  const PARAM_SHADOW_FADE_START = 13

  ## Constant for accessing `shadow_normal_bias`.
  const PARAM_SHADOW_NORMAL_BIAS = 14

  ## Constant for accessing `shadow_bias`.
  const PARAM_SHADOW_BIAS = 15

  ## Constant for accessing `DirectionalLight3D.directional_shadow_pancake_size`.
  const PARAM_SHADOW_PANCAKE_SIZE = 16

  ## Constant for accessing `shadow_opacity`.
  const PARAM_SHADOW_OPACITY = 17

  ## Constant for accessing `shadow_blur`.
  const PARAM_SHADOW_BLUR = 18

  ## Constant for accessing `shadow_transmittance_bias`.
  const PARAM_TRANSMITTANCE_BIAS = 19

  ## Constant for accessing `light_intensity_lumens` and `light_intensity_lux`. Only used when [member ProjectSettings.rendering/lights_and_shadows/use_physical_light_units] is `true`.
  const PARAM_INTENSITY = 20

  ## Constant for accessing `shadow_contact_shadows_blur`.
  const PARAM_CONTACT_SHADOW_BLUR = 21

  ## Represents the size of the `Param` enum.
  const PARAM_MAX = 22

  ## Light is ignored when baking. This is the fastest mode, but the light will not be taken into account when baking global illumination. This mode should generally be used for dynamic lights that change quickly, as the effect of global illumination is less noticeable on those lights.
  const BAKE_DISABLED = 0

  ## Light is taken into account in static baking (`VoxelGI`, `LightmapGI`, SDFGI (`Environment.sdfgi_enabled`)). The light can be moved around or modified, but its global illumination will not update in real-time.
  const BAKE_STATIC = 1

  ## Light is taken into account in dynamic baking (`VoxelGI` and SDFGI (`Environment.sdfgi_enabled`)). The light can be moved around or modified with global illumination updating in real-time. The light's global illumination appearance will be slightly different compared to `BAKE_STATIC`. This has a greater performance cost compared to `BAKE_STATIC`. When using SDFGI, the update speed of dynamic lights is affected by [member ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights].
  const BAKE_DYNAMIC = 2
