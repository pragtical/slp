## Abstract base class for viewports. Encapsulates drawing and interaction with a game world.
class Viewport extends Node:

  ## Returns the first valid `World2D` for this viewport, searching the `world_2d` property of itself and any Viewport ancestor.
  func find_world_2d() -> World2D: pass

  ## Returns the first valid `World3D` for this viewport, searching the `world_3d` property of itself and any Viewport ancestor.
  func find_world_3d() -> World3D: pass

  ## Returns the currently active 2D audio listener. Returns `null` if there are no active 2D audio listeners, in which case the active 2D camera will be treated as listener.
  func get_audio_listener_2d() -> AudioListener2D: pass

  ## Returns the currently active 3D audio listener. Returns `null` if there are no active 3D audio listeners, in which case the active 3D camera will be treated as listener.
  func get_audio_listener_3d() -> AudioListener3D: pass

  ## Returns the currently active 2D camera. Returns `null` if there are no active cameras.
  func get_camera_2d() -> Camera2D: pass

  ## Returns the currently active 3D camera. Returns `null` if there are no active cameras.
  func get_camera_3d() -> Camera3D: pass

  ## Returns an individual bit on the rendering layer mask.
  func get_canvas_cull_mask_bit(layer: int) -> bool: pass

  ## Returns a list of the visible embedded `Window`s inside the viewport.
  func get_embedded_subwindows() -> Window[]: pass

  ## Returns the transform from the viewport's coordinate system to the embedder's coordinate system.
  func get_final_transform() -> Transform2D: pass

  ## Returns the mouse's position in this `Viewport` using the coordinate system of this `Viewport`.
  func get_mouse_position() -> Vector2: pass

  ## Returns viewport oversampling factor.
  func get_oversampling() -> float: pass

  ## Returns the positional shadow atlas quadrant subdivision of the specified quadrant.
  func get_positional_shadow_atlas_quadrant_subdiv(quadrant: int) -> int: pass

  ## Returns rendering statistics of the given type.
  func get_render_info(type: int, info: int) -> int: pass

  ## Returns the transform from the Viewport's coordinates to the screen coordinates of the containing window manager window.
  func get_screen_transform() -> Transform2D: pass

  ## Returns the automatically computed 2D stretch transform, taking the `Viewport`'s stretch settings into account. The final value is multiplied by `Window.content_scale_factor`, but only for the root viewport. If this method is called on a `SubViewport` (e.g., in a scene tree with `SubViewportContainer` and `SubViewport`), the scale factor of the root window will not be applied. Using `Transform2D.get_scale` on the returned value, this can be used to compensate for scaling when zooming a `Camera2D` node, or to scale down a `TextureRect` to be pixel-perfect regardless of the automatically computed scale factor.
  func get_stretch_transform() -> Transform2D: pass

  ## Returns the viewport's texture.
  func get_texture() -> ViewportTexture: pass

  ## Returns the viewport's RID from the `RenderingServer`.
  func get_viewport_rid() -> RID: pass

  ## Returns the visible rectangle in global screen coordinates.
  func get_visible_rect() -> Rect2: pass

  ## Cancels the drag operation that was previously started through `Control._get_drag_data` or forced with `Control.force_drag`.
  func gui_cancel_drag() -> void: pass

  ## Returns the drag data from the GUI, that was previously returned by `Control._get_drag_data`.
  func gui_get_drag_data() -> Variant: pass

  ## Returns the human-readable description of the drag data, used for assistive apps.
  func gui_get_drag_description() -> String: pass

  ## Returns the currently focused `Control` within this viewport. If no `Control` is focused, returns `null`.
  func gui_get_focus_owner() -> Control: pass

  ## Returns the `Control` that the mouse is currently hovering over in this viewport. If no `Control` has the cursor, returns `null`.
  func gui_get_hovered_control() -> Control: pass

  ## Returns `true` if the drag operation is successful.
  func gui_is_drag_successful() -> bool: pass

  ## Returns `true` if a drag operation is currently ongoing and where the drop action could happen in this viewport.
  func gui_is_dragging() -> bool: pass

  ## Removes the focus from the currently focused `Control` within this viewport. If no `Control` has the focus, does nothing.
  func gui_release_focus() -> void: pass

  ## Sets the human-readable description of the drag data to `description`, used for assistive apps.
  func gui_set_drag_description(description: String) -> void: pass

  ## Returns whether the current `InputEvent` has been handled. Input events are not handled until `set_input_as_handled` has been called during the lifetime of an `InputEvent`.
  func is_input_handled() -> bool: pass

  ## Inform the Viewport that the mouse has entered its area. Use this function before sending an `InputEventMouseButton` or `InputEventMouseMotion` to the `Viewport` with `Viewport.push_input`. See also `notify_mouse_exited`.
  func notify_mouse_entered() -> void: pass

  ## Inform the Viewport that the mouse has left its area. Use this function when the node that displays the viewport notices the mouse has left the area of the displayed viewport. See also `notify_mouse_entered`.
  func notify_mouse_exited() -> void: pass

  ## Triggers the given `event` in this `Viewport`. This can be used to pass an `InputEvent` between viewports, or to locally apply inputs that were sent over the network or saved to a file.
  func push_input(event: InputEvent, in_local_coords: bool = false) -> void: pass

  ## Helper method which calls the `set_text()` method on the currently focused `Control`, provided that it is defined (e.g. if the focused Control is `Button` or `LineEdit`).
  func push_text_input(text: String) -> void: pass

  ## Triggers the given `event` in this `Viewport`. This can be used to pass an `InputEvent` between viewports, or to locally apply inputs that were sent over the network or saved to a file.
  func push_unhandled_input(event: InputEvent, in_local_coords: bool = false) -> void: pass

  ## Set/clear individual bits on the rendering layer mask. This simplifies editing this `Viewport`'s layers.
  func set_canvas_cull_mask_bit(layer: int, enable: bool) -> void: pass

  ## Stops the input from propagating further up the `SceneTree`.
  func set_input_as_handled() -> void: pass

  ## Sets the number of subdivisions to use in the specified quadrant. A higher number of subdivisions allows you to have more shadows in the scene at once, but reduces the quality of the shadows. A good practice is to have quadrants with a varying number of subdivisions and to have as few subdivisions as possible.
  func set_positional_shadow_atlas_quadrant_subdiv(quadrant: int, subdiv: int) -> void: pass

  ## Force instantly updating the display based on the current mouse cursor position. This includes updating the mouse cursor shape and sending necessary `Control.mouse_entered`, `CollisionObject2D.mouse_entered`, `CollisionObject3D.mouse_entered` and `Window.mouse_entered` signals and their respective `mouse_exited` counterparts.
  func update_mouse_cursor_state() -> void: pass

  ## Moves the mouse pointer to the specified position in this `Viewport` using the coordinate system of this `Viewport`.
  func warp_mouse(position: Vector2) -> void: pass

  ## Emitted when a Control node grabs keyboard focus.
  signal gui_focus_changed(node: Control)

  ## Emitted when the size of the viewport is changed, whether by resizing of window, or some other means.
  signal size_changed()

  ## Sets the maximum number of samples to take when using anisotropic filtering on textures (as a power of two). A higher sample count will result in sharper textures at oblique angles, but is more expensive to compute. A value of `0` forcibly disables anisotropic filtering, even on materials where it is enabled.
  var anisotropic_filtering_level: int

  ## If `true`, the viewport will process 2D audio streams.
  var audio_listener_enable_2d: bool

  ## If `true`, the viewport will process 3D audio streams.
  var audio_listener_enable_3d: bool

  ## The rendering layers in which this `Viewport` renders `CanvasItem` nodes.
  var canvas_cull_mask: int

  ## The default filter mode used by `CanvasItem` nodes in this viewport.
  var canvas_item_default_texture_filter: int

  ## The default repeat mode used by `CanvasItem` nodes in this viewport.
  var canvas_item_default_texture_repeat: int

  ## The canvas transform of the viewport, useful for changing the on-screen positions of all child `CanvasItem`s. This is relative to the global canvas transform of the viewport.
  var canvas_transform: Transform2D

  ## The overlay mode for test rendered geometry in debug purposes.
  var debug_draw: int

  ## Disable 3D rendering (but keep 2D rendering).
  var disable_3d: bool

  ## Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible difference.
  var fsr_sharpness: float

  ## The global canvas transform of the viewport. The canvas transform is relative to this.
  var global_canvas_transform: Transform2D

  ## If `true`, the viewport will not receive input events.
  var gui_disable_input: bool

  ## The minimum distance the mouse cursor must move while pressed before a drag operation begins.
  var gui_drag_threshold: int

  ## If `true`, sub-windows (popups and dialogs) will be embedded inside application window as control-like nodes. If `false`, they will appear as separate windows handled by the operating system.
  var gui_embed_subwindows: bool

  ## If `true`, the GUI controls on the viewport will lay pixel perfectly.
  var gui_snap_controls_to_pixels: bool

  ## If `true`, this viewport will mark incoming input events as handled by itself. If `false`, this is instead done by the first parent viewport that is set to handle input locally.
  var handle_input_locally: bool

  ## The automatic LOD bias to use for meshes rendered within the `Viewport` (this is analogous to `ReflectionProbe.mesh_lod_threshold`). Higher values will use less detailed versions of meshes that have LOD variations generated. If set to `0.0`, automatic LOD is disabled. Increase `mesh_lod_threshold` to improve performance at the cost of geometry detail.
  var mesh_lod_threshold: float

  ## The multisample antialiasing mode for 2D/Canvas rendering. A higher number results in smoother edges at the cost of significantly worse performance. A value of `Viewport.MSAA_2X` or `Viewport.MSAA_4X` is best unless targeting very high-end systems. This has no effect on shader-induced aliasing or texture aliasing.
  var msaa_2d: int

  ## The multisample antialiasing mode for 3D rendering. A higher number results in smoother edges at the cost of significantly worse performance. A value of `Viewport.MSAA_2X` or `Viewport.MSAA_4X` is best unless targeting very high-end systems. See also bilinear scaling 3D `scaling_3d_mode` for supersampling, which provides higher quality but is much more expensive. This has no effect on shader-induced aliasing or texture aliasing.
  var msaa_3d: int

  ## If `true` and one of the following conditions are true: `SubViewport.size_2d_override_stretch` and `SubViewport.size_2d_override` are set, `Window.content_scale_factor` is set and scaling is enabled, `oversampling_override` is set, font and `DPITexture` oversampling are enabled.
  var oversampling: bool

  ## If greater than zero, this value is used as the font oversampling factor, otherwise oversampling is equal to viewport scale.
  var oversampling_override: float

  ## If `true`, the viewport will use a unique copy of the `World3D` defined in `world_3d`.
  var own_world_3d: bool

  ## Overrides `Node.physics_interpolation_mode` on `Viewport`. Defaults to `1`.
  var physics_interpolation_mode: int

  ## If `true`, the objects rendered by viewport become subjects of mouse picking process.
  var physics_object_picking: bool

  ## If `true`, the input_event signal will only be sent to one physics object in the mouse picking process. If you want to get the top object only, you must also enable `physics_object_picking_sort`.
  var physics_object_picking_first_only: bool

  ## If `true`, objects receive mouse picking events sorted primarily by their `CanvasItem.z_index` and secondarily by their position in the scene tree. If `false`, the order is non-deterministic.
  var physics_object_picking_sort: bool

  ## Use 16 bits for the omni/spot shadow depth map. Enabling this results in shadows having less precision and may result in shadow acne, but can lead to performance improvements on some devices.
  var positional_shadow_atlas_16_bits: bool

  ## The subdivision amount of the first quadrant on the shadow atlas.
  var positional_shadow_atlas_quad_0: int

  ## The subdivision amount of the second quadrant on the shadow atlas.
  var positional_shadow_atlas_quad_1: int

  ## The subdivision amount of the third quadrant on the shadow atlas.
  var positional_shadow_atlas_quad_2: int

  ## The subdivision amount of the fourth quadrant on the shadow atlas.
  var positional_shadow_atlas_quad_3: int

  ## The shadow atlas's resolution (used for omni and spot lights). The final value is rounded up to the nearest power of 2.
  var positional_shadow_atlas_size: int

  ## Sets scaling 3D mode. Bilinear scaling renders at different resolution to either undersample or supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an upscaling technology that produces high quality images at fast framerates by using a spatially aware upscaling algorithm. FSR is slightly more expensive than bilinear, but it produces significantly higher image quality. FSR should be used where possible.
  var scaling_3d_mode: int

  ## Scales the 3D render buffer based on the viewport size uses an image filter specified in [member ProjectSettings.rendering/scaling_3d/mode] to scale the output image to the full viewport size. Values lower than `1.0` can be used to speed up 3D rendering at the cost of quality (undersampling). Values greater than `1.0` are only valid for bilinear mode and can be used to improve 3D rendering quality at a high performance cost (supersampling). See also [member ProjectSettings.rendering/anti_aliasing/quality/msaa_3d] for multi-sample antialiasing, which is significantly cheaper but only smooths the edges of polygons.
  var scaling_3d_scale: float

  ## Sets the screen-space antialiasing method used. Screen-space antialiasing works by selectively blurring edges in a post-process shader. It differs from MSAA which takes multiple coverage samples while rendering objects. Screen-space AA methods are typically faster than MSAA and will smooth out specular aliasing, but tend to make scenes appear blurry.
  var screen_space_aa: int

  ## Controls how much of the original viewport's size should be covered by the 2D signed distance field. This SDF can be sampled in `CanvasItem` shaders and is also used for `GPUParticles2D` collision. Higher values allow portions of occluders located outside the viewport to still be taken into account in the generated signed distance field, at the cost of performance. If you notice particles falling through `LightOccluder2D`s as the occluders leave the viewport, increase this setting.
  var sdf_oversize: int

  ## The resolution scale to use for the 2D signed distance field. Higher values lead to a more precise and more stable signed distance field as the camera moves, at the cost of performance.
  var sdf_scale: int

  ## If `true`, `CanvasItem` nodes will internally snap to full pixels. Their position can still be sub-pixel, but the decimals will not have effect. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled.
  var snap_2d_transforms_to_pixel: bool

  ## If `true`, vertices of `CanvasItem` nodes will snap to full pixels. Only affects the final vertex positions, not the transforms. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled.
  var snap_2d_vertices_to_pixel: bool

  ## Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while positive values make mipmapped textures blurrier (even when up close).
  var texture_mipmap_bias: float

  ## If `true`, the viewport should render its background as transparent.
  var transparent_bg: bool

  ## When using the Mobile or Forward+ renderers, set `use_debanding` to enable or disable the debanding feature of this `Viewport`. If `use_hdr_2d` is `false`, 2D rendering is not affected by debanding unless the `Environment.background_mode` is `Environment.BG_CANVAS`. If `use_hdr_2d` is `true`, debanding will only be applied if this is the root `Viewport` and will affect all 2D and 3D rendering, including canvas items.
  var use_debanding: bool

  ## If `true`, 2D rendering will use a high dynamic range (HDR) `RGBA16` format framebuffer. Additionally, 2D rendering will be performed on linear values and will be converted using the appropriate transfer function immediately before blitting to the screen (if the Viewport is attached to the screen).
  var use_hdr_2d: bool

  ## If `true`, `OccluderInstance3D` nodes will be usable for occlusion culling in 3D for this viewport. For the root viewport, [member ProjectSettings.rendering/occlusion_culling/use_occlusion_culling] must be set to `true` instead.
  var use_occlusion_culling: bool

  ## Enables temporal antialiasing for this viewport. TAA works by jittering the camera and accumulating the images of the last rendered frames, motion vector rendering is used to account for camera and object motion.
  var use_taa: bool

  ## If `true`, the viewport will use the primary XR interface to render XR output. When applicable this can result in a stereoscopic image and the resulting render being output to a headset.
  var use_xr: bool

  ## The Variable Rate Shading (VRS) mode that is used for this viewport. Note, if hardware does not support VRS this property is ignored.
  var vrs_mode: int

  ## Texture to use when `vrs_mode` is set to `Viewport.VRS_TEXTURE`.
  var vrs_texture: Texture2D

  ## Sets the update mode for Variable Rate Shading (VRS) for the viewport. VRS requires the input texture to be converted to the format usable by the VRS method supported by the hardware. The update mode defines how often this happens. If the GPU does not support VRS, or VRS is not enabled, this property is ignored.
  var vrs_update_mode: int

  ## The custom `World2D` which can be used as 2D environment source.
  var world_2d: World2D

  ## The custom `World3D` which can be used as 3D environment source.
  var world_3d: World3D

  ## This quadrant will not be used.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_DISABLED = 0

  ## This quadrant will only be used by one shadow map.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_1 = 1

  ## This quadrant will be split in 4 and used by up to 4 shadow maps.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_4 = 2

  ## This quadrant will be split 16 ways and used by up to 16 shadow maps.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_16 = 3

  ## This quadrant will be split 64 ways and used by up to 64 shadow maps.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_64 = 4

  ## This quadrant will be split 256 ways and used by up to 256 shadow maps. Unless the `positional_shadow_atlas_size` is very high, the shadows in this quadrant will be very low resolution.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_256 = 5

  ## This quadrant will be split 1024 ways and used by up to 1024 shadow maps. Unless the `positional_shadow_atlas_size` is very high, the shadows in this quadrant will be very low resolution.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_1024 = 6

  ## Represents the size of the `PositionalShadowAtlasQuadrantSubdiv` enum.
  const SHADOW_ATLAS_QUADRANT_SUBDIV_MAX = 7

  ## Use bilinear scaling for the viewport's 3D buffer. The amount of scaling can be set using `scaling_3d_scale`. Values less than `1.0` will result in undersampling while values greater than `1.0` will result in supersampling. A value of `1.0` disables scaling.
  const SCALING_3D_MODE_BILINEAR = 0

  ## Use AMD FidelityFX Super Resolution 1.0 upscaling for the viewport's 3D buffer. The amount of scaling can be set using `scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using FSR. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` disables scaling.
  const SCALING_3D_MODE_FSR = 1

  ## Use AMD FidelityFX Super Resolution 2.2 upscaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using FSR2. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` will use FSR2 at native resolution as a TAA solution.
  const SCALING_3D_MODE_FSR2 = 2

  ## Use the [url=https://developer.apple.com/documentation/metalfx/mtlfxspatialscaler#overview]MetalFX spatial upscaler[/url] for the viewport's 3D buffer.
  const SCALING_3D_MODE_METALFX_SPATIAL = 3

  ## Use the [url=https://developer.apple.com/documentation/metalfx/mtlfxtemporalscaler#overview]MetalFX temporal upscaler[/url] for the viewport's 3D buffer.
  const SCALING_3D_MODE_METALFX_TEMPORAL = 4

  ## Use nearest-neighbor filtering for the viewport's 3D buffer. This looks crisper than `SCALING_3D_MODE_BILINEAR` and has no additional rendering cost. The amount of scaling can be set using `scaling_3d_scale`. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` disables scaling.
  const SCALING_3D_MODE_NEAREST = 5

  ## Represents the size of the `Scaling3DMode` enum.
  const SCALING_3D_MODE_MAX = 6

  ## Multisample antialiasing mode disabled. This is the default value, and is also the fastest setting.
  const MSAA_DISABLED = 0

  ## Use 2× Multisample Antialiasing. This has a moderate performance cost. It helps reduce aliasing noticeably, but 4× MSAA still looks substantially better.
  const MSAA_2X = 1

  ## Use 4× Multisample Antialiasing. This has a significant performance cost, and is generally a good compromise between performance and quality.
  const MSAA_4X = 2

  ## Use 8× Multisample Antialiasing. This has a very high performance cost. The difference between 4× and 8× MSAA may not always be visible in real gameplay conditions. Likely unsupported on low-end and older hardware.
  const MSAA_8X = 3

  ## Represents the size of the `MSAA` enum.
  const MSAA_MAX = 4

  ## Anisotropic filtering is disabled.
  const ANISOTROPY_DISABLED = 0

  ## Use 2× anisotropic filtering.
  const ANISOTROPY_2X = 1

  ## Use 4× anisotropic filtering. This is the default value.
  const ANISOTROPY_4X = 2

  ## Use 8× anisotropic filtering.
  const ANISOTROPY_8X = 3

  ## Use 16× anisotropic filtering.
  const ANISOTROPY_16X = 4

  ## Represents the size of the `AnisotropicFiltering` enum.
  const ANISOTROPY_MAX = 5

  ## Do not perform any antialiasing in the full screen post-process.
  const SCREEN_SPACE_AA_DISABLED = 0

  ## Use fast approximate antialiasing. FXAA is a popular screen-space antialiasing method, which is fast but will make the image look blurry, especially at lower resolutions. It can still work relatively well at large resolutions such as 1440p and 4K.
  const SCREEN_SPACE_AA_FXAA = 1

  ## Use subpixel morphological antialiasing. SMAA may produce clearer results than FXAA, but at a slightly higher performance cost.
  const SCREEN_SPACE_AA_SMAA = 2

  ## Represents the size of the `ScreenSpaceAA` enum.
  const SCREEN_SPACE_AA_MAX = 3

  ## Amount of objects in frame.
  const RENDER_INFO_OBJECTS_IN_FRAME = 0

  ## Amount of vertices in frame.
  const RENDER_INFO_PRIMITIVES_IN_FRAME = 1

  ## Amount of draw calls in frame.
  const RENDER_INFO_DRAW_CALLS_IN_FRAME = 2

  ## Represents the size of the `RenderInfo` enum.
  const RENDER_INFO_MAX = 3

  ## Visible render pass (excluding shadows).
  const RENDER_INFO_TYPE_VISIBLE = 0

  ## Shadow render pass. Objects will be rendered several times depending on the number of amounts of lights with shadows and the number of directional shadow splits.
  const RENDER_INFO_TYPE_SHADOW = 1

  ## Canvas item rendering. This includes all 2D rendering.
  const RENDER_INFO_TYPE_CANVAS = 2

  ## Represents the size of the `RenderInfoType` enum.
  const RENDER_INFO_TYPE_MAX = 3

  ## Objects are displayed normally.
  const DEBUG_DRAW_DISABLED = 0

  ## Objects are displayed without light information.
  const DEBUG_DRAW_UNSHADED = 1

  ## Objects are displayed without textures and only with lighting information.
  const DEBUG_DRAW_LIGHTING = 2

  ## Objects are displayed semi-transparent with additive blending so you can see where they are drawing over top of one another. A higher overdraw means you are wasting performance on drawing pixels that are being hidden behind others.
  const DEBUG_DRAW_OVERDRAW = 3

  ## Objects are displayed as wireframe models.
  const DEBUG_DRAW_WIREFRAME = 4

  ## Objects are displayed without lighting information and their textures replaced by normal mapping.
  const DEBUG_DRAW_NORMAL_BUFFER = 5

  ## Objects are displayed with only the albedo value from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const DEBUG_DRAW_VOXEL_GI_ALBEDO = 6

  ## Objects are displayed with only the lighting value from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const DEBUG_DRAW_VOXEL_GI_LIGHTING = 7

  ## Objects are displayed with only the emission color from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const DEBUG_DRAW_VOXEL_GI_EMISSION = 8

  ## Draws the shadow atlas that stores shadows from `OmniLight3D`s and `SpotLight3D`s in the upper left quadrant of the `Viewport`.
  const DEBUG_DRAW_SHADOW_ATLAS = 9

  ## Draws the shadow atlas that stores shadows from `DirectionalLight3D`s in the upper left quadrant of the `Viewport`.
  const DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS = 10

  ## Draws the scene luminance buffer (if available) in the upper left quadrant of the `Viewport`.
  const DEBUG_DRAW_SCENE_LUMINANCE = 11

  ## Draws the screen-space ambient occlusion texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have `Environment.ssao_enabled` set in your `WorldEnvironment`.
  const DEBUG_DRAW_SSAO = 12

  ## Draws the screen-space indirect lighting texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have `Environment.ssil_enabled` set in your `WorldEnvironment`.
  const DEBUG_DRAW_SSIL = 13

  ## Colors each PSSM split for the `DirectionalLight3D`s in the scene a different color so you can see where the splits are. In order (from closest to furthest from the camera), they are colored red, green, blue, and yellow.
  const DEBUG_DRAW_PSSM_SPLITS = 14

  ## Draws the decal atlas used by `Decal`s and light projector textures in the upper left quadrant of the `Viewport`.
  const DEBUG_DRAW_DECAL_ATLAS = 15

  ## Draws the cascades used to render signed distance field global illumination (SDFGI).
  const DEBUG_DRAW_SDFGI = 16

  ## Draws the probes used for signed distance field global illumination (SDFGI).
  const DEBUG_DRAW_SDFGI_PROBES = 17

  ## Draws the buffer used for global illumination from `VoxelGI` or SDFGI. Requires `VoxelGI` (at least one visible baked VoxelGI node) or SDFGI (`Environment.sdfgi_enabled`) to be enabled to have a visible effect.
  const DEBUG_DRAW_GI_BUFFER = 18

  ## Draws all of the objects at their highest polycount regardless of their distance from the camera. No low level of detail (LOD) is applied.
  const DEBUG_DRAW_DISABLE_LOD = 19

  ## Draws the cluster used by `OmniLight3D` nodes to optimize light rendering.
  const DEBUG_DRAW_CLUSTER_OMNI_LIGHTS = 20

  ## Draws the cluster used by `SpotLight3D` nodes to optimize light rendering.
  const DEBUG_DRAW_CLUSTER_SPOT_LIGHTS = 21

  ## Draws the cluster used by `Decal` nodes to optimize decal rendering.
  const DEBUG_DRAW_CLUSTER_DECALS = 22

  ## Draws the cluster used by `ReflectionProbe` nodes to optimize reflection probes.
  const DEBUG_DRAW_CLUSTER_REFLECTION_PROBES = 23

  ## Draws the buffer used for occlusion culling.
  const DEBUG_DRAW_OCCLUDERS = 24

  ## Draws vector lines over the viewport to indicate the movement of pixels between frames.
  const DEBUG_DRAW_MOTION_VECTORS = 25

  ## Draws the internal resolution buffer of the scene in linear colorspace before tonemapping or post-processing is applied.
  const DEBUG_DRAW_INTERNAL_BUFFER = 26

  ## Draws the cluster used by `AreaLight3D` nodes to optimize light rendering.
  const DEBUG_DRAW_CLUSTER_AREA_LIGHTS = 27

  ## Draws the atlas used by `AreaLight3D` nodes in the upper left quadrant of the `Viewport`.
  const DEBUG_DRAW_AREA_LIGHT_ATLAS = 28

  ## The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up close, and grainy from a distance (due to mipmaps not being sampled).
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST = 0

  ## The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up close, and grainy from a distance (due to mipmaps not being sampled).
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR = 1

  ## The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look smooth from up close, and smooth from a distance.
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS = 2

  ## The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look pixelated from up close, and smooth from a distance.
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS = 3

  ## The `Viewport` will inherit the filter from its parent `CanvasItem` or `Viewport`.
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE = 4

  ## Represents the size of the `DefaultCanvasItemTextureFilter` enum.
  const DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX = 5

  ## Disables textures repeating. Instead, when reading UVs outside the 0-1 range, the value will be clamped to the edge of the texture, resulting in a stretched out look at the borders of the texture.
  const DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_DISABLED = 0

  ## Enables the texture to repeat when UV coordinates are outside the 0-1 range. If using one of the linear filtering modes, this can result in artifacts at the edges of a texture when the sampler filters across the edges of the texture.
  const DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_ENABLED = 1

  ## Flip the texture when repeating so that the edge lines up instead of abruptly changing.
  const DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MIRROR = 2

  ## The `Viewport` will inherit the repeat mode from its parent `CanvasItem` or `Viewport`.
  const DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_PARENT_NODE = 3

  ## Represents the size of the `DefaultCanvasItemTextureRepeat` enum.
  const DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MAX = 4

  ## The signed distance field only covers the viewport's own rectangle.
  const SDF_OVERSIZE_100_PERCENT = 0

  ## The signed distance field is expanded to cover 20% of the viewport's size around the borders.
  const SDF_OVERSIZE_120_PERCENT = 1

  ## The signed distance field is expanded to cover 50% of the viewport's size around the borders.
  const SDF_OVERSIZE_150_PERCENT = 2

  ## The signed distance field is expanded to cover 100% (double) of the viewport's size around the borders.
  const SDF_OVERSIZE_200_PERCENT = 3

  ## Represents the size of the `SDFOversize` enum.
  const SDF_OVERSIZE_MAX = 4

  ## The signed distance field is rendered at full resolution.
  const SDF_SCALE_100_PERCENT = 0

  ## The signed distance field is rendered at half the resolution of this viewport.
  const SDF_SCALE_50_PERCENT = 1

  ## The signed distance field is rendered at a quarter the resolution of this viewport.
  const SDF_SCALE_25_PERCENT = 2

  ## Represents the size of the `SDFScale` enum.
  const SDF_SCALE_MAX = 3

  ## Variable Rate Shading is disabled.
  const VRS_DISABLED = 0

  ## Variable Rate Shading uses a texture. Note, for stereoscopic use a texture atlas with a texture for each view.
  const VRS_TEXTURE = 1

  ## Variable Rate Shading's texture is supplied by the primary `XRInterface`.
  const VRS_XR = 2

  ## Represents the size of the `VRSMode` enum.
  const VRS_MAX = 3

  ## The input texture for variable rate shading will not be processed.
  const VRS_UPDATE_DISABLED = 0

  ## The input texture for variable rate shading will be processed once.
  const VRS_UPDATE_ONCE = 1

  ## The input texture for variable rate shading will be processed each frame.
  const VRS_UPDATE_ALWAYS = 2

  ## Represents the size of the `VRSUpdateMode` enum.
  const VRS_UPDATE_MAX = 3
