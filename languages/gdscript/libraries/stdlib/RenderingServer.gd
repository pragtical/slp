## Server for anything visible.
class RenderingServer extends Object:

  ## Creates a new area light and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID can be used in most `light_*` RenderingServer functions.
  func area_light_create() -> RID: pass

  ## Bakes the material data of the Mesh passed in the `base` parameter with optional `material_overrides` to a set of `Image`s of size `image_size`. Returns an array of `Image`s containing material properties as specified in `BakeChannels`.
  func bake_render_uv2(base: RID, material_overrides: RID[], image_size: Vector2i) -> Image[]: pass

  ## As the RenderingServer actual logic may run on a separate thread, accessing its internals from the main (or any other) thread will result in errors. To make it easier to run code that can safely access the rendering internals (such as `RenderingDevice` and similar RD classes), push a callable via this function so it will be executed on the render thread.
  func call_on_render_thread(callable: Callable) -> void: pass

  ## Creates a camera attributes object and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `camera_attributes_` RenderingServer functions.
  func camera_attributes_create() -> RID: pass

  ## Sets the parameters to use with the auto-exposure effect. These parameters take on the same meaning as their counterparts in `CameraAttributes` and `CameraAttributesPractical`.
  func camera_attributes_set_auto_exposure(camera_attributes: RID, enable: bool, min_sensitivity: float, max_sensitivity: float, speed: float, scale: float) -> void: pass

  ## Sets the parameters to use with the DOF blur effect. These parameters take on the same meaning as their counterparts in `CameraAttributesPractical`.
  func camera_attributes_set_dof_blur(camera_attributes: RID, far_enable: bool, far_distance: float, far_transition: float, near_enable: bool, near_distance: float, near_transition: float, amount: float) -> void: pass

  ## Sets the shape of the DOF bokeh pattern to `shape`. Different shapes may be used to achieve artistic effect, or to meet performance targets.
  func camera_attributes_set_dof_blur_bokeh_shape(shape: int) -> void: pass

  ## Sets the quality level of the DOF blur effect to `quality`. `use_jitter` can be used to jitter samples taken during the blur pass to hide artifacts at the cost of looking more fuzzy.
  func camera_attributes_set_dof_blur_quality(quality: int, use_jitter: bool) -> void: pass

  ## Sets the exposure values that will be used by the renderers. The normalization amount is used to bake a given Exposure Value (EV) into rendering calculations to reduce the dynamic range of the scene.
  func camera_attributes_set_exposure(camera_attributes: RID, multiplier: float, normalization: float) -> void: pass

  ## Creates a 3D camera and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `camera_*` RenderingServer functions.
  func camera_create() -> RID: pass

  ## Sets the camera_attributes created with `camera_attributes_create` to the given camera.
  func camera_set_camera_attributes(camera: RID, effects: RID) -> void: pass

  ## Sets the compositor used by this camera. Equivalent to `Camera3D.compositor`.
  func camera_set_compositor(camera: RID, compositor: RID) -> void: pass

  ## Sets the cull mask associated with this camera. The cull mask describes which 3D layers are rendered by this camera. Equivalent to `Camera3D.cull_mask`.
  func camera_set_cull_mask(camera: RID, layers: int) -> void: pass

  ## Sets the environment used by this camera. Equivalent to `Camera3D.environment`.
  func camera_set_environment(camera: RID, env: RID) -> void: pass

  ## Sets camera to use frustum projection. This mode allows adjusting the `offset` argument to create "tilted frustum" effects.
  func camera_set_frustum(camera: RID, size: float, offset: Vector2, z_near: float, z_far: float) -> void: pass

  ## Sets camera to use orthogonal projection, also known as orthographic projection. Objects remain the same size on the screen no matter how far away they are.
  func camera_set_orthogonal(camera: RID, size: float, z_near: float, z_far: float) -> void: pass

  ## Sets camera to use perspective projection. Objects on the screen becomes smaller when they are far away.
  func camera_set_perspective(camera: RID, fovy_degrees: float, z_near: float, z_far: float) -> void: pass

  ## Sets `Transform3D` of camera.
  func camera_set_transform(camera: RID, transform: Transform3D) -> void: pass

  ## If `true`, preserves the horizontal aspect ratio which is equivalent to `Camera3D.KEEP_WIDTH`. If `false`, preserves the vertical aspect ratio which is equivalent to `Camera3D.KEEP_HEIGHT`.
  func camera_set_use_vertical_aspect(camera: RID, enable: bool) -> void: pass

  ## Sets camera to use any set of `projections`. You can specify one projection for each view set on the viewport. If the views are offset (e.g. ocular distance) and/or skewed, this data can be provided through `offsets`.
  func camera_set_xr_projections(camera: RID, projections: Projection[], offsets: Transform3D[] = []) -> void: pass

  ## Creates a canvas and returns the assigned `RID`. It can be accessed with the RID that is returned. This RID will be used in all `canvas_*` RenderingServer functions.
  func canvas_create() -> RID: pass

  ## Subsequent drawing commands will be ignored unless they fall within the specified animation slice. This is a faster way to implement animations that loop on background rather than redrawing constantly.
  func canvas_item_add_animation_slice(item: RID, animation_length: float, slice_begin: float, slice_end: float, offset: float = 0.0) -> void: pass

  ## Draws a circle on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_circle`.
  func canvas_item_add_circle(item: RID, pos: Vector2, radius: float, color: Color, antialiased: bool = false) -> void: pass

  ## If `ignore` is `true`, ignore clipping on items drawn with this canvas item until this is called again with `ignore` set to `false`.
  func canvas_item_add_clip_ignore(item: RID, ignore: bool) -> void: pass

  ## Draws an ellipse with semi-major axis `major` and semi-minor axis `minor` on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_ellipse`.
  func canvas_item_add_ellipse(item: RID, pos: Vector2, major: float, minor: float, color: Color, antialiased: bool = false) -> void: pass

  ## See also `CanvasItem.draw_lcd_texture_rect_region`.
  func canvas_item_add_lcd_texture_rect_region(item: RID, rect: Rect2, texture: RID, src_rect: Rect2, modulate: Color) -> void: pass

  ## Draws a line on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_line`.
  func canvas_item_add_line(item: RID, from: Vector2, to: Vector2, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a mesh created with `mesh_create` with given `transform`, `modulate` color, and `texture`. This is used internally by `MeshInstance2D`.
  func canvas_item_add_mesh(item: RID, mesh: RID, transform: Transform2D = Transform2D(1, 0, 0, 1, 0, 0), modulate: Color = Color(1, 1, 1, 1), texture: RID = RID()) -> void: pass

  ## See also `CanvasItem.draw_msdf_texture_rect_region`.
  func canvas_item_add_msdf_texture_rect_region(item: RID, rect: Rect2, texture: RID, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1), outline_size: int = 0, px_range: float = 1.0, scale: float = 1.0) -> void: pass

  ## Draws a 2D multiline on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_multiline` and `CanvasItem.draw_multiline_colors`.
  func canvas_item_add_multiline(item: RID, points: PackedVector2Array, colors: PackedColorArray, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a 2D `MultiMesh` on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_multimesh`.
  func canvas_item_add_multimesh(item: RID, mesh: RID, texture: RID = RID()) -> void: pass

  ## Draws a nine-patch rectangle on the `CanvasItem` pointed to by the `item` `RID`.
  func canvas_item_add_nine_patch(item: RID, rect: Rect2, source: Rect2, texture: RID, topleft: Vector2, bottomright: Vector2, x_axis_mode: int = 0, y_axis_mode: int = 0, draw_center: bool = true, modulate: Color = Color(1, 1, 1, 1)) -> void: pass

  ## Draws particles on the `CanvasItem` pointed to by the `item` `RID`.
  func canvas_item_add_particles(item: RID, particles: RID, texture: RID) -> void: pass

  ## Draws a 2D polygon on the `CanvasItem` pointed to by the `item` `RID`. If you need more flexibility (such as being able to use bones), use `canvas_item_add_triangle_array` instead. See also `CanvasItem.draw_polygon`.
  func canvas_item_add_polygon(item: RID, points: PackedVector2Array, colors: PackedColorArray, uvs: PackedVector2Array = PackedVector2Array(), texture: RID = RID()) -> void: pass

  ## Draws a 2D polyline on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_polyline` and `CanvasItem.draw_polyline_colors`.
  func canvas_item_add_polyline(item: RID, points: PackedVector2Array, colors: PackedColorArray, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a 2D primitive on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_primitive`.
  func canvas_item_add_primitive(item: RID, points: PackedVector2Array, colors: PackedColorArray, uvs: PackedVector2Array, texture: RID) -> void: pass

  ## Draws a rectangle on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_rect`.
  func canvas_item_add_rect(item: RID, rect: Rect2, color: Color, antialiased: bool = false) -> void: pass

  ## Sets a `Transform2D` that will be used to transform subsequent canvas item commands.
  func canvas_item_add_set_transform(item: RID, transform: Transform2D) -> void: pass

  ## Draws a 2D textured rectangle on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_texture_rect` and `Texture2D.draw_rect`.
  func canvas_item_add_texture_rect(item: RID, rect: Rect2, texture: RID, tile: bool = false, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false) -> void: pass

  ## Draws the specified region of a 2D textured rectangle on the `CanvasItem` pointed to by the `item` `RID`. See also `CanvasItem.draw_texture_rect_region` and `Texture2D.draw_rect_region`.
  func canvas_item_add_texture_rect_region(item: RID, rect: Rect2, texture: RID, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false, clip_uv: bool = true) -> void: pass

  ## Draws a triangle array on the `CanvasItem` pointed to by the `item` `RID`. This is internally used by `Line2D` and `StyleBoxFlat` for rendering. `canvas_item_add_triangle_array` is highly flexible, but more complex to use than `canvas_item_add_polygon`.
  func canvas_item_add_triangle_array(item: RID, indices: PackedInt32Array, points: PackedVector2Array, colors: PackedColorArray, uvs: PackedVector2Array = PackedVector2Array(), bones: PackedInt32Array = PackedInt32Array(), weights: PackedFloat32Array = PackedFloat32Array(), texture: RID = RID(), count: int = -1) -> void: pass

  ## Attaches a skeleton to the `CanvasItem`. Removes the previous skeleton.
  func canvas_item_attach_skeleton(item: RID, skeleton: RID) -> void: pass

  ## Clears the `CanvasItem` and removes all commands in it.
  func canvas_item_clear(item: RID) -> void: pass

  ## Creates a new CanvasItem instance and returns its `RID`. It can be accessed with the RID that is returned. This RID will be used in all `canvas_item_*` RenderingServer functions.
  func canvas_item_create() -> RID: pass

  ## Returns the value of the per-instance shader uniform from the specified canvas item instance. Equivalent to `CanvasItem.get_instance_shader_parameter`.
  func canvas_item_get_instance_shader_parameter(instance: RID, parameter: StringName) -> Variant: pass

  ## Returns the default value of the per-instance shader uniform from the specified canvas item instance. Equivalent to `CanvasItem.get_instance_shader_parameter`.
  func canvas_item_get_instance_shader_parameter_default_value(instance: RID, parameter: StringName) -> Variant: pass

  ## Returns a dictionary of per-instance shader uniform names of the per-instance shader uniform from the specified canvas item instance.
  func canvas_item_get_instance_shader_parameter_list(instance: RID) -> Dictionary[]: pass

  ## Prevents physics interpolation for the current physics tick.
  func canvas_item_reset_physics_interpolation(item: RID) -> void: pass

  ## Sets the canvas group mode used during 2D rendering for the canvas item specified by the `item` RID. For faster but more limited clipping, use `canvas_item_set_clip` instead.
  func canvas_item_set_canvas_group_mode(item: RID, mode: int, clear_margin: float = 5.0, fit_empty: bool = false, fit_margin: float = 0.0, blur_mipmaps: bool = false) -> void: pass

  ## If `clip` is `true`, makes the canvas item specified by the `item` RID not draw anything outside of its rect's coordinates. This clipping is fast, but works only with axis-aligned rectangles. This means that rotation is ignored by the clipping rectangle. For more advanced clipping shapes, use `canvas_item_set_canvas_group_mode` instead.
  func canvas_item_set_clip(item: RID, clip: bool) -> void: pass

  ## Sets the `CanvasItem` to copy a rect to the backbuffer.
  func canvas_item_set_copy_to_backbuffer(item: RID, enabled: bool, rect: Rect2) -> void: pass

  ## If `use_custom_rect` is `true`, sets the custom visibility rectangle (used for culling) to `rect` for the canvas item specified by `item`. Setting a custom visibility rect can reduce CPU load when drawing lots of 2D instances. If `use_custom_rect` is `false`, automatically computes a visibility rectangle based on the canvas item's draw commands.
  func canvas_item_set_custom_rect(item: RID, use_custom_rect: bool, rect: Rect2 = Rect2(0, 0, 0, 0)) -> void: pass

  ## Sets the default texture filter mode for the canvas item specified by the `item` RID. Equivalent to `CanvasItem.texture_filter`.
  func canvas_item_set_default_texture_filter(item: RID, filter: int) -> void: pass

  ## Sets the default texture repeat mode for the canvas item specified by the `item` RID. Equivalent to `CanvasItem.texture_repeat`.
  func canvas_item_set_default_texture_repeat(item: RID, repeat: int) -> void: pass

  ## If `enabled` is `true`, enables multichannel signed distance field rendering mode for the canvas item specified by the `item` RID. This is meant to be used for font rendering, or with specially generated images using [url=https://github.com/Chlumsky/msdfgen]msdfgen[/url].
  func canvas_item_set_distance_field_mode(item: RID, enabled: bool) -> void: pass

  ## If `enabled` is `true`, draws the canvas item specified by the `item` RID behind its parent. Equivalent to `CanvasItem.show_behind_parent`.
  func canvas_item_set_draw_behind_parent(item: RID, enabled: bool) -> void: pass

  ## Sets the index for the `CanvasItem`.
  func canvas_item_set_draw_index(item: RID, index: int) -> void: pass

  ## Sets the per-instance shader uniform on the specified canvas item instance. Equivalent to `CanvasItem.set_instance_shader_parameter`.
  func canvas_item_set_instance_shader_parameter(instance: RID, parameter: StringName, value: Variant) -> void: pass

  ## If `interpolated` is `true`, turns on physics interpolation for the canvas item.
  func canvas_item_set_interpolated(item: RID, interpolated: bool) -> void: pass

  ## Sets the light `mask` for the canvas item specified by the `item` RID. Equivalent to `CanvasItem.light_mask`.
  func canvas_item_set_light_mask(item: RID, mask: int) -> void: pass

  ## Sets a new `material` to the canvas item specified by the `item` RID. Equivalent to `CanvasItem.material`.
  func canvas_item_set_material(item: RID, material: RID) -> void: pass

  ## Multiplies the color of the canvas item specified by the `item` RID, while affecting its children. See also `canvas_item_set_self_modulate`. Equivalent to `CanvasItem.modulate`.
  func canvas_item_set_modulate(item: RID, color: Color) -> void: pass

  ## Sets a parent `CanvasItem` to the `CanvasItem`. The item will inherit transform, modulation and visibility from its parent, like `CanvasItem` nodes in the scene tree.
  func canvas_item_set_parent(item: RID, parent: RID) -> void: pass

  ## Multiplies the color of the canvas item specified by the `item` RID, without affecting its children. See also `canvas_item_set_modulate`. Equivalent to `CanvasItem.self_modulate`.
  func canvas_item_set_self_modulate(item: RID, color: Color) -> void: pass

  ## If `enabled` is `true`, child nodes with the lowest Y position are drawn before those with a higher Y position. Y-sorting only affects children that inherit from the canvas item specified by the `item` RID, not the canvas item itself. Equivalent to `CanvasItem.y_sort_enabled`.
  func canvas_item_set_sort_children_by_y(item: RID, enabled: bool) -> void: pass

  ## Sets the `transform` of the canvas item specified by the `item` RID. This affects where and how the item will be drawn. Child canvas items' transforms are multiplied by their parent's transform. Equivalent to `Node2D.transform`.
  func canvas_item_set_transform(item: RID, transform: Transform2D) -> void: pass

  ## Sets if the `CanvasItem` uses its parent's material.
  func canvas_item_set_use_parent_material(item: RID, enabled: bool) -> void: pass

  ## Sets the rendering visibility layer associated with this `CanvasItem`. Only `Viewport` nodes with a matching rendering mask will render this `CanvasItem`.
  func canvas_item_set_visibility_layer(item: RID, visibility_layer: int) -> void: pass

  ## Sets the given `CanvasItem` as visibility notifier. `area` defines the area of detecting visibility. `enter_callable` is called when the `CanvasItem` enters the screen, `exit_callable` is called when the `CanvasItem` exits the screen. If `enable` is `false`, the item will no longer function as notifier.
  func canvas_item_set_visibility_notifier(item: RID, enable: bool, area: Rect2, enter_callable: Callable, exit_callable: Callable) -> void: pass

  ## Sets the visibility of the `CanvasItem`.
  func canvas_item_set_visible(item: RID, visible: bool) -> void: pass

  ## If this is enabled, the Z index of the parent will be added to the children's Z index.
  func canvas_item_set_z_as_relative_to_parent(item: RID, enabled: bool) -> void: pass

  ## Sets the `CanvasItem`'s Z index, i.e. its draw order (lower indexes are drawn first).
  func canvas_item_set_z_index(item: RID, z_index: int) -> void: pass

  ## Transforms both the current and previous stored transform for a canvas item.
  func canvas_item_transform_physics_interpolation(item: RID, transform: Transform2D) -> void: pass

  ## Attaches the canvas light to the canvas. Removes it from its previous canvas.
  func canvas_light_attach_to_canvas(light: RID, canvas: RID) -> void: pass

  ## Creates a canvas light and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `canvas_light_*` RenderingServer functions.
  func canvas_light_create() -> RID: pass

  ## Attaches a light occluder to the canvas. Removes it from its previous canvas.
  func canvas_light_occluder_attach_to_canvas(occluder: RID, canvas: RID) -> void: pass

  ## Creates a light occluder and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `canvas_light_occluder_*` RenderingServer functions.
  func canvas_light_occluder_create() -> RID: pass

  ## Prevents physics interpolation for the current physics tick.
  func canvas_light_occluder_reset_physics_interpolation(occluder: RID) -> void: pass

  ## Enables or disables using the light occluder as a signed distance field for 2D particle collision.
  func canvas_light_occluder_set_as_sdf_collision(occluder: RID, enable: bool) -> void: pass

  ## Enables or disables light occluder.
  func canvas_light_occluder_set_enabled(occluder: RID, enabled: bool) -> void: pass

  ## If `interpolated` is `true`, turns on physics interpolation for the light occluder.
  func canvas_light_occluder_set_interpolated(occluder: RID, interpolated: bool) -> void: pass

  ## The light mask. See `LightOccluder2D` for more information on light masks.
  func canvas_light_occluder_set_light_mask(occluder: RID, mask: int) -> void: pass

  ## Sets a light occluder's polygon.
  func canvas_light_occluder_set_polygon(occluder: RID, polygon: RID) -> void: pass

  ## Sets a light occluder's `Transform2D`.
  func canvas_light_occluder_set_transform(occluder: RID, transform: Transform2D) -> void: pass

  ## Transforms both the current and previous stored transform for a light occluder.
  func canvas_light_occluder_transform_physics_interpolation(occluder: RID, transform: Transform2D) -> void: pass

  ## Prevents physics interpolation for the current physics tick.
  func canvas_light_reset_physics_interpolation(light: RID) -> void: pass

  ## Sets the blend mode for the given canvas light to `mode`. Equivalent to `Light2D.blend_mode`.
  func canvas_light_set_blend_mode(light: RID, mode: int) -> void: pass

  ## Sets the color for a light.
  func canvas_light_set_color(light: RID, color: Color) -> void: pass

  ## Enables or disables a canvas light.
  func canvas_light_set_enabled(light: RID, enabled: bool) -> void: pass

  ## Sets a canvas light's energy.
  func canvas_light_set_energy(light: RID, energy: float) -> void: pass

  ## Sets a canvas light's height.
  func canvas_light_set_height(light: RID, height: float) -> void: pass

  ## If `interpolated` is `true`, turns on physics interpolation for the canvas light.
  func canvas_light_set_interpolated(light: RID, interpolated: bool) -> void: pass

  ## The light mask. See `LightOccluder2D` for more information on light masks.
  func canvas_light_set_item_cull_mask(light: RID, mask: int) -> void: pass

  ## The binary mask used to determine which layers this canvas light's shadows affects. See `LightOccluder2D` for more information on light masks.
  func canvas_light_set_item_shadow_cull_mask(light: RID, mask: int) -> void: pass

  ## The layer range that gets rendered with this light.
  func canvas_light_set_layer_range(light: RID, min_layer: int, max_layer: int) -> void: pass

  ## Sets the mode of the canvas light.
  func canvas_light_set_mode(light: RID, mode: int) -> void: pass

  ## Sets the color of the canvas light's shadow.
  func canvas_light_set_shadow_color(light: RID, color: Color) -> void: pass

  ## Enables or disables the canvas light's shadow.
  func canvas_light_set_shadow_enabled(light: RID, enabled: bool) -> void: pass

  ## Sets the canvas light's shadow's filter.
  func canvas_light_set_shadow_filter(light: RID, filter: int) -> void: pass

  ## Smoothens the shadow. The lower, the smoother.
  func canvas_light_set_shadow_smooth(light: RID, smooth: float) -> void: pass

  ## Sets the texture to be used by a `PointLight2D`. Equivalent to `PointLight2D.texture`.
  func canvas_light_set_texture(light: RID, texture: RID) -> void: pass

  ## Sets the offset of a `PointLight2D`'s texture. Equivalent to `PointLight2D.offset`.
  func canvas_light_set_texture_offset(light: RID, offset: Vector2) -> void: pass

  ## Sets the scale factor of a `PointLight2D`'s texture. Equivalent to `PointLight2D.texture_scale`.
  func canvas_light_set_texture_scale(light: RID, scale: float) -> void: pass

  ## Sets the canvas light's `Transform2D`.
  func canvas_light_set_transform(light: RID, transform: Transform2D) -> void: pass

  ## Sets the Z range of objects that will be affected by this light. Equivalent to `Light2D.range_z_min` and `Light2D.range_z_max`.
  func canvas_light_set_z_range(light: RID, min_z: int, max_z: int) -> void: pass

  ## Transforms both the current and previous stored transform for a canvas light.
  func canvas_light_transform_physics_interpolation(light: RID, transform: Transform2D) -> void: pass

  ## Creates a new light occluder polygon and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `canvas_occluder_polygon_*` RenderingServer functions.
  func canvas_occluder_polygon_create() -> RID: pass

  ## Sets an occluder polygon's cull mode.
  func canvas_occluder_polygon_set_cull_mode(occluder_polygon: RID, mode: int) -> void: pass

  ## Sets the shape of the occluder polygon.
  func canvas_occluder_polygon_set_shape(occluder_polygon: RID, shape: PackedVector2Array, closed: bool) -> void: pass

  ## If `disable` is `true`, makes 2D rendering ignore the canvas scale defined for each canvas layer. This affects `CanvasLayer`s with the `CanvasLayer.follow_viewport_enabled` property set to `true`.
  func canvas_set_disable_scale(disable: bool) -> void: pass

  ## A copy of the canvas item will be drawn with a local offset of the `mirroring`.
  func canvas_set_item_mirroring(canvas: RID, item: RID, mirroring: Vector2) -> void: pass

  ## A copy of the canvas item will be drawn with a local offset of the `repeat_size` by the number of times of the `repeat_times`. As the `repeat_times` increases, the copies will spread away from the origin texture.
  func canvas_set_item_repeat(item: RID, repeat_size: Vector2, repeat_times: int) -> void: pass

  ## Modulates all colors in the given canvas.
  func canvas_set_modulate(canvas: RID, color: Color) -> void: pass

  ## Sets the [member ProjectSettings.rendering/2d/shadow_atlas/size] to use for `Light2D` shadow rendering (in pixels). The value is rounded up to the nearest power of 2.
  func canvas_set_shadow_texture_size(size: int) -> void: pass

  ## Creates a canvas texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `canvas_texture_*` RenderingServer functions.
  func canvas_texture_create() -> RID: pass

  ## Sets the `channel`'s `texture` for the canvas texture specified by the `canvas_texture` RID. Equivalent to `CanvasTexture.diffuse_texture`, `CanvasTexture.normal_texture` and `CanvasTexture.specular_texture`.
  func canvas_texture_set_channel(canvas_texture: RID, channel: int, texture: RID) -> void: pass

  ## Sets the `base_color` and `shininess` to use for the canvas texture specified by the `canvas_texture` RID. Equivalent to `CanvasTexture.specular_color` and `CanvasTexture.specular_shininess`.
  func canvas_texture_set_shading_parameters(canvas_texture: RID, base_color: Color, shininess: float) -> void: pass

  ## Sets the texture `filter` mode to use for the canvas texture specified by the `canvas_texture` RID.
  func canvas_texture_set_texture_filter(canvas_texture: RID, filter: int) -> void: pass

  ## Sets the texture `repeat` mode to use for the canvas texture specified by the `canvas_texture` RID.
  func canvas_texture_set_texture_repeat(canvas_texture: RID, repeat: int) -> void: pass

  ## Creates a new compositor and adds it to the RenderingServer. It can be accessed with the RID that is returned.
  func compositor_create() -> RID: pass

  ## Creates a new rendering effect and adds it to the RenderingServer. It can be accessed with the RID that is returned.
  func compositor_effect_create() -> RID: pass

  ## Sets the callback type (`callback_type`) and callback method(`callback`) for this rendering effect.
  func compositor_effect_set_callback(effect: RID, callback_type: int, callback: Callable) -> void: pass

  ## Enables/disables this rendering effect.
  func compositor_effect_set_enabled(effect: RID, enabled: bool) -> void: pass

  ## Sets the flag (`flag`) for this rendering effect to `true` or `false` (`set`).
  func compositor_effect_set_flag(effect: RID, flag: int, set: bool) -> void: pass

  ## Sets the compositor effects for the specified compositor RID. `effects` should be an array containing RIDs created with `compositor_effect_create`.
  func compositor_set_compositor_effects(compositor: RID, effects: RID[]) -> void: pass

  ## Creates a RenderingDevice that can be used to do draw and compute operations on a separate thread. Cannot draw to the screen nor share data with the global RenderingDevice.
  func create_local_rendering_device() -> RenderingDevice: pass

  ## Returns the bounding rectangle for a canvas item in local space, as calculated by the renderer. This bound is used internally for culling.
  func debug_canvas_item_get_rect(item: RID) -> Rect2: pass

  ## Creates a decal and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `decal_*` RenderingServer functions.
  func decal_create() -> RID: pass

  ## Sets the `albedo_mix` in the decal specified by the `decal` RID. Equivalent to `Decal.albedo_mix`.
  func decal_set_albedo_mix(decal: RID, albedo_mix: float) -> void: pass

  ## Sets the cull `mask` in the decal specified by the `decal` RID. Equivalent to `Decal.cull_mask`.
  func decal_set_cull_mask(decal: RID, mask: int) -> void: pass

  ## Sets the distance fade parameters in the decal specified by the `decal` RID. Equivalent to `Decal.distance_fade_enabled`, `Decal.distance_fade_begin` and `Decal.distance_fade_length`.
  func decal_set_distance_fade(decal: RID, enabled: bool, begin: float, length: float) -> void: pass

  ## Sets the emission `energy` in the decal specified by the `decal` RID. Equivalent to `Decal.emission_energy`.
  func decal_set_emission_energy(decal: RID, energy: float) -> void: pass

  ## Sets the upper fade (`above`) and lower fade (`below`) in the decal specified by the `decal` RID. Equivalent to `Decal.upper_fade` and `Decal.lower_fade`.
  func decal_set_fade(decal: RID, above: float, below: float) -> void: pass

  ## Sets the color multiplier in the decal specified by the `decal` RID to `color`. Equivalent to `Decal.modulate`.
  func decal_set_modulate(decal: RID, color: Color) -> void: pass

  ## Sets the normal `fade` in the decal specified by the `decal` RID. Equivalent to `Decal.normal_fade`.
  func decal_set_normal_fade(decal: RID, fade: float) -> void: pass

  ## Sets the `size` of the decal specified by the `decal` RID. Equivalent to `Decal.size`.
  func decal_set_size(decal: RID, size: Vector3) -> void: pass

  ## Sets the `texture` in the given texture `type` slot for the specified decal. Equivalent to `Decal.set_texture`.
  func decal_set_texture(decal: RID, type: int, texture: RID) -> void: pass

  ## Sets the texture `filter` mode to use when rendering decals. This parameter is global and cannot be set on a per-decal basis.
  func decals_set_filter(filter: int) -> void: pass

  ## Creates a directional light and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID can be used in most `light_*` RenderingServer functions.
  func directional_light_create() -> RID: pass

  ## Sets the `size` of the directional light shadows in 3D. See also [member ProjectSettings.rendering/lights_and_shadows/directional_shadow/size]. This parameter is global and cannot be set on a per-viewport basis.
  func directional_shadow_atlas_set_size(size: int, is_16bits: bool) -> void: pass

  ## Sets the filter `quality` for directional light shadows in 3D. See also [member ProjectSettings.rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality]. This parameter is global and cannot be set on a per-viewport basis.
  func directional_soft_shadow_filter_set_quality(quality: int) -> void: pass

  ## Generates and returns an `Image` containing the radiance map for the specified `environment` RID's sky. This supports built-in sky material and custom sky shaders. If `bake_irradiance` is `true`, the irradiance map is saved instead of the radiance map. The radiance map is used to render reflected light, while the irradiance map is used to render ambient light. See also `sky_bake_panorama`.
  func environment_bake_panorama(environment: RID, bake_irradiance: bool, size: Vector2i) -> Image: pass

  ## Creates an environment and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `environment_*` RenderingServer functions.
  func environment_create() -> RID: pass

  ## If `enable` is `true`, enables bicubic upscaling for glow which improves quality at the cost of performance. Equivalent to [member ProjectSettings.rendering/environment/glow/upscale_mode].
  func environment_glow_set_use_bicubic_upscale(enable: bool) -> void: pass

  ## Sets the values to be used with the "adjustments" post-process effect. See `Environment` for more details.
  func environment_set_adjustment(env: RID, enable: bool, brightness: float, contrast: float, saturation: float, use_1d_color_correction: bool, color_correction: RID) -> void: pass

  ## Sets the values to be used for ambient light rendering. See `Environment` for more details.
  func environment_set_ambient_light(env: RID, color: Color, ambient: int = 0, energy: float = 1.0, sky_contribution: float = 0.0, reflection_source: int = 0) -> void: pass

  ## Sets the environment's background mode. Equivalent to `Environment.background_mode`.
  func environment_set_background(env: RID, bg: int) -> void: pass

  ## Color displayed for clear areas of the scene. Only effective if using the `ENV_BG_COLOR` background mode.
  func environment_set_bg_color(env: RID, color: Color) -> void: pass

  ## Sets the intensity of the background color.
  func environment_set_bg_energy(env: RID, multiplier: float, exposure_value: float) -> void: pass

  ## Sets the camera ID to be used as environment background.
  func environment_set_camera_id(env: RID, id: int) -> void: pass

  ## Sets the maximum layer to use if using Canvas background mode.
  func environment_set_canvas_max_layer(env: RID, max_layer: int) -> void: pass

  ## Configures fog for the specified environment RID. See `fog_*` properties in `Environment` for more information.
  func environment_set_fog(env: RID, enable: bool, light_color: Color, light_energy: float, sun_scatter: float, density: float, height: float, height_density: float, aerial_perspective: float, sky_affect: float, fog_mode: int = 0) -> void: pass

  ## Configures fog depth for the specified environment RID. Only has an effect when the fog mode of the environment is `ENV_FOG_MODE_DEPTH`. See `fog_depth_*` properties in `Environment` for more information.
  func environment_set_fog_depth(env: RID, curve: float, begin: float, end: float) -> void: pass

  ## Configures glow for the specified environment RID. See `glow_*` properties in `Environment` for more information.
  func environment_set_glow(env: RID, enable: bool, levels: PackedFloat32Array, intensity: float, strength: float, mix: float, bloom_threshold: float, blend_mode: int, hdr_bleed_threshold: float, hdr_bleed_scale: float, hdr_luminance_cap: float, glow_map_strength: float, glow_map: RID) -> void: pass

  ## Configures signed distance field global illumination for the specified environment RID. See `sdfgi_*` properties in `Environment` for more information.
  func environment_set_sdfgi(env: RID, enable: bool, cascades: int, min_cell_size: float, y_scale: int, use_occlusion: bool, bounce_feedback: float, read_sky: bool, energy: float, normal_bias: float, probe_bias: float) -> void: pass

  ## Sets the number of frames to use for converging signed distance field global illumination. Equivalent to [member ProjectSettings.rendering/global_illumination/sdfgi/frames_to_converge].
  func environment_set_sdfgi_frames_to_converge(frames: int) -> void: pass

  ## Sets the update speed for dynamic lights' indirect lighting when computing signed distance field global illumination. Equivalent to [member ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights].
  func environment_set_sdfgi_frames_to_update_light(frames: int) -> void: pass

  ## Sets the number of rays to throw per frame when computing signed distance field global illumination. Equivalent to [member ProjectSettings.rendering/global_illumination/sdfgi/probe_ray_count].
  func environment_set_sdfgi_ray_count(ray_count: int) -> void: pass

  ## Sets the `Sky` to be used as the environment's background when using BGMode sky. Equivalent to `Environment.sky`.
  func environment_set_sky(env: RID, sky: RID) -> void: pass

  ## Sets a custom field of view for the background `Sky`. Equivalent to `Environment.sky_custom_fov`.
  func environment_set_sky_custom_fov(env: RID, scale: float) -> void: pass

  ## Sets the rotation of the background `Sky` expressed as a `Basis`. Equivalent to `Environment.sky_rotation`, where the rotation vector is used to construct the `Basis`.
  func environment_set_sky_orientation(env: RID, orientation: Basis) -> void: pass

  ## Sets the variables to be used with the screen-space ambient occlusion (SSAO) post-process effect. See `Environment` for more details.
  func environment_set_ssao(env: RID, enable: bool, radius: float, intensity: float, power: float, detail: float, horizon: float, sharpness: float, light_affect: float, ao_channel_affect: float) -> void: pass

  ## Sets the quality level of the screen-space ambient occlusion (SSAO) post-process effect. See `Environment` for more details.
  func environment_set_ssao_quality(quality: int, half_size: bool, adaptive_target: float, blur_passes: int, fadeout_from: float, fadeout_to: float) -> void: pass

  ## Sets the quality level of the screen-space indirect lighting (SSIL) post-process effect. See `Environment` for more details.
  func environment_set_ssil_quality(quality: int, half_size: bool, adaptive_target: float, blur_passes: int, fadeout_from: float, fadeout_to: float) -> void: pass

  ## Sets the variables to be used with the screen-space reflections (SSR) post-process effect. See `Environment` for more details.
  func environment_set_ssr(env: RID, enable: bool, max_steps: int, fade_in: float, fade_out: float, depth_tolerance: float) -> void: pass

  ## Sets whether screen-space reflections will be rendered at full or half size. Half size is faster, but may look pixelated or cause flickering.
  func environment_set_ssr_half_size(half_size: bool) -> void: pass
  ## Engine callback for environment set ssr roughness quality in `RenderingServer`. Implement this hook in the backend to respond to the engine request.
  func environment_set_ssr_roughness_quality(quality: int) -> void: pass

  ## Sets the variables to be used with the "tonemap" post-process effect. See `Environment` for more details.
  func environment_set_tonemap(env: RID, tone_mapper: int, exposure: float, white: float) -> void: pass

  ## See `Environment.tonemap_agx_contrast` for more details.
  func environment_set_tonemap_agx_contrast(env: RID, agx_contrast: float) -> void: pass

  ## Sets the variables to be used with the volumetric fog post-process effect. See `Environment` for more details.
  func environment_set_volumetric_fog(env: RID, enable: bool, density: float, albedo: Color, emission: Color, emission_energy: float, anisotropy: float, length: float, detail_spread: float, gi_inject: float, temporal_reprojection: bool, temporal_reprojection_amount: float, ambient_inject: float, sky_affect: float) -> void: pass

  ## Enables filtering of the volumetric fog scattering buffer. This results in much smoother volumes with very few under-sampling artifacts.
  func environment_set_volumetric_fog_filter_active(active: bool) -> void: pass

  ## Sets the resolution of the volumetric fog's froxel buffer. `size` is modified by the screen's aspect ratio and then used to set the width and height of the buffer. While `depth` is directly used to set the depth of the buffer.
  func environment_set_volumetric_fog_volume_size(size: int, depth: int) -> void: pass

  ## Creates a new fog volume and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `fog_volume_*` RenderingServer functions.
  func fog_volume_create() -> RID: pass

  ## Sets the `Material` of the fog volume. Can be either a `FogMaterial` or a custom `ShaderMaterial`.
  func fog_volume_set_material(fog_volume: RID, material: RID) -> void: pass

  ## Sets the shape of the fog volume to either `RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID`, `RenderingServer.FOG_VOLUME_SHAPE_CONE`, `RenderingServer.FOG_VOLUME_SHAPE_CYLINDER`, `RenderingServer.FOG_VOLUME_SHAPE_BOX` or `RenderingServer.FOG_VOLUME_SHAPE_WORLD`.
  func fog_volume_set_shape(fog_volume: RID, shape: int) -> void: pass

  ## Sets the size of the fog volume when shape is `RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID`, `RenderingServer.FOG_VOLUME_SHAPE_CONE`, `RenderingServer.FOG_VOLUME_SHAPE_CYLINDER` or `RenderingServer.FOG_VOLUME_SHAPE_BOX`.
  func fog_volume_set_size(fog_volume: RID, size: Vector3) -> void: pass

  ## Forces redrawing of all viewports at once. Must be called from the main thread.
  func force_draw(swap_buffers: bool = true, frame_step: float = 0.0) -> void: pass

  ## Forces a synchronization between the CPU and GPU, which may be required in certain cases. Only call this when needed, as CPU-GPU synchronization has a performance cost.
  func force_sync() -> void: pass

  ## Tries to free an object in the RenderingServer. To avoid memory leaks, this should be called after using an object as memory management does not occur automatically when using RenderingServer directly.
  func free_rid(rid: RID) -> void: pass

  ## Returns the name of the current rendering driver. This can be `vulkan`, `d3d12`, `metal`, `opengl3`, `opengl3_es`, or `opengl3_angle`. See also `get_current_rendering_method`.
  func get_current_rendering_driver_name() -> String: pass

  ## Returns the name of the current rendering method. This can be `forward_plus`, `mobile`, or `gl_compatibility`. See also `get_current_rendering_driver_name`.
  func get_current_rendering_method() -> String: pass

  ## Returns the default clear color which is used when a specific clear color has not been selected. See also `set_default_clear_color`.
  func get_default_clear_color() -> Color: pass

  ## Returns the time taken to setup rendering on the CPU in milliseconds. This value is shared across all viewports and does not require `viewport_set_measure_render_time` to be enabled on a viewport to be queried. See also `viewport_get_measured_render_time_cpu`.
  func get_frame_setup_time_cpu() -> float: pass

  ## Returns the global RenderingDevice.
  func get_rendering_device() -> RenderingDevice: pass

  ## Returns a statistic about the rendering engine which can be used for performance profiling. See also `viewport_get_render_info`, which returns information specific to a viewport.
  func get_rendering_info(info: int) -> int: pass

  ## Returns the parameters of a shader.
  func get_shader_parameter_list(shader: RID) -> Dictionary[]: pass

  ## Returns the RID of the test cube. This mesh will be created and returned on the first call to `get_test_cube`, then it will be cached for subsequent calls. See also `make_sphere_mesh`.
  func get_test_cube() -> RID: pass

  ## Returns the RID of a 256×256 texture with a testing pattern on it (in `Image.FORMAT_RGB8` format). This texture will be created and returned on the first call to `get_test_texture`, then it will be cached for subsequent calls. See also `get_white_texture`.
  func get_test_texture() -> RID: pass

  ## Returns the version of the graphics video adapter currently in use (e.g. "1.2.189" for Vulkan, "3.3.0 NVIDIA 510.60.02" for OpenGL). This version may be different from the actual latest version supported by the hardware, as Godot may not always request the latest version. See also `OS.get_video_adapter_driver_info`.
  func get_video_adapter_api_version() -> String: pass

  ## Returns the name of the video adapter (e.g. "GeForce GTX 1080/PCIe/SSE2").
  func get_video_adapter_name() -> String: pass

  ## Returns the type of the video adapter. Since dedicated graphics cards from a given generation will usually be significantly faster than integrated graphics made in the same generation, the device type can be used as a basis for automatic graphics settings adjustment. However, this is not always true, so make sure to provide users with a way to manually override graphics settings.
  func get_video_adapter_type() -> int: pass

  ## Returns the vendor of the video adapter (e.g. "NVIDIA Corporation").
  func get_video_adapter_vendor() -> String: pass

  ## Returns the ID of a 4×4 white texture (in `Image.FORMAT_RGB8` format). This texture will be created and returned on the first call to `get_white_texture`, then it will be cached for subsequent calls. See also `get_test_texture`.
  func get_white_texture() -> RID: pass

  ## If `half_resolution` is `true`, renders `VoxelGI` and SDFGI (`Environment.sdfgi_enabled`) buffers at halved resolution on each axis (e.g. 960×540 when the viewport size is 1920×1080). This improves performance significantly when VoxelGI or SDFGI is enabled, at the cost of artifacts that may be visible on polygon edges. The loss in quality becomes less noticeable as the viewport resolution increases. `LightmapGI` rendering is not affected by this setting. Equivalent to [member ProjectSettings.rendering/global_illumination/gi/use_half_resolution].
  func gi_set_use_half_resolution(half_resolution: bool) -> void: pass

  ## Creates a new global shader uniform.
  func global_shader_parameter_add(name: StringName, type: int, default_value: Variant) -> void: pass

  ## Returns the value of the global shader uniform specified by `name`.
  func global_shader_parameter_get(name: StringName) -> Variant: pass

  ## Returns the list of global shader uniform names.
  func global_shader_parameter_get_list() -> StringName[]: pass

  ## Returns the type associated to the global shader uniform specified by `name`.
  func global_shader_parameter_get_type(name: StringName) -> int: pass

  ## Removes the global shader uniform specified by `name`.
  func global_shader_parameter_remove(name: StringName) -> void: pass

  ## Sets the global shader uniform `name` to `value`.
  func global_shader_parameter_set(name: StringName, value: Variant) -> void: pass

  ## Overrides the global shader uniform `name` with `value`. Equivalent to the `ShaderGlobalsOverride` node.
  func global_shader_parameter_set_override(name: StringName, value: Variant) -> void: pass

  ## Returns `true` if changes have been made to the RenderingServer's data. `force_draw` is usually called if this happens.
  func has_changed() -> bool: pass

  ## This method does nothing and always returns `false`.
  func has_feature(feature: int) -> bool: pass

  ## Returns `true` if the OS supports a certain `feature`. Features might be `s3tc`, `rgtc`, `bptc`, `etc`, `etc2`, `astc`, and `astc_hdr`.
  func has_os_feature(feature: String) -> bool: pass

  ## Attaches a unique Object ID to instance. Object ID must be attached to instance for proper culling with `instances_cull_aabb`, `instances_cull_convex`, and `instances_cull_ray`.
  func instance_attach_object_instance_id(instance: RID, id: int) -> void: pass

  ## Attaches a skeleton to an instance. Removes the previous skeleton from the instance.
  func instance_attach_skeleton(instance: RID, skeleton: RID) -> void: pass

  ## Creates a visual instance and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `instance_*` RenderingServer functions.
  func instance_create() -> RID: pass

  ## Creates a visual instance, adds it to the RenderingServer, and sets both base and scenario. It can be accessed with the RID that is returned. This RID will be used in all `instance_*` RenderingServer functions.
  func instance_create2(base: RID, scenario: RID) -> RID: pass

  ## Returns the value of the per-instance shader uniform from the specified 3D geometry instance. Equivalent to `GeometryInstance3D.get_instance_shader_parameter`.
  func instance_geometry_get_shader_parameter(instance: RID, parameter: StringName) -> Variant: pass

  ## Returns the default value of the per-instance shader uniform from the specified 3D geometry instance. Equivalent to `GeometryInstance3D.get_instance_shader_parameter`.
  func instance_geometry_get_shader_parameter_default_value(instance: RID, parameter: StringName) -> Variant: pass

  ## Returns a dictionary of per-instance shader uniform names of the per-instance shader uniform from the specified 3D geometry instance. The returned dictionary is in PropertyInfo format, with the keys `name`, `class_name`, `type`, `hint`, `hint_string` and `usage`. Equivalent to `GeometryInstance3D.get_instance_shader_parameter`.
  func instance_geometry_get_shader_parameter_list(instance: RID) -> Dictionary[]: pass

  ## Sets the shadow casting setting. Equivalent to `GeometryInstance3D.cast_shadow`.
  func instance_geometry_set_cast_shadows_setting(instance: RID, shadow_casting_setting: int) -> void: pass

  ## Sets the `flag` for a given `instance` to `enabled`.
  func instance_geometry_set_flag(instance: RID, flag: int, enabled: bool) -> void: pass

  ## Sets the lightmap GI instance to use for the specified 3D geometry instance. The lightmap UV scale for the specified instance (equivalent to `GeometryInstance3D.gi_lightmap_scale`) and lightmap atlas slice must also be specified.
  func instance_geometry_set_lightmap(instance: RID, lightmap: RID, lightmap_uv_scale: Rect2, lightmap_slice: int) -> void: pass

  ## Sets the level of detail bias to use when rendering the specified 3D geometry instance. Higher values result in higher detail from further away. Equivalent to `GeometryInstance3D.lod_bias`.
  func instance_geometry_set_lod_bias(instance: RID, lod_bias: float) -> void: pass

  ## Sets a material that will be rendered for all surfaces on top of active materials for the mesh associated with this instance. Equivalent to `GeometryInstance3D.material_overlay`.
  func instance_geometry_set_material_overlay(instance: RID, material: RID) -> void: pass

  ## Sets a material that will override the material for all surfaces on the mesh associated with this instance. Equivalent to `GeometryInstance3D.material_override`.
  func instance_geometry_set_material_override(instance: RID, material: RID) -> void: pass

  ## Sets the per-instance shader uniform on the specified 3D geometry instance. Equivalent to `GeometryInstance3D.set_instance_shader_parameter`.
  func instance_geometry_set_shader_parameter(instance: RID, parameter: StringName, value: Variant) -> void: pass

  ## Sets the transparency for the given geometry instance. Equivalent to `GeometryInstance3D.transparency`.
  func instance_geometry_set_transparency(instance: RID, transparency: float) -> void: pass

  ## Sets the visibility range values for the given geometry instance. Equivalent to `GeometryInstance3D.visibility_range_begin` and related properties.
  func instance_geometry_set_visibility_range(instance: RID, min: float, max: float, min_margin: float, max_margin: float, fade_mode: int) -> void: pass

  ## Sets the base of the instance. A base can be any of the 3D objects that are created in the RenderingServer that can be displayed. For example, any of the light types, mesh, multimesh, particle system, reflection probe, decal, lightmap, voxel GI and visibility notifiers are all types that can be set as the base of an instance in order to be displayed in the scenario.
  func instance_set_base(instance: RID, base: RID) -> void: pass

  ## Sets the weight for a given blend shape associated with this instance.
  func instance_set_blend_shape_weight(instance: RID, shape: int, weight: float) -> void: pass

  ## Sets a custom AABB to use when culling objects from the view frustum. Equivalent to setting `GeometryInstance3D.custom_aabb`.
  func instance_set_custom_aabb(instance: RID, aabb: AABB) -> void: pass

  ## Sets a margin to increase the size of the AABB when culling objects from the view frustum. This allows you to avoid culling objects that fall outside the view frustum. Equivalent to `GeometryInstance3D.extra_cull_margin`.
  func instance_set_extra_visibility_margin(instance: RID, margin: float) -> void: pass

  ## If `true`, ignores all culling on the specified 3D geometry instance, including frustum culling, occlusion culling, and layer culling. This is not the same as `GeometryInstance3D.ignore_occlusion_culling`, which only ignores occlusion culling but leaves frustum and layer culling intact.
  func instance_set_ignore_culling(instance: RID, enabled: bool) -> void: pass

  ## Sets the render layers that this instance will be drawn to. Equivalent to `VisualInstance3D.layers`.
  func instance_set_layer_mask(instance: RID, mask: int) -> void: pass

  ## Sets the sorting offset and switches between using the bounding box or instance origin for depth sorting.
  func instance_set_pivot_data(instance: RID, sorting_offset: float, use_aabb_center: bool) -> void: pass

  ## Sets the scenario that the instance is in. The scenario is the 3D world that the objects will be displayed in.
  func instance_set_scenario(instance: RID, scenario: RID) -> void: pass

  ## Sets the override material of a specific surface. Equivalent to `MeshInstance3D.set_surface_override_material`.
  func instance_set_surface_override_material(instance: RID, surface: int, material: RID) -> void: pass

  ## Sets the world space transform of the instance. Equivalent to `Node3D.global_transform`.
  func instance_set_transform(instance: RID, transform: Transform3D) -> void: pass

  ## Sets the visibility parent for the given instance. Equivalent to `Node3D.visibility_parent`.
  func instance_set_visibility_parent(instance: RID, parent: RID) -> void: pass

  ## Sets whether an instance is drawn or not. Equivalent to `Node3D.visible`.
  func instance_set_visible(instance: RID, visible: bool) -> void: pass

  ## Resets motion vectors and other interpolated values. Use this after teleporting a mesh from one position to another to avoid ghosting artifacts.
  func instance_teleport(instance: RID) -> void: pass

  ## Returns an array of object IDs intersecting with the provided AABB. Only 3D nodes that inherit from `VisualInstance3D` are considered, such as `MeshInstance3D` or `DirectionalLight3D`. Use [method @GlobalScope.instance_from_id] to obtain the actual nodes. A scenario RID must be provided, which is available in the `World3D` you want to query. This forces an update for all resources queued to update.
  func instances_cull_aabb(aabb: AABB, scenario: RID = RID()) -> PackedInt64Array: pass

  ## Returns an array of object IDs intersecting with the provided convex shape. Only 3D nodes that inherit from `VisualInstance3D` are considered, such as `MeshInstance3D` or `DirectionalLight3D`. Use [method @GlobalScope.instance_from_id] to obtain the actual nodes. A scenario RID must be provided, which is available in the `World3D` you want to query. This forces an update for all resources queued to update.
  func instances_cull_convex(convex: Plane[], scenario: RID = RID()) -> PackedInt64Array: pass

  ## Returns an array of object IDs intersecting with the provided 3D ray. Only 3D nodes that inherit from `VisualInstance3D` are considered, such as `MeshInstance3D` or `DirectionalLight3D`. Use [method @GlobalScope.instance_from_id] to obtain the actual nodes. A scenario RID must be provided, which is available in the `World3D` you want to query. This forces an update for all resources queued to update.
  func instances_cull_ray(from: Vector3, to: Vector3, scenario: RID = RID()) -> PackedInt64Array: pass

  ## Returns `true` if our code is currently executing on the rendering thread.
  func is_on_render_thread() -> bool: pass

  ## Defines whether the energy of an `AreaLight3D` is normalized (divided) by its area. If set to `true`, changing the size does not affect the total energy output. Equivalent to `AreaLight3D.area_normalize_energy`.
  func light_area_set_normalize_energy(light: RID, enable: bool) -> void: pass

  ## Sets the extents (width and height) in meters for this area light. Equivalent to `AreaLight3D.area_size`.
  func light_area_set_size(light: RID, size: Vector2) -> void: pass

  ## If `true`, this directional light will blend between shadow map splits resulting in a smoother transition between them. Equivalent to `DirectionalLight3D.directional_shadow_blend_splits`.
  func light_directional_set_blend_splits(light: RID, enable: bool) -> void: pass

  ## Sets the shadow mode for this directional light. Equivalent to `DirectionalLight3D.directional_shadow_mode`.
  func light_directional_set_shadow_mode(light: RID, mode: int) -> void: pass

  ## If `true`, this light will not be used for anything except sky shaders. Use this for lights that impact your sky shader that you may want to hide from affecting the rest of the scene. For example, you may want to enable this when the sun in your sky shader falls below the horizon.
  func light_directional_set_sky_mode(light: RID, mode: int) -> void: pass

  ## Sets whether to use a dual paraboloid or a cubemap for the shadow map. Dual paraboloid is faster but may suffer from artifacts. Equivalent to `OmniLight3D.omni_shadow_mode`.
  func light_omni_set_shadow_mode(light: RID, mode: int) -> void: pass

  ## Sets the texture filter mode to use when rendering light projectors. This parameter is global and cannot be set on a per-light basis.
  func light_projectors_set_filter(filter: int) -> void: pass

  ## If `true`, allows screen-space contact shadows for this light. Only used when [member ProjectSettings.rendering/lights_and_shadows/contact_shadow/enabled] is enabled. Equivalent to `Light3D.shadow_contact_shadows_allow`.
  func light_set_allow_contact_shadows(light: RID, enable: bool) -> void: pass

  ## Sets the bake mode to use for the specified 3D light. Equivalent to `Light3D.light_bake_mode`.
  func light_set_bake_mode(light: RID, bake_mode: int) -> void: pass

  ## Sets the color of the light. Equivalent to `Light3D.light_color`.
  func light_set_color(light: RID, color: Color) -> void: pass

  ## Sets the cull mask for this 3D light. Lights only affect objects in the selected layers. Equivalent to `Light3D.light_cull_mask`.
  func light_set_cull_mask(light: RID, mask: int) -> void: pass

  ## Sets the distance fade for this 3D light. This acts as a form of level of detail (LOD) and can be used to improve performance. Equivalent to `Light3D.distance_fade_enabled`, `Light3D.distance_fade_begin`, `Light3D.distance_fade_shadow`, and `Light3D.distance_fade_length`.
  func light_set_distance_fade(decal: RID, enabled: bool, begin: float, shadow: float, length: float) -> void: pass

  ## Sets the maximum SDFGI cascade in which the 3D light's indirect lighting is rendered. Higher values allow the light to be rendered in SDFGI further away from the camera.
  func light_set_max_sdfgi_cascade(light: RID, cascade: int) -> void: pass

  ## If `true`, the 3D light will subtract light instead of adding light. Equivalent to `Light3D.light_negative`.
  func light_set_negative(light: RID, enable: bool) -> void: pass

  ## Sets the specified 3D light parameter. Equivalent to `Light3D.set_param`.
  func light_set_param(light: RID, param: int, value: float) -> void: pass

  ## Sets the projector texture to use for the specified 3D light. Equivalent to `Light3D.light_projector`.
  func light_set_projector(light: RID, texture: RID) -> void: pass

  ## If `true`, reverses the backface culling of the mesh. This can be useful when you have a flat mesh that has a light behind it. If you need to cast a shadow on both sides of the mesh, set the mesh to use double-sided shadows with `instance_geometry_set_cast_shadows_setting`. Equivalent to `Light3D.shadow_reverse_cull_face`.
  func light_set_reverse_cull_face_mode(light: RID, enabled: bool) -> void: pass

  ## If `true`, light will cast shadows. Equivalent to `Light3D.shadow_enabled`.
  func light_set_shadow(light: RID, enabled: bool) -> void: pass

  ## Sets the shadow caster mask for this 3D light. Shadows will only be cast using objects in the selected layers. Equivalent to `Light3D.shadow_caster_mask`.
  func light_set_shadow_caster_mask(light: RID, mask: int) -> void: pass

  ## Creates a new lightmap global illumination instance and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `lightmap_*` RenderingServer functions.
  func lightmap_create() -> RID: pass

  ## Returns the BSP tree data used for accelerating probe lookups. The BSP data is structured as a series of six signed 32-bit values per BSP node in this order: `float plane_x`, `float plane_y`, `float plane_z`, `float plane_distance`, `int32_t over`, `int32_t under`. An empty leaf is denoted by the value `-2147483648` (the minimum 32-bit signed integer). See also `lightmap_set_probe_capture_data`.
  func lightmap_get_probe_capture_bsp_tree(lightmap: RID) -> PackedInt32Array: pass

  ## Returns the local space positions of each lightmap probe capture point. Keep in mind the lightmap instance may have a non-zero transform, which will affect the position of the probe capture points. See also `lightmap_set_probe_capture_data`.
  func lightmap_get_probe_capture_points(lightmap: RID) -> PackedVector3Array: pass

  ## Returns the L0, L1, and L2 [url=https://en.wikipedia.org/wiki/Spherical_harmonics]spherical harmonics[/url] data for each lightmap probe capture point. This is specified as 9 `Color` values per probe, which means the size of the returned data is always 9 times the number of probe points. See also `lightmap_set_probe_capture_data`.
  func lightmap_get_probe_capture_sh(lightmap: RID) -> PackedColorArray: pass

  ## Returns the tetrahedralization data used for interpolating between lightmap probe capture points. Each tetrahedron is specified as a series of 4 numbers, each being an index into the probe capture points array returned by `lightmap_get_probe_capture_points`. See also `lightmap_set_probe_capture_data`.
  func lightmap_get_probe_capture_tetrahedra(lightmap: RID) -> PackedInt32Array: pass

  ## Used to inform the renderer what exposure normalization value was used while baking the lightmap. This value will be used and modulated at run time to ensure that the lightmap maintains a consistent level of exposure even if the scene-wide exposure normalization is changed at run time. For more information see `camera_attributes_set_exposure`.
  func lightmap_set_baked_exposure_normalization(lightmap: RID, baked_exposure: float) -> void: pass

  ## Sets the bounds that this lightmap instance should visually affect, both in terms of static lightmap baking and probe-based global illumination.
  func lightmap_set_probe_bounds(lightmap: RID, bounds: AABB) -> void: pass

  ## Sets the probe capture data for the given lightmap instance. See `lightmap_get_probe_capture_points`, `lightmap_get_probe_capture_sh`, `lightmap_get_probe_capture_tetrahedra`, and `lightmap_get_probe_capture_bsp_tree` for the expected data formats.
  func lightmap_set_probe_capture_data(lightmap: RID, points: PackedVector3Array, point_sh: PackedColorArray, tetrahedra: PackedInt32Array, bsp_tree: PackedInt32Array) -> void: pass

  ## The framerate-independent update speed when representing dynamic object lighting from `LightmapProbe`s. Higher values make dynamic object lighting update faster. Higher values can prevent fast-moving objects from having "outdated" indirect lighting displayed on them, at the cost of possible flickering when an object moves from a bright area to a shaded area. See also [member ProjectSettings.rendering/lightmapping/probe_capture/update_speed].
  func lightmap_set_probe_capture_update_speed(speed: float) -> void: pass

  ## Sets whether the lightmap instance should be considered as interior (when `interior` is `true`). If the lightmap is marked as interior, environment lighting is ignored when baking lightmaps.
  func lightmap_set_probe_interior(lightmap: RID, interior: bool) -> void: pass

  ## Set the textures on the given `lightmap` GI instance to the texture array pointed to by the `light` RID. If the lightmap texture was baked with `LightmapGI.directional` set to `true`, then `uses_sh` must also be `true`.
  func lightmap_set_textures(lightmap: RID, light: RID, uses_sh: bool) -> void: pass

  ## Toggles whether a bicubic filter should be used when lightmaps are sampled. This smoothens their appearance at a performance cost.
  func lightmaps_set_bicubic_filter(enable: bool) -> void: pass

  ## Returns a mesh of a sphere with the given number of horizontal subdivisions, vertical subdivisions and radius. See also `get_test_cube`.
  func make_sphere_mesh(latitudes: int, longitudes: int, radius: float) -> RID: pass

  ## Creates an empty material and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `material_*` RenderingServer functions.
  func material_create() -> RID: pass

  ## Returns the value of a certain material's parameter.
  func material_get_param(material: RID, parameter: StringName) -> Variant: pass

  ## Sets an object's next material.
  func material_set_next_pass(material: RID, next_material: RID) -> void: pass

  ## Sets a material's parameter.
  func material_set_param(material: RID, parameter: StringName, value: Variant) -> void: pass

  ## Sets a material's render priority.
  func material_set_render_priority(material: RID, priority: int) -> void: pass

  ## Sets a shader material's shader.
  func material_set_shader(shader_material: RID, shader: RID) -> void: pass

  ## When using the Mobile renderer, `material_set_use_debanding` can be used to enable or disable the debanding feature of 3D materials (`BaseMaterial3D` and `ShaderMaterial`).
  func material_set_use_debanding(enable: bool) -> void: pass

  ## Creates a new surface on the given `mesh`. Equivalent to `mesh_add_surface_from_arrays`, but takes a single `Dictionary` argument instead of separate arguments. The dictionary must follow this structure:
  func mesh_add_surface(mesh: RID, surface: Dictionary) -> void: pass

  ## Creates a new surface on the given `mesh`. `mesh_get_surface_count` will become the surface index for this new surface.
  func mesh_add_surface_from_arrays(mesh: RID, primitive: int, arrays: Array, blend_shapes: Array = [], lods: Dictionary = {}, compress_format: int = 0) -> void: pass

  ## Removes all surfaces from a mesh.
  func mesh_clear(mesh: RID) -> void: pass

  ## Creates a new mesh and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `mesh_*` RenderingServer functions.
  func mesh_create() -> RID: pass

  ## Creates a new mesh with predefined surfaces for it and adds the mesh to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `mesh_*` RenderingServer functions. This method is more efficient for creating meshes with multiple surfaces compared to creating an empty mesh with `mesh_create` and adding surfaces one by one with `mesh_add_surface`.
  func mesh_create_from_surfaces(surfaces: Dictionary[], blend_shape_count: int = 0) -> RID: pass

  ## Returns a mesh's blend shape count.
  func mesh_get_blend_shape_count(mesh: RID) -> int: pass

  ## Returns a mesh's blend shape mode.
  func mesh_get_blend_shape_mode(mesh: RID) -> int: pass

  ## Returns a mesh's custom aabb.
  func mesh_get_custom_aabb(mesh: RID) -> AABB: pass

  ## Returns a mesh's surface as a dictionary following the same structure as described in `mesh_add_surface`.
  func mesh_get_surface(mesh: RID, surface: int) -> Dictionary: pass

  ## Returns a mesh's number of surfaces.
  func mesh_get_surface_count(mesh: RID) -> int: pass

  ## Sets a mesh's blend shape mode.
  func mesh_set_blend_shape_mode(mesh: RID, mode: int) -> void: pass

  ## Sets a mesh's custom aabb.
  func mesh_set_custom_aabb(mesh: RID, aabb: AABB) -> void: pass

  ## Sets an optional second mesh which can be used for rendering shadows and the depth prepass. Can be used to increase performance by supplying a mesh with fused vertices and only vertex position data (without normals, UVs, colors, etc.).
  func mesh_set_shadow_mesh(mesh: RID, shadow_mesh: RID) -> void: pass

  ## Returns a mesh's surface's buffer arrays.
  func mesh_surface_get_arrays(mesh: RID, surface: int) -> Array: pass

  ## Returns the `RenderingDevice` `RID` handle of the attribute buffer of the given mesh surface (Color, UV, UV2, Custom0-3). The returned `RID` can be used like any other buffer on the `RenderingDevice`, so the surface attributes can be read or written from a compute shader without a CPU round-trip.
  func mesh_surface_get_attribute_buffer_rd_rid(mesh: RID, surface: int) -> RID: pass

  ## Returns a mesh's surface's arrays for blend shapes.
  func mesh_surface_get_blend_shape_arrays(mesh: RID, surface: int) -> Array[]: pass

  ## Returns the stride of the attribute buffer for a mesh with given `format`.
  func mesh_surface_get_format_attribute_stride(format: int, vertex_count: int) -> int: pass

  ## Returns the stride of the index buffer for a mesh with the given `format`.
  func mesh_surface_get_format_index_stride(format: int, vertex_count: int) -> int: pass

  ## Returns the stride of the combined normals and tangents for a mesh with given `format`. Note importantly that, while normals and tangents are in the vertex buffer with vertices, they are only interleaved with each other and so have a different stride than vertex positions.
  func mesh_surface_get_format_normal_tangent_stride(format: int, vertex_count: int) -> int: pass

  ## Returns the offset of a given attribute by `array_index` in the start of its respective buffer.
  func mesh_surface_get_format_offset(format: int, vertex_count: int, array_index: int) -> int: pass

  ## Returns the stride of the skin buffer for a mesh with given `format`.
  func mesh_surface_get_format_skin_stride(format: int, vertex_count: int) -> int: pass

  ## Returns the stride of the vertex positions for a mesh with given `format`. Note importantly that vertex positions are stored consecutively and are not interleaved with the other attributes in the vertex buffer (normals and tangents).
  func mesh_surface_get_format_vertex_stride(format: int, vertex_count: int) -> int: pass

  ## Returns the `RenderingDevice` `RID` handle of the index buffer of the given mesh surface. The returned `RID` can be used like any other buffer on the `RenderingDevice`, so the indices can be read or written from a compute shader without a CPU round-trip.
  func mesh_surface_get_index_buffer_rd_rid(mesh: RID, surface: int) -> RID: pass

  ## Returns a mesh's surface's material.
  func mesh_surface_get_material(mesh: RID, surface: int) -> RID: pass

  ## Returns the `RenderingDevice` `RID` handle of the skin buffer of the given mesh surface (Bones, Weights). The returned `RID` can be used like any other buffer on the `RenderingDevice`, so the skin data can be read or written from a compute shader without a CPU round-trip.
  func mesh_surface_get_skin_buffer_rd_rid(mesh: RID, surface: int) -> RID: pass

  ## Returns the `RenderingDevice` `RID` handle of the vertex buffer of the given mesh surface (Vertex, Normal, Tangent). The returned `RID` can be used like any other buffer on the `RenderingDevice`, so the surface vertices can be read or written from a compute shader without a CPU round-trip. This is the `Mesh` equivalent of `multimesh_get_buffer_rd_rid` and is intended for GPU-driven mesh workflows (procedural meshes, ribbon trails, cloth, hair, grass) implemented from a `GDExtension`.
  func mesh_surface_get_vertex_buffer_rd_rid(mesh: RID, surface: int) -> RID: pass

  ## Removes the surface at the given index from the Mesh, shifting surfaces with higher index down by one.
  func mesh_surface_remove(mesh: RID, surface: int) -> void: pass

  ## Sets a mesh's surface's material.
  func mesh_surface_set_material(mesh: RID, surface: int, material: RID) -> void: pass

  ## Updates the attribute buffer of the mesh surface with the given `data`. The expected data per attribute is 8 or 12 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector2` or `Vector3` vertices. This value can be determined with `mesh_surface_get_format_attribute_stride` instead.
  func mesh_surface_update_attribute_region(mesh: RID, surface: int, offset: int, data: PackedByteArray) -> void: pass

  ## Updates the index buffer of the mesh surface with the given `data`. The expected data are 16 or 32-bit unsigned integers, which can be determined with `mesh_surface_get_format_index_stride`.
  func mesh_surface_update_index_region(mesh: RID, surface: int, offset: int, data: PackedByteArray) -> void: pass

  ## Updates the skin buffer of the mesh surface with the given `data`. The expected data per skin is 8 or 12 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector2` or `Vector3` vertices. This value can be determined with `mesh_surface_get_format_skin_stride` instead.
  func mesh_surface_update_skin_region(mesh: RID, surface: int, offset: int, data: PackedByteArray) -> void: pass

  ## Updates the vertex buffer of the mesh surface with the given `data`. The expected data per vertex is 8 or 12 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector2` or `Vector3` vertices. This value can be determined with `mesh_surface_get_format_vertex_stride` instead.
  func mesh_surface_update_vertex_region(mesh: RID, surface: int, offset: int, data: PackedByteArray) -> void: pass

  ## Sets up the multimesh using the specified data. The number of instances is set by `instances`. The format of the instance transforms is set by `transform_format`, which should be set according to whether the multimesh is meant to be rendered in 2D or 3D. If `color_format` is `true`, each instance will have a color associated with it. If `custom_data_format` is `true`, each instance will have a custom data vector associated with it. If `use_indirect` is `true`, an indirect command buffer will be created for this multimesh, allowing the instance count to be modified directly on the GPU. See also `multimesh_get_command_buffer_rd_rid`.
  func multimesh_allocate_data(multimesh: RID, instances: int, transform_format: int, color_format: bool = false, custom_data_format: bool = false, use_indirect: bool = false) -> void: pass

  ## Creates a new multimesh on the RenderingServer and returns an `RID` handle. This RID will be used in all `multimesh_*` RenderingServer functions.
  func multimesh_create() -> RID: pass

  ## Calculates and returns the axis-aligned bounding box that encloses all instances within the multimesh.
  func multimesh_get_aabb(multimesh: RID) -> AABB: pass

  ## Returns the MultiMesh data (such as instance transforms, colors, etc.). See `multimesh_set_buffer` for details on the returned data.
  func multimesh_get_buffer(multimesh: RID) -> PackedFloat32Array: pass

  ## Returns the `RenderingDevice` `RID` handle of the `MultiMesh`, which can be used as any other buffer on the Rendering Device.
  func multimesh_get_buffer_rd_rid(multimesh: RID) -> RID: pass

  ## Returns the `RenderingDevice` `RID` handle of the `MultiMesh` command buffer. This `RID` is only valid if `use_indirect` is set to `true` when allocating data through `multimesh_allocate_data`. It can be used to directly modify the instance count via buffer.
  func multimesh_get_command_buffer_rd_rid(multimesh: RID) -> RID: pass

  ## Returns the custom AABB defined for this MultiMesh resource.
  func multimesh_get_custom_aabb(multimesh: RID) -> AABB: pass

  ## Returns the number of instances allocated for this multimesh.
  func multimesh_get_instance_count(multimesh: RID) -> int: pass

  ## Returns the RID of the mesh that will be used in drawing this multimesh.
  func multimesh_get_mesh(multimesh: RID) -> RID: pass

  ## Returns the number of visible instances for this multimesh.
  func multimesh_get_visible_instances(multimesh: RID) -> int: pass

  ## Returns the color by which the specified instance will be modulated.
  func multimesh_instance_get_color(multimesh: RID, index: int) -> Color: pass

  ## Returns the custom data associated with the specified instance.
  func multimesh_instance_get_custom_data(multimesh: RID, index: int) -> Color: pass

  ## Returns the `Transform3D` of the specified instance.
  func multimesh_instance_get_transform(multimesh: RID, index: int) -> Transform3D: pass

  ## Returns the `Transform2D` of the specified instance. For use when the multimesh is set to use 2D transforms.
  func multimesh_instance_get_transform_2d(multimesh: RID, index: int) -> Transform2D: pass

  ## Prevents physics interpolation for the specified instance during the current physics tick.
  func multimesh_instance_reset_physics_interpolation(multimesh: RID, index: int) -> void: pass

  ## Sets the color by which this instance will be modulated. Equivalent to `MultiMesh.set_instance_color`.
  func multimesh_instance_set_color(multimesh: RID, index: int, color: Color) -> void: pass

  ## Sets the custom data for this instance. Custom data is passed as a `Color`, but is interpreted as a `vec4` in the shader. Equivalent to `MultiMesh.set_instance_custom_data`.
  func multimesh_instance_set_custom_data(multimesh: RID, index: int, custom_data: Color) -> void: pass

  ## Sets the `Transform3D` for this instance. Equivalent to `MultiMesh.set_instance_transform`.
  func multimesh_instance_set_transform(multimesh: RID, index: int, transform: Transform3D) -> void: pass

  ## Sets the `Transform2D` for this instance. For use when multimesh is used in 2D. Equivalent to `MultiMesh.set_instance_transform_2d`.
  func multimesh_instance_set_transform_2d(multimesh: RID, index: int, transform: Transform2D) -> void: pass

  ## Prevents physics interpolation for all instances during the current physics tick.
  func multimesh_instances_reset_physics_interpolation(multimesh: RID) -> void: pass

  ## Set the entire data to use for drawing the `multimesh` at once to `buffer` (such as instance transforms and colors). `buffer`'s size must match the number of instances multiplied by the per-instance data size (which depends on the enabled MultiMesh fields). Otherwise, an error message is printed and nothing is rendered. See also `multimesh_get_buffer`.
  func multimesh_set_buffer(multimesh: RID, buffer: PackedFloat32Array) -> void: pass

  ## Alternative version of `multimesh_set_buffer` for use with physics interpolation.
  func multimesh_set_buffer_interpolated(multimesh: RID, buffer: PackedFloat32Array, buffer_previous: PackedFloat32Array) -> void: pass

  ## Sets the custom AABB for this MultiMesh resource.
  func multimesh_set_custom_aabb(multimesh: RID, aabb: AABB) -> void: pass

  ## Sets the mesh to be drawn by the multimesh. Equivalent to `MultiMesh.mesh`.
  func multimesh_set_mesh(multimesh: RID, mesh: RID) -> void: pass

  ## Turns on and off physics interpolation for this MultiMesh resource.
  func multimesh_set_physics_interpolated(multimesh: RID, interpolated: bool) -> void: pass

  ## Sets the physics interpolation quality for the `MultiMesh`.
  func multimesh_set_physics_interpolation_quality(multimesh: RID, quality: int) -> void: pass

  ## Sets the number of instances visible at a given time. If -1, all instances that have been allocated are drawn. Equivalent to `MultiMesh.visible_instance_count`.
  func multimesh_set_visible_instances(multimesh: RID, visible: int) -> void: pass

  ## Creates an occluder instance and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `occluder_*` RenderingServer functions.
  func occluder_create() -> RID: pass

  ## Sets the mesh data for the given occluder RID, which controls the shape of the occlusion culling that will be performed.
  func occluder_set_mesh(occluder: RID, vertices: PackedVector3Array, indices: PackedInt32Array) -> void: pass

  ## Creates a new omni light and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID can be used in most `light_*` RenderingServer functions.
  func omni_light_create() -> RID: pass

  ## Creates a new 3D GPU particle collision or attractor and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID can be used in most `particles_collision_*` RenderingServer functions.
  func particles_collision_create() -> RID: pass

  ## Requests an update for the 3D GPU particle collision heightfield. This may be automatically called by the 3D GPU particle collision heightfield depending on its `GPUParticlesCollisionHeightField3D.update_mode`.
  func particles_collision_height_field_update(particles_collision: RID) -> void: pass

  ## Sets the attenuation `curve` for the 3D GPU particles attractor specified by the `particles_collision` RID. Only used for attractors, not colliders. Equivalent to `GPUParticlesAttractor3D.attenuation`.
  func particles_collision_set_attractor_attenuation(particles_collision: RID, curve: float) -> void: pass

  ## Sets the directionality `amount` for the 3D GPU particles attractor specified by the `particles_collision` RID. Only used for attractors, not colliders. Equivalent to `GPUParticlesAttractor3D.directionality`.
  func particles_collision_set_attractor_directionality(particles_collision: RID, amount: float) -> void: pass

  ## Sets the `strength` for the 3D GPU particles attractor specified by the `particles_collision` RID. Only used for attractors, not colliders. Equivalent to `GPUParticlesAttractor3D.strength`.
  func particles_collision_set_attractor_strength(particles_collision: RID, strength: float) -> void: pass

  ## Sets the `extents` for the 3D GPU particles collision by the `particles_collision` RID. Equivalent to `GPUParticlesCollisionBox3D.size`, `GPUParticlesCollisionSDF3D.size`, `GPUParticlesCollisionHeightField3D.size`, `GPUParticlesAttractorBox3D.size` or `GPUParticlesAttractorVectorField3D.size` depending on the `particles_collision` type.
  func particles_collision_set_box_extents(particles_collision: RID, extents: Vector3) -> void: pass

  ## Sets the collision or attractor shape `type` for the 3D GPU particles collision or attractor specified by the `particles_collision` RID.
  func particles_collision_set_collision_type(particles_collision: RID, type: int) -> void: pass

  ## Sets the cull `mask` for the 3D GPU particles collision or attractor specified by the `particles_collision` RID. Equivalent to `GPUParticlesCollision3D.cull_mask` or `GPUParticlesAttractor3D.cull_mask` depending on the `particles_collision` type.
  func particles_collision_set_cull_mask(particles_collision: RID, mask: int) -> void: pass

  ## Sets the signed distance field `texture` for the 3D GPU particles collision specified by the `particles_collision` RID. Equivalent to `GPUParticlesCollisionSDF3D.texture` or `GPUParticlesAttractorVectorField3D.texture` depending on the `particles_collision` type.
  func particles_collision_set_field_texture(particles_collision: RID, texture: RID) -> void: pass

  ## Sets the heightfield `mask` for the 3D GPU particles heightfield collision specified by the `particles_collision` RID. Equivalent to `GPUParticlesCollisionHeightField3D.heightfield_mask`.
  func particles_collision_set_height_field_mask(particles_collision: RID, mask: int) -> void: pass

  ## Sets the heightmap `resolution` for the 3D GPU particles heightfield collision specified by the `particles_collision` RID. Equivalent to `GPUParticlesCollisionHeightField3D.resolution`.
  func particles_collision_set_height_field_resolution(particles_collision: RID, resolution: int) -> void: pass

  ## Sets the `radius` for the 3D GPU particles sphere collision or attractor specified by the `particles_collision` RID. Equivalent to `GPUParticlesCollisionSphere3D.radius` or `GPUParticlesAttractorSphere3D.radius` depending on the `particles_collision` type.
  func particles_collision_set_sphere_radius(particles_collision: RID, radius: float) -> void: pass

  ## Creates a GPU-based particle system and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `particles_*` RenderingServer functions.
  func particles_create() -> RID: pass

  ## Manually emits particles from the `particles` instance.
  func particles_emit(particles: RID, transform: Transform3D, velocity: Vector3, color: Color, custom: Color, emit_flags: int) -> void: pass

  ## Calculates and returns the axis-aligned bounding box that contains all the particles. Equivalent to `GPUParticles3D.capture_aabb`.
  func particles_get_current_aabb(particles: RID) -> AABB: pass

  ## Returns `true` if particles are currently set to emitting.
  func particles_get_emitting(particles: RID) -> bool: pass

  ## Returns `true` if particles are not emitting and particles are set to inactive.
  func particles_is_inactive(particles: RID) -> bool: pass

  ## Add particle system to list of particle systems that need to be updated. Update will take place on the next frame, or on the next call to `instances_cull_aabb`, `instances_cull_convex`, or `instances_cull_ray`.
  func particles_request_process(particles: RID) -> void: pass

  ## Requests the particles to process for extra process time during a single frame.
  func particles_request_process_time(particles: RID, process_time: float, process_time_residual: float = 0.0) -> void: pass

  ## Reset the particles on the next update. Equivalent to `GPUParticles3D.restart`.
  func particles_restart(particles: RID) -> void: pass

  ## Sets the number of particles to be drawn and allocates the memory for them. Equivalent to `GPUParticles3D.amount`.
  func particles_set_amount(particles: RID, amount: int) -> void: pass

  ## Sets the amount ratio for particles to be emitted. Equivalent to `GPUParticles3D.amount_ratio`.
  func particles_set_amount_ratio(particles: RID, ratio: float) -> void: pass

  ## Sets the base size for particle collision. Equivalent to `GPUParticles3D.collision_base_size`.
  func particles_set_collision_base_size(particles: RID, size: float) -> void: pass

  ## Sets a custom axis-aligned bounding box for the particle system. Equivalent to `GPUParticles3D.visibility_aabb`.
  func particles_set_custom_aabb(particles: RID, aabb: AABB) -> void: pass

  ## Sets the draw order of the particles. Equivalent to `GPUParticles3D.draw_order`.
  func particles_set_draw_order(particles: RID, order: int) -> void: pass

  ## Sets the mesh to be used for the specified draw pass. Equivalent to `GPUParticles3D.draw_pass_1`, `GPUParticles3D.draw_pass_2`, `GPUParticles3D.draw_pass_3`, and `GPUParticles3D.draw_pass_4`.
  func particles_set_draw_pass_mesh(particles: RID, pass: int, mesh: RID) -> void: pass

  ## Sets the number of draw passes to use. Equivalent to `GPUParticles3D.draw_passes`.
  func particles_set_draw_passes(particles: RID, count: int) -> void: pass

  ## Sets the `Transform3D` that will be used by the particles when they first emit.
  func particles_set_emission_transform(particles: RID, transform: Transform3D) -> void: pass

  ## Sets the velocity of a particle node, that will be used by `ParticleProcessMaterial.inherit_velocity_ratio`.
  func particles_set_emitter_velocity(particles: RID, velocity: Vector3) -> void: pass

  ## If `true`, particles will emit over time. Setting to `false` does not reset the particles, but only stops their emission. Equivalent to `GPUParticles3D.emitting`.
  func particles_set_emitting(particles: RID, emitting: bool) -> void: pass

  ## Sets the explosiveness ratio. Equivalent to `GPUParticles3D.explosiveness`.
  func particles_set_explosiveness_ratio(particles: RID, ratio: float) -> void: pass

  ## Sets the frame rate that the particle system rendering will be fixed to. Equivalent to `GPUParticles3D.fixed_fps`.
  func particles_set_fixed_fps(particles: RID, fps: int) -> void: pass

  ## If `true`, uses fractional delta which smooths the movement of the particles. Equivalent to `GPUParticles3D.fract_delta`.
  func particles_set_fractional_delta(particles: RID, enable: bool) -> void: pass

  ## Sets the value that informs a `ParticleProcessMaterial` to rush all particles towards the end of their lifetime.
  func particles_set_interp_to_end(particles: RID, factor: float) -> void: pass

  ## Sets whether particles should use interpolation between fixed steps. Equivalent to `GPUParticles3D.interpolate`.
  func particles_set_interpolate(particles: RID, enable: bool) -> void: pass

  ## Sets the lifetime of each particle in the system. Equivalent to `GPUParticles3D.lifetime`.
  func particles_set_lifetime(particles: RID, lifetime: float) -> void: pass

  ## Sets whether the GPU particles specified by the `particles` RID should be rendered in 2D or 3D according to `mode`.
  func particles_set_mode(particles: RID, mode: int) -> void: pass

  ## If `true`, particles will emit once and then stop. Equivalent to `GPUParticles3D.one_shot`.
  func particles_set_one_shot(particles: RID, one_shot: bool) -> void: pass

  ## Sets the preprocess time for the particles' animation. This lets you delay starting an animation until after the particles have begun emitting. Equivalent to `GPUParticles3D.preprocess`.
  func particles_set_pre_process_time(particles: RID, time: float) -> void: pass

  ## Sets the material for processing the particles.
  func particles_set_process_material(particles: RID, material: RID) -> void: pass

  ## Sets the emission randomness ratio. This randomizes the emission of particles within their phase. Equivalent to `GPUParticles3D.randomness`.
  func particles_set_randomness_ratio(particles: RID, ratio: float) -> void: pass

  ## Sets the speed scale of the particle system. Equivalent to `GPUParticles3D.speed_scale`.
  func particles_set_speed_scale(particles: RID, scale: float) -> void: pass

  ## Sets the subemitter particles for the particle system. Equivalent to `GPUParticles3D.sub_emitter`.
  func particles_set_subemitter(particles: RID, subemitter_particles: RID) -> void: pass

  ## Sets the trail bind poses for the particle system. This specified as an array of `Transform3D`s representing the bind pose for each draw pass. See `GPUParticles3D.draw_skin`, `Skin.get_bind_count`, and `Skin.get_bind_pose`. Set the value for each draw pass to `Transform3D.IDENTITY` to use the default behavior, which is what built-in trails use (`RibbonTrailMesh` and `TubeTrailMesh`).
  func particles_set_trail_bind_poses(particles: RID, bind_poses: Transform3D[]) -> void: pass

  ## If `enable` is `true`, enables trails for the `particles` with the specified `length_sec` in seconds. Equivalent to `GPUParticles3D.trail_enabled` and `GPUParticles3D.trail_lifetime`.
  func particles_set_trails(particles: RID, enable: bool, length_sec: float) -> void: pass

  ## Sets the transform alignment for the particle system. Equivalent to `GPUParticles3D.transform_align`.
  func particles_set_transform_align(particles: RID, align: int) -> void: pass

  ## Sets which axis to use for transform alignment.
  func particles_set_transform_align_axis(particles: RID, rotation_axis: int) -> void: pass

  ## When using Z-Billboarding, which CUSTOM channel to read from.
  func particles_set_transform_align_channel_filter(particles: RID, channel_filter: int) -> void: pass

  ## If `true`, particles use local coordinates. If `false` they use global coordinates. Equivalent to `GPUParticles3D.local_coords`.
  func particles_set_use_local_coordinates(particles: RID, enable: bool) -> void: pass

  ## Sets the filter quality for omni and spot light shadows in 3D. See also [member ProjectSettings.rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality]. This parameter is global and cannot be set on a per-viewport basis.
  func positional_soft_shadow_filter_set_quality(quality: int) -> void: pass

  ## Creates a reflection probe and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `reflection_probe_*` RenderingServer functions.
  func reflection_probe_create() -> RID: pass

  ## Sets the reflection probe's custom ambient light color. Equivalent to `ReflectionProbe.ambient_color`.
  func reflection_probe_set_ambient_color(probe: RID, color: Color) -> void: pass

  ## Sets the reflection probe's custom ambient light energy. Equivalent to `ReflectionProbe.ambient_color_energy`.
  func reflection_probe_set_ambient_energy(probe: RID, energy: float) -> void: pass

  ## Sets the reflection probe's ambient light mode. Equivalent to `ReflectionProbe.ambient_mode`.
  func reflection_probe_set_ambient_mode(probe: RID, mode: int) -> void: pass

  ## If `true`, reflections will ignore sky contribution. Equivalent to `ReflectionProbe.interior`.
  func reflection_probe_set_as_interior(probe: RID, enable: bool) -> void: pass

  ## Sets the distance in meters over which a probe blends into the scene.
  func reflection_probe_set_blend_distance(probe: RID, blend_distance: float) -> void: pass

  ## Sets the render cull mask for this reflection probe. Only instances with a matching layer will be reflected by this probe. Equivalent to `ReflectionProbe.cull_mask`.
  func reflection_probe_set_cull_mask(probe: RID, layers: int) -> void: pass

  ## If `true`, uses box projection. This can make reflections look more correct in certain situations. Equivalent to `ReflectionProbe.box_projection`.
  func reflection_probe_set_enable_box_projection(probe: RID, enable: bool) -> void: pass

  ## If `true`, computes shadows in the reflection probe. This makes the reflection much slower to compute. Equivalent to `ReflectionProbe.enable_shadows`.
  func reflection_probe_set_enable_shadows(probe: RID, enable: bool) -> void: pass

  ## Sets the intensity of the reflection probe. Intensity modulates the strength of the reflection. Equivalent to `ReflectionProbe.intensity`.
  func reflection_probe_set_intensity(probe: RID, intensity: float) -> void: pass

  ## Sets the max distance away from the probe an object can be before it is culled. Equivalent to `ReflectionProbe.max_distance`.
  func reflection_probe_set_max_distance(probe: RID, distance: float) -> void: pass

  ## Sets the mesh level of detail to use in the reflection probe rendering. Higher values will use less detailed versions of meshes that have LOD variations generated, which can improve performance. Equivalent to `ReflectionProbe.mesh_lod_threshold`.
  func reflection_probe_set_mesh_lod_threshold(probe: RID, pixels: float) -> void: pass

  ## Sets the origin offset to be used when this reflection probe is in box project mode. Equivalent to `ReflectionProbe.origin_offset`.
  func reflection_probe_set_origin_offset(probe: RID, offset: Vector3) -> void: pass

  ## Sets the render reflection mask for this reflection probe. Only instances with a matching layer will have reflections applied from this probe. Equivalent to `ReflectionProbe.reflection_mask`.
  func reflection_probe_set_reflection_mask(probe: RID, layers: int) -> void: pass

  ## Deprecated. This method does nothing.
  func reflection_probe_set_resolution(probe: RID, resolution: int) -> void: pass

  ## Sets the size of the area that the reflection probe will capture. Equivalent to `ReflectionProbe.size`.
  func reflection_probe_set_size(probe: RID, size: Vector3) -> void: pass

  ## Sets how often the reflection probe updates. Can either be once or every frame.
  func reflection_probe_set_update_mode(probe: RID, mode: int) -> void: pass

  ## Schedules a callback to the given callable after a frame has been drawn.
  func request_frame_drawn_callback(callable: Callable) -> void: pass

  ## Creates a scenario and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `scenario_*` RenderingServer functions.
  func scenario_create() -> RID: pass

  ## Sets the camera attributes (`effects`) that will be used with this scenario. See also `CameraAttributes`.
  func scenario_set_camera_attributes(scenario: RID, effects: RID) -> void: pass

  ## Sets the compositor (`compositor`) that will be used with this scenario. See also `Compositor`.
  func scenario_set_compositor(scenario: RID, compositor: RID) -> void: pass

  ## Sets the environment that will be used with this scenario. See also `Environment`.
  func scenario_set_environment(scenario: RID, environment: RID) -> void: pass

  ## Sets the fallback environment to be used by this scenario. The fallback environment is used if no environment is set. Internally, this is used by the editor to provide a default environment.
  func scenario_set_fallback_environment(scenario: RID, environment: RID) -> void: pass

  ## Sets the screen-space roughness limiter parameters, such as whether it should be enabled and its thresholds. Equivalent to [member ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/enabled], [member ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/amount] and [member ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/limit].
  func screen_space_roughness_limiter_set_active(enable: bool, amount: float, limit: float) -> void: pass

  ## Sets a boot image. The `color` defines the background color. The value of `scale` indicates if the image will be scaled to fit the screen size. If `use_filter` is `true`, the image will be scaled with linear interpolation. If `use_filter` is `false`, the image will be scaled with nearest-neighbor interpolation.
  func set_boot_image(image: Image, color: Color, scale: bool, use_filter: bool = true) -> void: pass

  ## Sets a boot image. The `color` defines the background color. The value of `stretch_mode` indicates how the image will be stretched (see `SplashStretchMode` for possible values). If `use_filter` is `true`, the image will be scaled with linear interpolation. If `use_filter` is `false`, the image will be scaled with nearest-neighbor interpolation.
  func set_boot_image_with_stretch(image: Image, color: Color, stretch_mode: int, use_filter: bool = true) -> void: pass

  ## If `generate` is `true`, generates debug wireframes for all meshes that are loaded when using the Compatibility renderer. By default, the engine does not generate debug wireframes at runtime, since they slow down loading of assets and take up VRAM.
  func set_debug_generate_wireframes(generate: bool) -> void: pass

  ## Sets the default clear color which is used when a specific clear color has not been selected. See also `get_default_clear_color`.
  func set_default_clear_color(color: Color) -> void: pass

  ## Creates an empty shader and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `shader_*` RenderingServer functions.
  func shader_create() -> RID: pass

  ## Returns a shader's source code as a string.
  func shader_get_code(shader: RID) -> String: pass

  ## Returns a default texture from a shader searched by name.
  func shader_get_default_texture_parameter(shader: RID, name: StringName, index: int = 0) -> RID: pass

  ## Returns the default value for the specified shader uniform. This is usually the value written in the shader source code.
  func shader_get_parameter_default(shader: RID, name: StringName) -> Variant: pass

  ## Sets the shader's source code (which triggers recompilation after being changed).
  func shader_set_code(shader: RID, code: String) -> void: pass

  ## Sets a shader's default texture. Overwrites the texture given by name.
  func shader_set_default_texture_parameter(shader: RID, name: StringName, texture: RID, index: int = 0) -> void: pass

  ## Sets the path hint for the specified shader. This should generally match the `Shader` resource's `Resource.resource_path`.
  func shader_set_path_hint(shader: RID, path: String) -> void: pass

  ## Allocates data for this skeleton using the number of bones specified in `bones`. If `is_2d_skeleton` is `true`, the skeleton will be treated as a 2D skeleton instead of a 3D skeleton. See also `skeleton_get_bone_count`.
  func skeleton_allocate_data(skeleton: RID, bones: int, is_2d_skeleton: bool = false) -> void: pass

  ## Returns the `Transform3D` set for a specific bone of this skeleton.
  func skeleton_bone_get_transform(skeleton: RID, bone: int) -> Transform3D: pass

  ## Returns the `Transform2D` set for a specific bone of this skeleton.
  func skeleton_bone_get_transform_2d(skeleton: RID, bone: int) -> Transform2D: pass

  ## Sets the `Transform3D` for a specific bone of this skeleton.
  func skeleton_bone_set_transform(skeleton: RID, bone: int, transform: Transform3D) -> void: pass

  ## Sets the `Transform2D` for a specific bone of this skeleton.
  func skeleton_bone_set_transform_2d(skeleton: RID, bone: int, transform: Transform2D) -> void: pass

  ## Creates a skeleton and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `skeleton_*` RenderingServer functions.
  func skeleton_create() -> RID: pass

  ## Returns the number of bones allocated for this skeleton. See also `skeleton_allocate_data`.
  func skeleton_get_bone_count(skeleton: RID) -> int: pass

  ## Sets the base `Transform2D` to use for the specified skeleton.
  func skeleton_set_base_transform_2d(skeleton: RID, base_transform: Transform2D) -> void: pass

  ## Generates and returns an `Image` containing the radiance map for the specified `sky` RID. This supports built-in sky material and custom sky shaders. If `bake_irradiance` is `true`, the irradiance map is saved instead of the radiance map. The radiance map is used to render reflected light, while the irradiance map is used to render ambient light. See also `environment_bake_panorama`.
  func sky_bake_panorama(sky: RID, energy: float, bake_irradiance: bool, size: Vector2i) -> Image: pass

  ## Creates an empty sky and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `sky_*` RenderingServer functions.
  func sky_create() -> RID: pass

  ## Sets the material that the sky uses to render the background, ambient and reflection maps.
  func sky_set_material(sky: RID, material: RID) -> void: pass

  ## Sets the process `mode` of the sky specified by the `sky` RID. Equivalent to `Sky.process_mode`.
  func sky_set_mode(sky: RID, mode: int) -> void: pass

  ## Sets the `radiance_size` of the sky specified by the `sky` RID (in pixels). Equivalent to `Sky.radiance_size`.
  func sky_set_radiance_size(sky: RID, radiance_size: int) -> void: pass

  ## Creates a spot light and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID can be used in most `light_*` RenderingServer functions.
  func spot_light_create() -> RID: pass

  ## Sets [member ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_quality] to use when rendering materials that have subsurface scattering enabled.
  func sub_surface_scattering_set_quality(quality: int) -> void: pass

  ## Sets the [member ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_scale] and [member ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_depth_scale] to use when rendering materials that have subsurface scattering enabled.
  func sub_surface_scattering_set_scale(scale: float, depth_scale: float) -> void: pass

  ## Creates a 2-dimensional texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_2d_*` RenderingServer functions.
  func texture_2d_create(image: Image) -> RID: pass

  ## Returns an `Image` instance from the given `texture` `RID`.
  func texture_2d_get(texture: RID) -> Image: pass

  ## Returns an `Image` instance from the given `texture` `RID` and `layer`.
  func texture_2d_layer_get(texture: RID, layer: int) -> Image: pass

  ## Creates a 2-dimensional layered texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_2d_layered_*` RenderingServer functions.
  func texture_2d_layered_create(layers: Image[], layered_type: int) -> RID: pass

  ## Creates a placeholder for a 2-dimensional layered texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_2d_layered_*` RenderingServer functions, although it does nothing when used. See also `texture_2d_placeholder_create`.
  func texture_2d_layered_placeholder_create(layered_type: int) -> RID: pass

  ## Creates a placeholder for a 2-dimensional layered texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_2d_layered_*` RenderingServer functions, although it does nothing when used. See also `texture_2d_layered_placeholder_create`.
  func texture_2d_placeholder_create() -> RID: pass

  ## Updates the texture specified by the `texture` `RID` with the data in `image`. A `layer` must also be specified, which should be `0` when updating a single-layer texture (`Texture2D`).
  func texture_2d_update(texture: RID, image: Image, layer: int) -> void: pass

  ## Note: The equivalent resource is `Texture3D`.
  func texture_3d_create(format: int, width: int, height: int, depth: int, mipmaps: bool, data: Image[]) -> RID: pass

  ## Returns 3D texture data as an array of `Image`s for the specified texture `RID`.
  func texture_3d_get(texture: RID) -> Image[]: pass

  ## Creates a placeholder for a 3-dimensional texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_3d_*` RenderingServer functions, although it does nothing when used.
  func texture_3d_placeholder_create() -> RID: pass

  ## Updates the texture specified by the `texture` `RID`'s data with the data in `data`. All the texture's layers must be replaced at once.
  func texture_3d_update(texture: RID, data: Image[]) -> void: pass

  ## Creates a texture based on a native handle that was created outside of Godot's renderer.
  func texture_create_from_native_handle(type: int, format: int, native_handle: int, width: int, height: int, depth: int, layers: int = 1, layered_type: int = 0) -> RID: pass

  ## Draws to `rect` on up to 4 given Drawable `textures`, using a TextureBlit Shader from `material`. `modulate` and up to 4 `source_textures` are uniforms for the Shader to process with. `to_mipmap` can specify to perform this draw to a lower mipmap level.
  func texture_drawable_blit_rect(textures: RID[], rect: Rect2i, material: RID, modulate: Color, source_textures: RID[], to_mipmap: int = 0) -> void: pass

  ## Creates a 2-dimensional texture and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `texture_drawable*` RenderingServer functions.
  func texture_drawable_create(width: int, height: int, format: int, color: Color = Color(1, 1, 1, 1), with_mipmaps: bool = false) -> RID: pass

  ## Calculates new MipMaps for the given Drawable `texture`.
  func texture_drawable_generate_mipmaps(texture: RID) -> void: pass

  ## Returns a ShaderMaterial with the default texture_blit Shader.
  func texture_drawable_get_default_material() -> RID: pass

  ## Returns the format for the texture.
  func texture_get_format(texture: RID) -> int: pass

  ## Returns the internal graphics handle for this texture object. For use when communicating with third-party APIs mostly with GDExtension.
  func texture_get_native_handle(texture: RID, srgb: bool = false) -> int: pass

  ## Returns the resource path (starting with `res://` or `uid://`) for the specified texture RID. Returns an empty `String` if the resource is built-in. See also `texture_set_path`.
  func texture_get_path(texture: RID) -> String: pass

  ## Returns a texture `RID` that can be used with `RenderingDevice`.
  func texture_get_rd_texture(texture: RID, srgb: bool = false) -> RID: pass

  ## This method does nothing and always returns an invalid `RID`.
  func texture_proxy_create(base: RID) -> RID: pass

  ## This method does nothing.
  func texture_proxy_update(texture: RID, proxy_to: RID) -> void: pass

  ## Creates a new texture object based on a texture created directly on the `RenderingDevice`. If the texture contains layers, `layer_type` is used to define the layer type.
  func texture_rd_create(rd_texture: RID, layer_type: int = 0) -> RID: pass

  ## Replaces `texture`'s texture data by the texture specified by the `by_texture` RID, without changing `texture`'s RID.
  func texture_replace(texture: RID, by_texture: RID) -> void: pass

  ## Replaces `texture`'s texture data by the texture specified by the `by_texture` RID, without changing `texture`'s RID.
  func texture_replace_compatible(texture: RID, by_texture: RID) -> void: pass

  ## Sets whether the texture RID should force redrawing when it's visible on screen when `OS.low_processor_usage_mode` is `true`. This is used by `AnimatedTexture` to force redrawing.
  func texture_set_force_redraw_if_visible(texture: RID, enable: bool) -> void: pass

  ## Sets the resource path for this texture RID. See also `texture_get_path`.
  func texture_set_path(texture: RID, path: String) -> void: pass

  ## Sets the size at which the texture should be displayed in 2D, ignoring its original size. This does not rescale the texture data itself, only how it is drawn in 2D. Set `width` and `height` to 0 to disable the size override.
  func texture_set_size_override(texture: RID, width: int, height: int) -> void: pass

  ## Sets a viewport's camera.
  func viewport_attach_camera(viewport: RID, camera: RID) -> void: pass

  ## Sets a viewport's canvas.
  func viewport_attach_canvas(viewport: RID, canvas: RID) -> void: pass

  ## Copies the viewport to a region of the screen specified by `rect`. If `viewport_set_render_direct_to_screen` is `true`, then the viewport does not use a framebuffer and the contents of the viewport are rendered directly to screen. However, note that the root viewport is drawn last, therefore it will draw over the screen. Accordingly, you must set the root viewport to an area that does not cover the area that you have attached this viewport to.
  func viewport_attach_to_screen(viewport: RID, rect: Rect2 = Rect2(0, 0, 0, 0), screen: int = 0) -> void: pass

  ## Creates an empty viewport and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `viewport_*` RenderingServer functions.
  func viewport_create() -> RID: pass

  ## Returns the CPU time taken to render the last frame in milliseconds. This only includes time spent in rendering-related operations; scripts' `_process` functions and other engine subsystems are not included in this readout. To get a complete readout of CPU time spent to render the scene, sum the render times of all viewports that are drawn every frame plus `get_frame_setup_time_cpu`. Unlike `Engine.get_frames_per_second`, this method will accurately reflect CPU utilization even if framerate is capped via V-Sync or `Engine.max_fps`. See also `viewport_get_measured_render_time_gpu`.
  func viewport_get_measured_render_time_cpu(viewport: RID) -> float: pass

  ## Returns the GPU time taken to render the last frame in milliseconds. To get a complete readout of GPU time spent to render the scene, sum the render times of all viewports that are drawn every frame. Unlike `Engine.get_frames_per_second`, this method accurately reflects GPU utilization even if framerate is capped via V-Sync or `Engine.max_fps`. See also `viewport_get_measured_render_time_cpu`.
  func viewport_get_measured_render_time_gpu(viewport: RID) -> float: pass

  ## Returns a statistic about the rendering engine which can be used for performance profiling. This is separated into render pass `type`s, each of them having the same `info`s you can query (different passes will return different values).
  func viewport_get_render_info(viewport: RID, type: int, info: int) -> int: pass

  ## Returns the render target for the viewport.
  func viewport_get_render_target(viewport: RID) -> RID: pass

  ## Returns the viewport's last rendered frame.
  func viewport_get_texture(viewport: RID) -> RID: pass

  ## Returns the viewport's update mode.
  func viewport_get_update_mode(viewport: RID) -> int: pass

  ## Detaches a viewport from a canvas.
  func viewport_remove_canvas(viewport: RID, canvas: RID) -> void: pass

  ## If `true`, sets the viewport active, else sets it inactive.
  func viewport_set_active(viewport: RID, active: bool) -> void: pass

  ## Sets the maximum number of samples to take when using anisotropic filtering on textures (as a power of two). A higher sample count will result in sharper textures at oblique angles, but is more expensive to compute. A value of `0` forcibly disables anisotropic filtering, even on materials where it is enabled.
  func viewport_set_anisotropic_filtering_level(viewport: RID, anisotropic_filtering_level: int) -> void: pass

  ## Sets the rendering mask associated with this `Viewport`. Only `CanvasItem` nodes with a matching rendering visibility layer will be rendered by this `Viewport`.
  func viewport_set_canvas_cull_mask(viewport: RID, canvas_cull_mask: int) -> void: pass

  ## Sets the stacking order for a viewport's canvas.
  func viewport_set_canvas_stacking(viewport: RID, canvas: RID, layer: int, sublayer: int) -> void: pass

  ## Sets the transformation of a viewport's canvas.
  func viewport_set_canvas_transform(viewport: RID, canvas: RID, offset: Transform2D) -> void: pass

  ## Sets the clear mode of a viewport.
  func viewport_set_clear_mode(viewport: RID, clear_mode: int) -> void: pass

  ## Sets the debug draw mode of a viewport.
  func viewport_set_debug_draw(viewport: RID, draw: int) -> void: pass

  ## Sets the default texture filtering mode for the specified `viewport` RID.
  func viewport_set_default_canvas_item_texture_filter(viewport: RID, filter: int) -> void: pass

  ## Sets the default texture repeat mode for the specified `viewport` RID.
  func viewport_set_default_canvas_item_texture_repeat(viewport: RID, repeat: int) -> void: pass

  ## If `true`, the viewport's canvas (i.e. 2D and GUI elements) is not rendered.
  func viewport_set_disable_2d(viewport: RID, disable: bool) -> void: pass

  ## If `true`, the viewport's 3D elements are not rendered.
  func viewport_set_disable_3d(viewport: RID, disable: bool) -> void: pass

  ## Sets the viewport's environment mode which allows enabling or disabling rendering of 3D environment over 2D canvas. When disabled, 2D will not be affected by the environment. When enabled, 2D will be affected by the environment if the environment background mode is `ENV_BG_CANVAS`. The default behavior is to inherit the setting from the viewport's parent. If the topmost parent is also set to `VIEWPORT_ENVIRONMENT_INHERIT`, then the behavior will be the same as if it was set to `VIEWPORT_ENVIRONMENT_ENABLED`.
  func viewport_set_environment_mode(viewport: RID, mode: int) -> void: pass

  ## Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible difference.
  func viewport_set_fsr_sharpness(viewport: RID, sharpness: float) -> void: pass

  ## Sets the viewport's global transformation matrix.
  func viewport_set_global_canvas_transform(viewport: RID, transform: Transform2D) -> void: pass

  ## Sets the measurement for the given `viewport` RID (obtained using `Viewport.get_viewport_rid`). Once enabled, `viewport_get_measured_render_time_cpu` and `viewport_get_measured_render_time_gpu` will return values greater than `0.0` when queried with the given `viewport`.
  func viewport_set_measure_render_time(viewport: RID, enable: bool) -> void: pass

  ## Sets the multisample antialiasing mode for 2D/Canvas on the specified `viewport` RID. Equivalent to [member ProjectSettings.rendering/anti_aliasing/quality/msaa_2d] or `Viewport.msaa_2d`.
  func viewport_set_msaa_2d(viewport: RID, msaa: int) -> void: pass

  ## Sets the multisample antialiasing mode for 3D on the specified `viewport` RID. Equivalent to [member ProjectSettings.rendering/anti_aliasing/quality/msaa_3d] or `Viewport.msaa_3d`.
  func viewport_set_msaa_3d(viewport: RID, msaa: int) -> void: pass

  ## Sets the [member ProjectSettings.rendering/occlusion_culling/bvh_build_quality] to use for occlusion culling. This parameter is global and cannot be set on a per-viewport basis.
  func viewport_set_occlusion_culling_build_quality(quality: int) -> void: pass

  ## Sets the [member ProjectSettings.rendering/occlusion_culling/occlusion_rays_per_thread] to use for occlusion culling. This parameter is global and cannot be set on a per-viewport basis.
  func viewport_set_occlusion_rays_per_thread(rays_per_thread: int) -> void: pass

  ## Sets the viewport's parent to the viewport specified by the `parent_viewport` RID.
  func viewport_set_parent_viewport(viewport: RID, parent_viewport: RID) -> void: pass

  ## Sets the number of subdivisions to use in the specified shadow atlas `quadrant` for omni and spot shadows. See also `Viewport.set_positional_shadow_atlas_quadrant_subdiv`.
  func viewport_set_positional_shadow_atlas_quadrant_subdivision(viewport: RID, quadrant: int, subdivision: int) -> void: pass

  ## Sets the `size` of the shadow atlas's images (used for omni and spot lights) on the viewport specified by the `viewport` RID. The value is rounded up to the nearest power of 2. If `use_16_bits` is `true`, use 16 bits for the omni/spot shadow depth map. Enabling this results in shadows having less precision and may result in shadow acne, but can lead to performance improvements on some devices.
  func viewport_set_positional_shadow_atlas_size(viewport: RID, size: int, use_16_bits: bool = false) -> void: pass

  ## If `true`, render the contents of the viewport directly to screen. This allows a low-level optimization where you can skip drawing a viewport to the root viewport. While this optimization can result in a significant increase in speed (especially on older devices), it comes at a cost of usability. When this is enabled, you cannot read from the viewport or from the screen_texture. You also lose the benefit of certain window settings, such as the various stretch modes. Another consequence to be aware of is that in 2D the rendering happens in window coordinates, so if you have a viewport that is double the size of the window, and you set this, then only the portion that fits within the window will be drawn, no automatic scaling is possible, even if your game scene is significantly larger than the window size.
  func viewport_set_render_direct_to_screen(viewport: RID, enabled: bool) -> void: pass

  ## Sets the 3D resolution scaling mode. Bilinear scaling renders at different resolution to either undersample or supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an upscaling technology that produces high quality images at fast framerates by using a spatially aware upscaling algorithm. FSR is slightly more expensive than bilinear, but it produces significantly higher image quality. FSR should be used where possible.
  func viewport_set_scaling_3d_mode(viewport: RID, scaling_3d_mode: int) -> void: pass

  ## Scales the 3D render buffer based on the viewport size uses an image filter specified in `ViewportScaling3DMode` to scale the output image to the full viewport size. Values lower than `1.0` can be used to speed up 3D rendering at the cost of quality (undersampling). Values greater than `1.0` are only valid for bilinear mode and can be used to improve 3D rendering quality at a high performance cost (supersampling). See also `ViewportMSAA` for multi-sample antialiasing, which is significantly cheaper but only smoothens the edges of polygons.
  func viewport_set_scaling_3d_scale(viewport: RID, scale: float) -> void: pass

  ## Sets a viewport's scenario. The scenario contains information about environment information, reflection atlas, etc.
  func viewport_set_scenario(viewport: RID, scenario: RID) -> void: pass

  ## Sets the viewport's screen-space antialiasing mode. Equivalent to [member ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa] or `Viewport.screen_space_aa`.
  func viewport_set_screen_space_aa(viewport: RID, mode: int) -> void: pass

  ## Sets the viewport's 2D signed distance field [member ProjectSettings.rendering/2d/sdf/oversize] and [member ProjectSettings.rendering/2d/sdf/scale]. This is used when sampling the signed distance field in `CanvasItem` shaders as well as `GPUParticles2D` collision. This is not used by SDFGI in 3D rendering.
  func viewport_set_sdf_oversize_and_scale(viewport: RID, oversize: int, scale: int) -> void: pass

  ## Sets the viewport's `width` and `height` in pixels. Optionally the `view_count` can be set to increase the number of view layers for stereo rendering.
  func viewport_set_size(viewport: RID, width: int, height: int, view_count: int = 1) -> void: pass

  ## If `true`, canvas item transforms (i.e. origin position) are snapped to the nearest pixel when rendering. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled. Equivalent to [member ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel].
  func viewport_set_snap_2d_transforms_to_pixel(viewport: RID, enabled: bool) -> void: pass

  ## If `true`, canvas item vertices (i.e. polygon points) are snapped to the nearest pixel when rendering. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled. Equivalent to [member ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel].
  func viewport_set_snap_2d_vertices_to_pixel(viewport: RID, enabled: bool) -> void: pass

  ## Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while positive values make mipmapped textures blurrier (even when up close). To get sharper textures at a distance without introducing too much graininess, set this between `-0.75` and `0.0`. Enabling temporal antialiasing ([member ProjectSettings.rendering/anti_aliasing/quality/use_taa]) can help reduce the graininess visible when using negative mipmap bias.
  func viewport_set_texture_mipmap_bias(viewport: RID, mipmap_bias: float) -> void: pass

  ## If `true`, the viewport renders its background as transparent.
  func viewport_set_transparent_background(viewport: RID, enabled: bool) -> void: pass

  ## Sets when the viewport should be updated.
  func viewport_set_update_mode(viewport: RID, update_mode: int) -> void: pass

  ## Equivalent to `Viewport.use_debanding`. See also [member ProjectSettings.rendering/anti_aliasing/quality/use_debanding].
  func viewport_set_use_debanding(viewport: RID, enable: bool) -> void: pass

  ## If `true`, 2D rendering will use a high dynamic range (HDR) `RGBA16` format framebuffer. Additionally, 2D rendering will be performed on linear values and will be converted using the appropriate transfer function immediately before blitting to the screen (if the Viewport is attached to the screen).
  func viewport_set_use_hdr_2d(viewport: RID, enabled: bool) -> void: pass

  ## If `true`, enables occlusion culling on the specified viewport. Equivalent to [member ProjectSettings.rendering/occlusion_culling/use_occlusion_culling].
  func viewport_set_use_occlusion_culling(viewport: RID, enable: bool) -> void: pass

  ## If `true`, use temporal antialiasing. Equivalent to [member ProjectSettings.rendering/anti_aliasing/quality/use_taa] or `Viewport.use_taa`.
  func viewport_set_use_taa(viewport: RID, enable: bool) -> void: pass

  ## If `true`, the viewport uses augmented or virtual reality technologies. See `XRInterface`.
  func viewport_set_use_xr(viewport: RID, use_xr: bool) -> void: pass

  ## Sets the Variable Rate Shading (VRS) mode for the viewport. If the GPU does not support VRS, this property is ignored. Equivalent to [member ProjectSettings.rendering/vrs/mode].
  func viewport_set_vrs_mode(viewport: RID, mode: int) -> void: pass

  ## The texture to use when the VRS mode is set to `RenderingServer.VIEWPORT_VRS_TEXTURE`. Equivalent to [member ProjectSettings.rendering/vrs/texture].
  func viewport_set_vrs_texture(viewport: RID, texture: RID) -> void: pass

  ## Sets the update mode for Variable Rate Shading (VRS) for the viewport. VRS requires the input texture to be converted to the format usable by the VRS method supported by the hardware. The update mode defines how often this happens. If the GPU does not support VRS, or VRS is not enabled, this property is ignored.
  func viewport_set_vrs_update_mode(viewport: RID, mode: int) -> void: pass

  ## Creates a new 3D visibility notifier object and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `visibility_notifier_*` RenderingServer functions.
  func visibility_notifier_create() -> RID: pass

  ## Sets the AABB of the specified visibility notifier.
  func visibility_notifier_set_aabb(notifier: RID, aabb: AABB) -> void: pass

  ## Sets the methods to be called when the notifier enters or exits the view.
  func visibility_notifier_set_callbacks(notifier: RID, enter_callable: Callable, exit_callable: Callable) -> void: pass

  ## Allocates and initializes the voxel GI data for the specified `voxel_gi` RID. `octree_cells` must be a multiple of 32. `octree_cells` must be double the size of `data_cells`. The allocated data can be retrieved later using the various `voxel_gi_get_*` methods.
  func voxel_gi_allocate_data(voxel_gi: RID, to_cell_xform: Transform3D, aabb: AABB, octree_size: Vector3i, octree_cells: PackedByteArray, data_cells: PackedByteArray, distance_field: PackedByteArray, level_counts: PackedInt32Array) -> void: pass

  ## Creates a new voxel-based global illumination object and adds it to the RenderingServer. It can be accessed with the RID that is returned. This RID will be used in all `voxel_gi_*` RenderingServer functions.
  func voxel_gi_create() -> RID: pass

  ## Returns the data cells for the specified voxel GI data instance. See also `voxel_gi_allocate_data`.
  func voxel_gi_get_data_cells(voxel_gi: RID) -> PackedByteArray: pass

  ## Returns the distance field data for the specified voxel GI data instance. See also `voxel_gi_allocate_data`.
  func voxel_gi_get_distance_field(voxel_gi: RID) -> PackedByteArray: pass

  ## Returns the level counts for the specified voxel GI data instance. See also `voxel_gi_allocate_data`.
  func voxel_gi_get_level_counts(voxel_gi: RID) -> PackedInt32Array: pass

  ## Returns the octree cell data for the specified voxel GI data instance. See also `voxel_gi_allocate_data`.
  func voxel_gi_get_octree_cells(voxel_gi: RID) -> PackedByteArray: pass

  ## Returns the octree size for the specified voxel GI data instance, which corresponds to the number of subdivisions per axis. This can be viewed in the editor by hovering the Bake VoxelGI button at the top of the 3D editor viewport when a `VoxelGI` node is selected and looking at the Subdivisions field in the tooltip.
  func voxel_gi_get_octree_size(voxel_gi: RID) -> Vector3i: pass

  ## Returns the transform to cell space for the specified voxel GI data instance. See also `voxel_gi_allocate_data`.
  func voxel_gi_get_to_cell_xform(voxel_gi: RID) -> Transform3D: pass

  ## Used to inform the renderer what exposure normalization value was used while baking the voxel gi. This value will be used and modulated at run time to ensure that the voxel gi maintains a consistent level of exposure even if the scene-wide exposure normalization is changed at run time. For more information see `camera_attributes_set_exposure`.
  func voxel_gi_set_baked_exposure_normalization(voxel_gi: RID, baked_exposure: float) -> void: pass

  ## Sets the `VoxelGIData.bias` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_bias(voxel_gi: RID, bias: float) -> void: pass

  ## Sets the `VoxelGIData.dynamic_range` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_dynamic_range(voxel_gi: RID, range: float) -> void: pass

  ## Sets the `VoxelGIData.energy` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_energy(voxel_gi: RID, energy: float) -> void: pass

  ## Sets the `VoxelGIData.interior` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_interior(voxel_gi: RID, enable: bool) -> void: pass

  ## Sets the `VoxelGIData.normal_bias` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_normal_bias(voxel_gi: RID, bias: float) -> void: pass

  ## Sets the `VoxelGIData.propagation` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_propagation(voxel_gi: RID, amount: float) -> void: pass

  ## Sets the [member ProjectSettings.rendering/global_illumination/voxel_gi/quality] value to use when rendering. This parameter is global and cannot be set on a per-VoxelGI basis.
  func voxel_gi_set_quality(quality: int) -> void: pass

  ## Sets the `VoxelGIData.use_two_bounces` value to use on the specified `voxel_gi`'s `RID`.
  func voxel_gi_set_use_two_bounces(voxel_gi: RID, enable: bool) -> void: pass

  ## Emitted at the end of the frame, after the RenderingServer has finished updating all the Viewports.
  signal frame_post_draw()

  ## Emitted at the beginning of the frame, before the RenderingServer updates all the Viewports.
  signal frame_pre_draw()

  ## If `false`, disables rendering completely, but the engine logic is still being processed. You can call `force_draw` to draw a frame even with rendering disabled.
  var render_loop_enabled: bool

  ## Marks an error that shows that the index array is empty.
  const NO_INDEX_ARRAY = -1

  ## Number of weights/bones per vertex.
  const ARRAY_WEIGHTS_SIZE = 4

  ## The minimum Z-layer for canvas items.
  const CANVAS_ITEM_Z_MIN = -4096

  ## The maximum Z-layer for canvas items.
  const CANVAS_ITEM_Z_MAX = 4096

  ## The minimum canvas layer.
  const CANVAS_LAYER_MIN = -2147483648

  ## The maximum canvas layer.
  const CANVAS_LAYER_MAX = 2147483647

  ## The maximum number of glow levels that can be used with the glow post-processing effect.
  const MAX_GLOW_LEVELS = 7
  ## Select max cursors in `RenderingServer`. Compare against the named constant when interpreting the returned setting.
  const MAX_CURSORS = 8

  ## The maximum number of directional lights that can be rendered at a given time in 2D.
  const MAX_2D_DIRECTIONAL_LIGHTS = 8

  ## The maximum number of surfaces a mesh can have.
  const MAX_MESH_SURFACES = 256

  ## 2D texture.
  const TEXTURE_TYPE_2D = 0

  ## Layered texture.
  const TEXTURE_TYPE_LAYERED = 1

  ## 3D texture.
  const TEXTURE_TYPE_3D = 2

  ## Array of 2-dimensional textures (see `Texture2DArray`).
  const TEXTURE_LAYERED_2D_ARRAY = 0

  ## Cubemap texture (see `Cubemap`).
  const TEXTURE_LAYERED_CUBEMAP = 1

  ## Array of cubemap textures (see `CubemapArray`).
  const TEXTURE_LAYERED_CUBEMAP_ARRAY = 2

  ## Left face of a `Cubemap`.
  const CUBEMAP_LAYER_LEFT = 0

  ## Right face of a `Cubemap`.
  const CUBEMAP_LAYER_RIGHT = 1

  ## Bottom face of a `Cubemap`.
  const CUBEMAP_LAYER_BOTTOM = 2

  ## Top face of a `Cubemap`.
  const CUBEMAP_LAYER_TOP = 3

  ## Front face of a `Cubemap`.
  const CUBEMAP_LAYER_FRONT = 4

  ## Back face of a `Cubemap`.
  const CUBEMAP_LAYER_BACK = 5

  ## OpenGL texture format RGBA with four components, each with a bitdepth of 8.
  const TEXTURE_DRAWABLE_FORMAT_RGBA8 = 0

  ## OpenGL texture format RGBA with four components, each with a bitdepth of 8.
  const TEXTURE_DRAWABLE_FORMAT_RGBA8_SRGB = 1

  ## OpenGL texture format GL_RGBA16F where there are four components, each a 16-bit "half-precision" floating-point value.
  const TEXTURE_DRAWABLE_FORMAT_RGBAH = 2

  ## OpenGL texture format GL_RGBA32F where there are four components, each a 32-bit floating-point value.
  const TEXTURE_DRAWABLE_FORMAT_RGBAF = 3

  ## Shader is a 3D shader.
  const SHADER_SPATIAL = 0

  ## Shader is a 2D shader.
  const SHADER_CANVAS_ITEM = 1

  ## Shader is a particle shader (can be used in both 2D and 3D).
  const SHADER_PARTICLES = 2

  ## Shader is a 3D sky shader.
  const SHADER_SKY = 3

  ## Shader is a 3D fog shader.
  const SHADER_FOG = 4

  ## Shader is a texture_blit shader.
  const SHADER_TEXTURE_BLIT = 5

  ## Represents the size of the `ShaderMode` enum.
  const SHADER_MAX = 6

  ## The minimum renderpriority of all materials.
  const MATERIAL_RENDER_PRIORITY_MIN = -128

  ## The maximum renderpriority of all materials.
  const MATERIAL_RENDER_PRIORITY_MAX = 127

  ## Array is a vertex position array.
  const ARRAY_VERTEX = 0

  ## Array is a normal array.
  const ARRAY_NORMAL = 1

  ## Array is a tangent array.
  const ARRAY_TANGENT = 2

  ## Array is a vertex color array.
  const ARRAY_COLOR = 3

  ## Array is a UV coordinates array.
  const ARRAY_TEX_UV = 4

  ## Array is a UV coordinates array for the second set of UV coordinates.
  const ARRAY_TEX_UV2 = 5

  ## Array is a custom data array for the first set of custom data.
  const ARRAY_CUSTOM0 = 6

  ## Array is a custom data array for the second set of custom data.
  const ARRAY_CUSTOM1 = 7

  ## Array is a custom data array for the third set of custom data.
  const ARRAY_CUSTOM2 = 8

  ## Array is a custom data array for the fourth set of custom data.
  const ARRAY_CUSTOM3 = 9

  ## Array contains bone information.
  const ARRAY_BONES = 10

  ## Array is weight information.
  const ARRAY_WEIGHTS = 11

  ## Array is an index array.
  const ARRAY_INDEX = 12

  ## Represents the size of the `ArrayType` enum.
  const ARRAY_MAX = 13

  ## The number of custom data arrays available (`ARRAY_CUSTOM0`, `ARRAY_CUSTOM1`, `ARRAY_CUSTOM2`, `ARRAY_CUSTOM3`).
  const ARRAY_CUSTOM_COUNT = 4

  ## Custom data array contains 8-bit-per-channel red/green/blue/alpha color data. Values are normalized, unsigned floating-point in the `[0.0, 1.0]` range.
  const ARRAY_CUSTOM_RGBA8_UNORM = 0

  ## Custom data array contains 8-bit-per-channel red/green/blue/alpha color data. Values are normalized, signed floating-point in the `[-1.0, 1.0]` range.
  const ARRAY_CUSTOM_RGBA8_SNORM = 1

  ## Custom data array contains 16-bit-per-channel red/green color data. Values are floating-point in half precision.
  const ARRAY_CUSTOM_RG_HALF = 2

  ## Custom data array contains 16-bit-per-channel red/green/blue/alpha color data. Values are floating-point in half precision.
  const ARRAY_CUSTOM_RGBA_HALF = 3

  ## Custom data array contains 32-bit-per-channel red color data. Values are floating-point in single precision.
  const ARRAY_CUSTOM_R_FLOAT = 4

  ## Custom data array contains 32-bit-per-channel red/green color data. Values are floating-point in single precision.
  const ARRAY_CUSTOM_RG_FLOAT = 5

  ## Custom data array contains 32-bit-per-channel red/green/blue color data. Values are floating-point in single precision.
  const ARRAY_CUSTOM_RGB_FLOAT = 6

  ## Custom data array contains 32-bit-per-channel red/green/blue/alpha color data. Values are floating-point in single precision.
  const ARRAY_CUSTOM_RGBA_FLOAT = 7

  ## Represents the size of the `ArrayCustomFormat` enum.
  const ARRAY_CUSTOM_MAX = 8

  ## Flag used to mark a vertex position array.
  const ARRAY_FORMAT_VERTEX = 1

  ## Flag used to mark a normal array.
  const ARRAY_FORMAT_NORMAL = 2

  ## Flag used to mark a tangent array.
  const ARRAY_FORMAT_TANGENT = 4

  ## Flag used to mark a vertex color array.
  const ARRAY_FORMAT_COLOR = 8

  ## Flag used to mark a UV coordinates array.
  const ARRAY_FORMAT_TEX_UV = 16

  ## Flag used to mark a UV coordinates array for the second UV coordinates.
  const ARRAY_FORMAT_TEX_UV2 = 32

  ## Flag used to mark an array of custom per-vertex data for the first set of custom data.
  const ARRAY_FORMAT_CUSTOM0 = 64

  ## Flag used to mark an array of custom per-vertex data for the second set of custom data.
  const ARRAY_FORMAT_CUSTOM1 = 128

  ## Flag used to mark an array of custom per-vertex data for the third set of custom data.
  const ARRAY_FORMAT_CUSTOM2 = 256

  ## Flag used to mark an array of custom per-vertex data for the fourth set of custom data.
  const ARRAY_FORMAT_CUSTOM3 = 512

  ## Flag used to mark a bone information array.
  const ARRAY_FORMAT_BONES = 1024

  ## Flag used to mark a weights array.
  const ARRAY_FORMAT_WEIGHTS = 2048

  ## Flag used to mark an index array.
  const ARRAY_FORMAT_INDEX = 4096

  ## Mask of mesh channels permitted in blend shapes.
  const ARRAY_FORMAT_BLEND_SHAPE_MASK = 7

  ## Shift of first custom channel.
  const ARRAY_FORMAT_CUSTOM_BASE = 13

  ## Number of format bits per custom channel. See `ArrayCustomFormat`.
  const ARRAY_FORMAT_CUSTOM_BITS = 3

  ## Amount to shift `ArrayCustomFormat` for custom channel index 0.
  const ARRAY_FORMAT_CUSTOM0_SHIFT = 13

  ## Amount to shift `ArrayCustomFormat` for custom channel index 1.
  const ARRAY_FORMAT_CUSTOM1_SHIFT = 16

  ## Amount to shift `ArrayCustomFormat` for custom channel index 2.
  const ARRAY_FORMAT_CUSTOM2_SHIFT = 19

  ## Amount to shift `ArrayCustomFormat` for custom channel index 3.
  const ARRAY_FORMAT_CUSTOM3_SHIFT = 22

  ## Mask of custom format bits per custom channel. Must be shifted by one of the SHIFT constants. See `ArrayCustomFormat`.
  const ARRAY_FORMAT_CUSTOM_MASK = 7

  ## Shift of first compress flag. Compress flags should be passed to `ArrayMesh.add_surface_from_arrays` and `SurfaceTool.commit`.
  const ARRAY_COMPRESS_FLAGS_BASE = 25

  ## Flag used to mark that the array contains 2D vertices.
  const ARRAY_FLAG_USE_2D_VERTICES = 33554432

  ## Flag used to mark that the mesh data will use `GL_DYNAMIC_DRAW` on GLES. Unused on Vulkan.
  const ARRAY_FLAG_USE_DYNAMIC_UPDATE = 67108864

  ## Flag used to mark that the array uses 8 bone weights instead of 4.
  const ARRAY_FLAG_USE_8_BONE_WEIGHTS = 134217728

  ## Flag used to mark that the mesh does not have a vertex array and instead will infer vertex positions in the shader using indices and other information.
  const ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY = 268435456

  ## Flag used to mark that a mesh is using compressed attributes (vertices, normals, tangents, UVs). When this form of compression is enabled, vertex positions will be packed into an RGBA16UNORM attribute and scaled in the vertex shader. The normal and tangent will be packed into an RG16UNORM representing an axis, and a 16-bit float stored in the A-channel of the vertex. UVs will use 16-bit normalized floats instead of full 32-bit signed floats. When using this compression mode you must use either vertices, normals, and tangents or only vertices. You cannot use normals without tangents. Importers will automatically enable this compression if they can.
  const ARRAY_FLAG_COMPRESS_ATTRIBUTES = 536870912

  ## Flag used to mark that the surface's vertex, attribute, skin, and index buffers must be created with the storage-buffer usage bit so they can be bound as storage buffers in compute shaders. This is required to write into them from a compute pipeline through the `RID`s returned by `RenderingServer.mesh_surface_get_vertex_buffer_rd_rid` and the matching methods for the attribute, skin, and index buffers. Has no effect on the OpenGL backend, which does not expose `RenderingDevice` `RID`s.
  const ARRAY_FLAG_USE_STORAGE_BUFFER = 1073741824

  ## Flag used to mark the start of the bits used to store the mesh version.
  const ARRAY_FLAG_FORMAT_VERSION_BASE = 35

  ## Flag used to shift a mesh format int to bring the version into the lowest digits.
  const ARRAY_FLAG_FORMAT_VERSION_SHIFT = 35

  ## Flag used to record the format used by prior mesh versions before the introduction of a version.
  const ARRAY_FLAG_FORMAT_VERSION_1 = 0

  ## Flag used to record the second iteration of the mesh version flag. The primary difference between this and `ARRAY_FLAG_FORMAT_VERSION_1` is that this version supports `ARRAY_FLAG_COMPRESS_ATTRIBUTES` and in this version vertex positions are de-interleaved from normals and tangents.
  const ARRAY_FLAG_FORMAT_VERSION_2 = 34359738368

  ## Flag used to record the current version that the engine expects. Currently this is the same as `ARRAY_FLAG_FORMAT_VERSION_2`.
  const ARRAY_FLAG_FORMAT_CURRENT_VERSION = 34359738368

  ## Flag used to isolate the bits used for mesh version after using `ARRAY_FLAG_FORMAT_VERSION_SHIFT` to shift them into place.
  const ARRAY_FLAG_FORMAT_VERSION_MASK = 255

  ## Primitive to draw consists of points.
  const PRIMITIVE_POINTS = 0

  ## Primitive to draw consists of lines.
  const PRIMITIVE_LINES = 1

  ## Primitive to draw consists of a line strip from start to end.
  const PRIMITIVE_LINE_STRIP = 2

  ## Primitive to draw consists of triangles.
  const PRIMITIVE_TRIANGLES = 3

  ## Primitive to draw consists of a triangle strip (the last 3 vertices are always combined to make a triangle).
  const PRIMITIVE_TRIANGLE_STRIP = 4

  ## Represents the size of the `PrimitiveType` enum.
  const PRIMITIVE_MAX = 5

  ## Blend shapes are normalized.
  const BLEND_SHAPE_MODE_NORMALIZED = 0

  ## Blend shapes are relative to base weight.
  const BLEND_SHAPE_MODE_RELATIVE = 1

  ## Use `Transform2D` to store MultiMesh transform.
  const MULTIMESH_TRANSFORM_2D = 0

  ## Use `Transform3D` to store MultiMesh transform.
  const MULTIMESH_TRANSFORM_3D = 1

  ## MultiMesh physics interpolation favors speed over quality.
  const MULTIMESH_INTERP_QUALITY_FAST = 0

  ## MultiMesh physics interpolation favors quality over speed.
  const MULTIMESH_INTERP_QUALITY_HIGH = 1

  ## Nearest-neighbor filter for light projectors (use for pixel art light projectors). No mipmaps are used for rendering, which means light projectors at a distance will look sharp but grainy. This has roughly the same performance cost as using mipmaps.
  const LIGHT_PROJECTOR_FILTER_NEAREST = 0

  ## Linear filter for light projectors (use for non-pixel art light projectors). No mipmaps are used for rendering, which means light projectors at a distance will look smooth but blurry. This has roughly the same performance cost as using mipmaps.
  const LIGHT_PROJECTOR_FILTER_LINEAR = 1

  ## Nearest-neighbor filter for light projectors (use for pixel art light projectors). Isotropic mipmaps are used for rendering, which means light projectors at a distance will look smooth but blurry. This has roughly the same performance cost as not using mipmaps.
  const LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS = 2

  ## Linear filter for light projectors (use for non-pixel art light projectors). Isotropic mipmaps are used for rendering, which means light projectors at a distance will look smooth but blurry. This has roughly the same performance cost as not using mipmaps.
  const LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS = 3

  ## Nearest-neighbor filter for light projectors (use for pixel art light projectors). Anisotropic mipmaps are used for rendering, which means light projectors at a distance will look smooth and sharp when viewed from oblique angles. This looks better compared to isotropic mipmaps, but is slower. The level of anisotropic filtering is defined by [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS_ANISOTROPIC = 4

  ## Linear filter for light projectors (use for non-pixel art light projectors). Anisotropic mipmaps are used for rendering, which means light projectors at a distance will look smooth and sharp when viewed from oblique angles. This looks better compared to isotropic mipmaps, but is slower. The level of anisotropic filtering is defined by [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS_ANISOTROPIC = 5

  ## Directional (sun/moon) light (see `DirectionalLight3D`).
  const LIGHT_DIRECTIONAL = 0

  ## Omni light (see `OmniLight3D`).
  const LIGHT_OMNI = 1

  ## Spot light (see `SpotLight3D`).
  const LIGHT_SPOT = 2

  ## Area light (see `AreaLight3D`).
  const LIGHT_AREA = 3

  ## The light's energy multiplier.
  const LIGHT_PARAM_ENERGY = 0

  ## The light's indirect energy multiplier (final indirect energy is `LIGHT_PARAM_ENERGY` * `LIGHT_PARAM_INDIRECT_ENERGY`).
  const LIGHT_PARAM_INDIRECT_ENERGY = 1

  ## The light's volumetric fog energy multiplier (final volumetric fog energy is `LIGHT_PARAM_ENERGY` * `LIGHT_PARAM_VOLUMETRIC_FOG_ENERGY`).
  const LIGHT_PARAM_VOLUMETRIC_FOG_ENERGY = 2

  ## The light's influence on specularity.
  const LIGHT_PARAM_SPECULAR = 3

  ## The light's range.
  const LIGHT_PARAM_RANGE = 4

  ## The size of the light when using spot light or omni light. The angular size of the light when using directional light.
  const LIGHT_PARAM_SIZE = 5

  ## The light's attenuation.
  const LIGHT_PARAM_ATTENUATION = 6

  ## The spotlight's angle.
  const LIGHT_PARAM_SPOT_ANGLE = 7

  ## The spotlight's attenuation.
  const LIGHT_PARAM_SPOT_ATTENUATION = 8

  ## The maximum distance for shadow splits. Increasing this value will make directional shadows visible from further away, at the cost of lower overall shadow detail and performance (since more objects need to be included in the directional shadow rendering).
  const LIGHT_PARAM_SHADOW_MAX_DISTANCE = 9

  ## Proportion of shadow atlas occupied by the first split.
  const LIGHT_PARAM_SHADOW_SPLIT_1_OFFSET = 10

  ## Proportion of shadow atlas occupied by the second split.
  const LIGHT_PARAM_SHADOW_SPLIT_2_OFFSET = 11

  ## Proportion of shadow atlas occupied by the third split. The fourth split occupies the rest.
  const LIGHT_PARAM_SHADOW_SPLIT_3_OFFSET = 12

  ## Proportion of shadow max distance where the shadow will start to fade out.
  const LIGHT_PARAM_SHADOW_FADE_START = 13

  ## Normal bias used to offset shadow lookup by object normal. Can be used to fix self-shadowing artifacts.
  const LIGHT_PARAM_SHADOW_NORMAL_BIAS = 14

  ## Bias for the shadow lookup to fix self-shadowing artifacts.
  const LIGHT_PARAM_SHADOW_BIAS = 15

  ## Sets the size of the directional shadow pancake. The pancake offsets the start of the shadow's camera frustum to provide a higher effective depth resolution for the shadow. However, a high pancake size can cause artifacts in the shadows of large objects that are close to the edge of the frustum. Reducing the pancake size can help. Setting the size to `0` turns off the pancaking effect.
  const LIGHT_PARAM_SHADOW_PANCAKE_SIZE = 16

  ## The light's shadow opacity. Values lower than `1.0` make the light appear through shadows. This can be used to fake global illumination at a low performance cost.
  const LIGHT_PARAM_SHADOW_OPACITY = 17

  ## Blurs the edges of the shadow. Can be used to hide pixel artifacts in low resolution shadow maps. A high value can make shadows appear grainy and can cause other unwanted artifacts. Try to keep as near default as possible.
  const LIGHT_PARAM_SHADOW_BLUR = 18
  ## Select light param transmittance bias in `LightParam`. Compare against the named constant when interpreting the returned setting.
  const LIGHT_PARAM_TRANSMITTANCE_BIAS = 19

  ## Constant representing the intensity of the light, measured in Lumens when dealing with a `SpotLight3D` or `OmniLight3D`, or measured in Lux with a `DirectionalLight3D`. Only used when [member ProjectSettings.rendering/lights_and_shadows/use_physical_light_units] is `true`.
  const LIGHT_PARAM_INTENSITY = 20

  ## Blurs the edges of the contact shadow. `0.0` produces sharp shadows; higher values increase the noise magnitude.
  const LIGHT_PARAM_CONTACT_SHADOW_BLUR = 21

  ## Represents the size of the `LightParam` enum.
  const LIGHT_PARAM_MAX = 22

  ## Light is ignored when baking. This is the fastest mode, but the light will be taken into account when baking global illumination. This mode should generally be used for dynamic lights that change quickly, as the effect of global illumination is less noticeable on those lights.
  const LIGHT_BAKE_DISABLED = 0

  ## Light is taken into account in static baking (`VoxelGI`, `LightmapGI`, SDFGI (`Environment.sdfgi_enabled`)). The light can be moved around or modified, but its global illumination will not update in real-time. This is suitable for subtle changes (such as flickering torches), but generally not large changes such as toggling a light on and off.
  const LIGHT_BAKE_STATIC = 1

  ## Light is taken into account in dynamic baking (`VoxelGI` and SDFGI (`Environment.sdfgi_enabled`) only). The light can be moved around or modified with global illumination updating in real-time. The light's global illumination appearance will be slightly different compared to `LIGHT_BAKE_STATIC`. This has a greater performance cost compared to `LIGHT_BAKE_STATIC`. When using SDFGI, the update speed of dynamic lights is affected by [member ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights].
  const LIGHT_BAKE_DYNAMIC = 2

  ## Use a dual paraboloid shadow map for omni lights.
  const LIGHT_OMNI_SHADOW_DUAL_PARABOLOID = 0

  ## Use a cubemap shadow map for omni lights. Slower but better quality than dual paraboloid.
  const LIGHT_OMNI_SHADOW_CUBE = 1

  ## Use orthogonal shadow projection for directional light.
  const LIGHT_DIRECTIONAL_SHADOW_ORTHOGONAL = 0

  ## Use 2 splits for shadow projection when using directional light.
  const LIGHT_DIRECTIONAL_SHADOW_PARALLEL_2_SPLITS = 1

  ## Use 4 splits for shadow projection when using directional light.
  const LIGHT_DIRECTIONAL_SHADOW_PARALLEL_4_SPLITS = 2

  ## Use DirectionalLight3D in both sky rendering and scene lighting.
  const LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_AND_SKY = 0

  ## Only use DirectionalLight3D in scene lighting.
  const LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_ONLY = 1

  ## Only use DirectionalLight3D in sky rendering.
  const LIGHT_DIRECTIONAL_SKY_MODE_SKY_ONLY = 2

  ## Lowest shadow filtering quality (fastest). Soft shadows are not available with this quality setting, which means the `Light3D.shadow_blur` property is ignored if `Light3D.light_size` and `Light3D.light_angular_distance` is `0.0`.
  const SHADOW_QUALITY_HARD = 0

  ## Very low shadow filtering quality (faster). When using this quality setting, `Light3D.shadow_blur` is automatically multiplied by 0.75× to avoid introducing too much noise. This division only applies to lights whose `Light3D.light_size` or `Light3D.light_angular_distance` is `0.0`).
  const SHADOW_QUALITY_SOFT_VERY_LOW = 1

  ## Low shadow filtering quality (fast).
  const SHADOW_QUALITY_SOFT_LOW = 2

  ## Medium low shadow filtering quality (average).
  const SHADOW_QUALITY_SOFT_MEDIUM = 3

  ## High low shadow filtering quality (slow). When using this quality setting, `Light3D.shadow_blur` is automatically multiplied by 1.5× to better make use of the high sample count. This increased blur also improves the stability of dynamic object shadows. This multiplier only applies to lights whose `Light3D.light_size` or `Light3D.light_angular_distance` is `0.0`).
  const SHADOW_QUALITY_SOFT_HIGH = 4

  ## Highest low shadow filtering quality (slowest). When using this quality setting, `Light3D.shadow_blur` is automatically multiplied by 2× to better make use of the high sample count. This increased blur also improves the stability of dynamic object shadows. This multiplier only applies to lights whose `Light3D.light_size` or `Light3D.light_angular_distance` is `0.0`).
  const SHADOW_QUALITY_SOFT_ULTRA = 5

  ## Represents the size of the `ShadowQuality` enum.
  const SHADOW_QUALITY_MAX = 6

  ## Reflection probe will update reflections once and then stop.
  const REFLECTION_PROBE_UPDATE_ONCE = 0

  ## Reflection probe will update each frame. This mode is necessary to capture moving objects.
  const REFLECTION_PROBE_UPDATE_ALWAYS = 1

  ## Do not apply any ambient lighting inside the reflection probe's box defined by its size.
  const REFLECTION_PROBE_AMBIENT_DISABLED = 0

  ## Apply automatically-sourced environment lighting inside the reflection probe's box defined by its size.
  const REFLECTION_PROBE_AMBIENT_ENVIRONMENT = 1

  ## Apply custom ambient lighting inside the reflection probe's box defined by its size. See `reflection_probe_set_ambient_color` and `reflection_probe_set_ambient_energy`.
  const REFLECTION_PROBE_AMBIENT_COLOR = 2

  ## Albedo texture slot in a decal (`Decal.texture_albedo`).
  const DECAL_TEXTURE_ALBEDO = 0

  ## Normal map texture slot in a decal (`Decal.texture_normal`).
  const DECAL_TEXTURE_NORMAL = 1

  ## Occlusion/Roughness/Metallic texture slot in a decal (`Decal.texture_orm`).
  const DECAL_TEXTURE_ORM = 2

  ## Emission texture slot in a decal (`Decal.texture_emission`).
  const DECAL_TEXTURE_EMISSION = 3

  ## Represents the size of the `DecalTexture` enum.
  const DECAL_TEXTURE_MAX = 4

  ## Nearest-neighbor filter for decals (use for pixel art decals). No mipmaps are used for rendering, which means decals at a distance will look sharp but grainy. This has roughly the same performance cost as using mipmaps.
  const DECAL_FILTER_NEAREST = 0

  ## Linear filter for decals (use for non-pixel art decals). No mipmaps are used for rendering, which means decals at a distance will look smooth but blurry. This has roughly the same performance cost as using mipmaps.
  const DECAL_FILTER_LINEAR = 1

  ## Nearest-neighbor filter for decals (use for pixel art decals). Isotropic mipmaps are used for rendering, which means decals at a distance will look smooth but blurry. This has roughly the same performance cost as not using mipmaps.
  const DECAL_FILTER_NEAREST_MIPMAPS = 2

  ## Linear filter for decals (use for non-pixel art decals). Isotropic mipmaps are used for rendering, which means decals at a distance will look smooth but blurry. This has roughly the same performance cost as not using mipmaps.
  const DECAL_FILTER_LINEAR_MIPMAPS = 3

  ## Nearest-neighbor filter for decals (use for pixel art decals). Anisotropic mipmaps are used for rendering, which means decals at a distance will look smooth and sharp when viewed from oblique angles. This looks better compared to isotropic mipmaps, but is slower. The level of anisotropic filtering is defined by [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const DECAL_FILTER_NEAREST_MIPMAPS_ANISOTROPIC = 4

  ## Linear filter for decals (use for non-pixel art decals). Anisotropic mipmaps are used for rendering, which means decals at a distance will look smooth and sharp when viewed from oblique angles. This looks better compared to isotropic mipmaps, but is slower. The level of anisotropic filtering is defined by [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const DECAL_FILTER_LINEAR_MIPMAPS_ANISOTROPIC = 5

  ## Low `VoxelGI` rendering quality using 4 cones.
  const VOXEL_GI_QUALITY_LOW = 0

  ## High `VoxelGI` rendering quality using 6 cones.
  const VOXEL_GI_QUALITY_HIGH = 1

  ## 2D particles.
  const PARTICLES_MODE_2D = 0

  ## 3D particles.
  const PARTICLES_MODE_3D = 1

  ## Do not align particle transforms relative to the camera or velocity.
  const PARTICLES_TRANSFORM_ALIGN_DISABLED = 0

  ## Align each particle's Z axis to face the camera.
  const PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD = 1

  ## Align each particle's Y axis to the velocity vector.
  const PARTICLES_TRANSFORM_ALIGN_Y_TO_VELOCITY = 2

  ## Align each particle's Z axis to face the camera and Y axis to the velocity vector.
  const PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY = 3

  ## Billboard each particles around a local axis.
  const PARTICLES_TRANSFORM_ALIGN_LOCAL_BILLBOARD = 4

  ## Do not read from CUSTOM when performing billboarding.
  const PARTICLES_ALIGN_CHANNEL_FILTER_DISABLED = 0

  ## Read from `CUSTOM.x` when performing billboarding and use it as an angle, in radians.
  const PARTICLES_ALIGN_CHANNEL_FILTER_X = 1

  ## Read from `CUSTOM.y` when performing billboarding and use it as an angle, in radians.
  const PARTICLES_ALIGN_CHANNEL_FILTER_Y = 2

  ## Read from `CUSTOM.z` when performing billboarding and use it as an angle, in radians.
  const PARTICLES_ALIGN_CHANNEL_FILTER_Z = 3

  ## Read from `CUSTOM.w` when performing billboarding and use it as an angle, in radians.
  const PARTICLES_ALIGN_CHANNEL_FILTER_W = 4

  ## Use the X axis for local billboarding.
  const PARTICLES_ALIGN_AXIS_X = 0

  ## Use the Y axis for local billboarding.
  const PARTICLES_ALIGN_AXIS_Y = 1

  ## Particle starts at the specified position.
  const PARTICLES_EMIT_FLAG_POSITION = 1

  ## Particle starts with specified rotation and scale.
  const PARTICLES_EMIT_FLAG_ROTATION_SCALE = 2

  ## Particle starts with the specified velocity vector, which defines the emission direction and speed.
  const PARTICLES_EMIT_FLAG_VELOCITY = 4

  ## Particle starts with specified color.
  const PARTICLES_EMIT_FLAG_COLOR = 8

  ## Particle starts with specified `CUSTOM` data.
  const PARTICLES_EMIT_FLAG_CUSTOM = 16

  ## Draw particles in the order that they appear in the particles array.
  const PARTICLES_DRAW_ORDER_INDEX = 0

  ## Sort particles based on their lifetime. In other words, the particle with the highest lifetime is drawn at the front.
  const PARTICLES_DRAW_ORDER_LIFETIME = 1

  ## Sort particles based on the inverse of their lifetime. In other words, the particle with the lowest lifetime is drawn at the front.
  const PARTICLES_DRAW_ORDER_REVERSE_LIFETIME = 2

  ## Sort particles based on their distance to the camera.
  const PARTICLES_DRAW_ORDER_VIEW_DEPTH = 3

  ## Sphere attractor type for `GPUParticles3D` (see `GPUParticlesAttractorSphere3D`).
  const PARTICLES_COLLISION_TYPE_SPHERE_ATTRACT = 0

  ## Box attractor type for `GPUParticles3D` (see `GPUParticlesAttractorBox3D`).
  const PARTICLES_COLLISION_TYPE_BOX_ATTRACT = 1

  ## Vector field attractor type for `GPUParticles3D` (see `GPUParticlesAttractorVectorField3D`).
  const PARTICLES_COLLISION_TYPE_VECTOR_FIELD_ATTRACT = 2

  ## Sphere collision type for `GPUParticles3D` (see `GPUParticlesCollisionSphere3D`).
  const PARTICLES_COLLISION_TYPE_SPHERE_COLLIDE = 3

  ## Box collision type for `GPUParticles3D` (see `GPUParticlesCollisionBox3D`).
  const PARTICLES_COLLISION_TYPE_BOX_COLLIDE = 4

  ## Signed distance field collision type for `GPUParticles3D` (see `GPUParticlesCollisionSDF3D`).
  const PARTICLES_COLLISION_TYPE_SDF_COLLIDE = 5

  ## Heightfield collision type for `GPUParticles3D` (see `GPUParticlesCollisionHeightField3D`).
  const PARTICLES_COLLISION_TYPE_HEIGHTFIELD_COLLIDE = 6

  ## 256×256 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_256 = 0

  ## 512×512 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_512 = 1

  ## 1024×1024 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_1024 = 2

  ## 2048×2048 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_2048 = 3

  ## 4096×4096 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_4096 = 4

  ## 8192×8192 heightfield resolution for `GPUParticlesCollisionHeightField3D`.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_8192 = 5

  ## Represents the size of the `ParticlesCollisionHeightfieldResolution` enum.
  const PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_MAX = 6

  ## `FogVolume` will be shaped like an ellipsoid (stretched sphere).
  const FOG_VOLUME_SHAPE_ELLIPSOID = 0

  ## `FogVolume` will be shaped like a cone pointing upwards (in local coordinates). The cone's angle is set automatically to fill the size. The cone will be adjusted to fit within the size. Rotate the `FogVolume` node to reorient the cone. Non-uniform scaling via size is not supported (scale the `FogVolume` node instead).
  const FOG_VOLUME_SHAPE_CONE = 1

  ## `FogVolume` will be shaped like an upright cylinder (in local coordinates). Rotate the `FogVolume` node to reorient the cylinder. The cylinder will be adjusted to fit within the size. Non-uniform scaling via size is not supported (scale the `FogVolume` node instead).
  const FOG_VOLUME_SHAPE_CYLINDER = 2

  ## `FogVolume` will be shaped like a box.
  const FOG_VOLUME_SHAPE_BOX = 3

  ## `FogVolume` will have no shape, will cover the whole world and will not be culled.
  const FOG_VOLUME_SHAPE_WORLD = 4

  ## Represents the size of the `FogVolumeShape` enum.
  const FOG_VOLUME_SHAPE_MAX = 5

  ## Use bilinear scaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in undersampling while values greater than `1.0` will result in supersampling. A value of `1.0` disables scaling.
  const VIEWPORT_SCALING_3D_MODE_BILINEAR = 0

  ## Use AMD FidelityFX Super Resolution 1.0 upscaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using FSR. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` disables scaling.
  const VIEWPORT_SCALING_3D_MODE_FSR = 1

  ## Use AMD FidelityFX Super Resolution 2.2 upscaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using FSR2. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` will use FSR2 at native resolution as a TAA solution.
  const VIEWPORT_SCALING_3D_MODE_FSR2 = 2

  ## Use MetalFX spatial upscaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using MetalFX. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` disables scaling.
  const VIEWPORT_SCALING_3D_MODE_METALFX_SPATIAL = 3

  ## Use MetalFX temporal upscaling for the viewport's 3D buffer. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values less than `1.0` will result in the viewport being upscaled using MetalFX. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` will use MetalFX at native resolution as a TAA solution.
  const VIEWPORT_SCALING_3D_MODE_METALFX_TEMPORAL = 4

  ## Use nearest-neighbor filtering for the viewport's 3D buffer. This looks crisper than `VIEWPORT_SCALING_3D_MODE_BILINEAR` and has no additional rendering cost. The amount of scaling can be set using `Viewport.scaling_3d_scale`. Values greater than `1.0` are not supported and bilinear downsampling will be used instead. A value of `1.0` disables scaling.
  const VIEWPORT_SCALING_3D_MODE_NEAREST = 5

  ## Represents the size of the `ViewportScaling3DMode` enum.
  const VIEWPORT_SCALING_3D_MODE_MAX = 6

  ## Do not update the viewport's render target.
  const VIEWPORT_UPDATE_DISABLED = 0

  ## Update the viewport's render target once, then switch to `VIEWPORT_UPDATE_DISABLED`.
  const VIEWPORT_UPDATE_ONCE = 1

  ## Update the viewport's render target only when it is visible. This is the default value.
  const VIEWPORT_UPDATE_WHEN_VISIBLE = 2

  ## Update the viewport's render target only when its parent is visible.
  const VIEWPORT_UPDATE_WHEN_PARENT_VISIBLE = 3

  ## Always update the viewport's render target.
  const VIEWPORT_UPDATE_ALWAYS = 4

  ## Always clear the viewport's render target before drawing.
  const VIEWPORT_CLEAR_ALWAYS = 0

  ## Never clear the viewport's render target.
  const VIEWPORT_CLEAR_NEVER = 1

  ## Clear the viewport's render target on the next frame, then switch to `VIEWPORT_CLEAR_NEVER`.
  const VIEWPORT_CLEAR_ONLY_NEXT_FRAME = 2

  ## Disable rendering of 3D environment over 2D canvas.
  const VIEWPORT_ENVIRONMENT_DISABLED = 0

  ## Enable rendering of 3D environment over 2D canvas.
  const VIEWPORT_ENVIRONMENT_ENABLED = 1

  ## Inherit enable/disable value from parent. If the topmost parent is also set to `VIEWPORT_ENVIRONMENT_INHERIT`, then this has the same behavior as `VIEWPORT_ENVIRONMENT_ENABLED`.
  const VIEWPORT_ENVIRONMENT_INHERIT = 2

  ## Represents the size of the `ViewportEnvironmentMode` enum.
  const VIEWPORT_ENVIRONMENT_MAX = 3

  ## Do not oversize the 2D signed distance field. Occluders may disappear when touching the viewport's edges, and `GPUParticles3D` collision may stop working earlier than intended. This has the lowest GPU requirements.
  const VIEWPORT_SDF_OVERSIZE_100_PERCENT = 0

  ## 2D signed distance field covers 20% of the viewport's size outside the viewport on each side (top, right, bottom, left).
  const VIEWPORT_SDF_OVERSIZE_120_PERCENT = 1

  ## 2D signed distance field covers 50% of the viewport's size outside the viewport on each side (top, right, bottom, left).
  const VIEWPORT_SDF_OVERSIZE_150_PERCENT = 2

  ## 2D signed distance field covers 100% of the viewport's size outside the viewport on each side (top, right, bottom, left). This has the highest GPU requirements.
  const VIEWPORT_SDF_OVERSIZE_200_PERCENT = 3

  ## Represents the size of the `ViewportSDFOversize` enum.
  const VIEWPORT_SDF_OVERSIZE_MAX = 4

  ## Full resolution 2D signed distance field scale. This has the highest GPU requirements.
  const VIEWPORT_SDF_SCALE_100_PERCENT = 0

  ## Half resolution 2D signed distance field scale on each axis (25% of the viewport pixel count).
  const VIEWPORT_SDF_SCALE_50_PERCENT = 1

  ## Quarter resolution 2D signed distance field scale on each axis (6.25% of the viewport pixel count). This has the lowest GPU requirements.
  const VIEWPORT_SDF_SCALE_25_PERCENT = 2

  ## Represents the size of the `ViewportSDFScale` enum.
  const VIEWPORT_SDF_SCALE_MAX = 3

  ## Multisample antialiasing for 3D is disabled. This is the default value, and also the fastest setting.
  const VIEWPORT_MSAA_DISABLED = 0

  ## Multisample antialiasing uses 2 samples per pixel for 3D. This has a moderate impact on performance.
  const VIEWPORT_MSAA_2X = 1

  ## Multisample antialiasing uses 4 samples per pixel for 3D. This has a high impact on performance.
  const VIEWPORT_MSAA_4X = 2

  ## Multisample antialiasing uses 8 samples per pixel for 3D. This has a very high impact on performance. Likely unsupported on low-end and older hardware.
  const VIEWPORT_MSAA_8X = 3

  ## Represents the size of the `ViewportMSAA` enum.
  const VIEWPORT_MSAA_MAX = 4

  ## Anisotropic filtering is disabled.
  const VIEWPORT_ANISOTROPY_DISABLED = 0

  ## Use 2× anisotropic filtering.
  const VIEWPORT_ANISOTROPY_2X = 1

  ## Use 4× anisotropic filtering. This is the default value.
  const VIEWPORT_ANISOTROPY_4X = 2

  ## Use 8× anisotropic filtering.
  const VIEWPORT_ANISOTROPY_8X = 3

  ## Use 16× anisotropic filtering.
  const VIEWPORT_ANISOTROPY_16X = 4

  ## Represents the size of the `ViewportAnisotropicFiltering` enum.
  const VIEWPORT_ANISOTROPY_MAX = 5

  ## Do not perform any antialiasing in the full screen post-process.
  const VIEWPORT_SCREEN_SPACE_AA_DISABLED = 0

  ## Use fast approximate antialiasing. FXAA is a popular screen-space antialiasing method, which is fast but will make the image look blurry, especially at lower resolutions. It can still work relatively well at large resolutions such as 1440p and 4K.
  const VIEWPORT_SCREEN_SPACE_AA_FXAA = 1

  ## Use subpixel morphological antialiasing. SMAA may produce clearer results than FXAA, but at a slightly higher performance cost.
  const VIEWPORT_SCREEN_SPACE_AA_SMAA = 2

  ## Represents the size of the `ViewportScreenSpaceAA` enum.
  const VIEWPORT_SCREEN_SPACE_AA_MAX = 3

  ## Low occlusion culling BVH build quality (as defined by Embree). Results in the lowest CPU usage, but least effective culling.
  const VIEWPORT_OCCLUSION_BUILD_QUALITY_LOW = 0

  ## Medium occlusion culling BVH build quality (as defined by Embree).
  const VIEWPORT_OCCLUSION_BUILD_QUALITY_MEDIUM = 1

  ## High occlusion culling BVH build quality (as defined by Embree). Results in the highest CPU usage, but most effective culling.
  const VIEWPORT_OCCLUSION_BUILD_QUALITY_HIGH = 2

  ## Number of objects drawn in a single frame.
  const VIEWPORT_RENDER_INFO_OBJECTS_IN_FRAME = 0

  ## Number of points, lines, or triangles drawn in a single frame.
  const VIEWPORT_RENDER_INFO_PRIMITIVES_IN_FRAME = 1

  ## Number of draw calls during this frame.
  const VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME = 2

  ## Represents the size of the `ViewportRenderInfo` enum.
  const VIEWPORT_RENDER_INFO_MAX = 3

  ## Visible render pass (excluding shadows).
  const VIEWPORT_RENDER_INFO_TYPE_VISIBLE = 0

  ## Shadow render pass. Objects will be rendered several times depending on the number of amounts of lights with shadows and the number of directional shadow splits.
  const VIEWPORT_RENDER_INFO_TYPE_SHADOW = 1

  ## Canvas item rendering. This includes all 2D rendering.
  const VIEWPORT_RENDER_INFO_TYPE_CANVAS = 2

  ## Represents the size of the `ViewportRenderInfoType` enum.
  const VIEWPORT_RENDER_INFO_TYPE_MAX = 3

  ## Debug draw is disabled. Default setting.
  const VIEWPORT_DEBUG_DRAW_DISABLED = 0

  ## Objects are displayed without light information.
  const VIEWPORT_DEBUG_DRAW_UNSHADED = 1

  ## Objects are displayed with only light information.
  const VIEWPORT_DEBUG_DRAW_LIGHTING = 2

  ## Objects are displayed semi-transparent with additive blending so you can see where they are drawing over top of one another. A higher overdraw (represented by brighter colors) means you are wasting performance on drawing pixels that are being hidden behind others.
  const VIEWPORT_DEBUG_DRAW_OVERDRAW = 3

  ## Debug draw draws objects in wireframe.
  const VIEWPORT_DEBUG_DRAW_WIREFRAME = 4

  ## Normal buffer is drawn instead of regular scene so you can see the per-pixel normals that will be used by post-processing effects.
  const VIEWPORT_DEBUG_DRAW_NORMAL_BUFFER = 5

  ## Objects are displayed with only the albedo value from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const VIEWPORT_DEBUG_DRAW_VOXEL_GI_ALBEDO = 6

  ## Objects are displayed with only the lighting value from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const VIEWPORT_DEBUG_DRAW_VOXEL_GI_LIGHTING = 7

  ## Objects are displayed with only the emission color from `VoxelGI`s. Requires at least one visible `VoxelGI` node that has been baked to have a visible effect.
  const VIEWPORT_DEBUG_DRAW_VOXEL_GI_EMISSION = 8

  ## Draws the shadow atlas that stores shadows from `OmniLight3D`s and `SpotLight3D`s in the upper left quadrant of the `Viewport`.
  const VIEWPORT_DEBUG_DRAW_SHADOW_ATLAS = 9

  ## Draws the shadow atlas that stores shadows from `DirectionalLight3D`s in the upper left quadrant of the `Viewport`.
  const VIEWPORT_DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS = 10

  ## Draws the estimated scene luminance. This is a 1×1 texture that is generated when autoexposure is enabled to control the scene's exposure.
  const VIEWPORT_DEBUG_DRAW_SCENE_LUMINANCE = 11

  ## Draws the screen space ambient occlusion texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have `Environment.ssao_enabled` set in your `WorldEnvironment`.
  const VIEWPORT_DEBUG_DRAW_SSAO = 12

  ## Draws the screen space indirect lighting texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have `Environment.ssil_enabled` set in your `WorldEnvironment`.
  const VIEWPORT_DEBUG_DRAW_SSIL = 13

  ## Colors each PSSM split for the `DirectionalLight3D`s in the scene a different color so you can see where the splits are. In order (from closest to furthest from the camera), they are colored red, green, blue, and yellow.
  const VIEWPORT_DEBUG_DRAW_PSSM_SPLITS = 14

  ## Draws the decal atlas that stores decal textures from `Decal`s.
  const VIEWPORT_DEBUG_DRAW_DECAL_ATLAS = 15

  ## Draws SDFGI cascade data. This is the data structure that is used to bounce lighting against and create reflections.
  const VIEWPORT_DEBUG_DRAW_SDFGI = 16

  ## Draws SDFGI probe data. This is the data structure that is used to give indirect lighting dynamic objects moving within the scene.
  const VIEWPORT_DEBUG_DRAW_SDFGI_PROBES = 17

  ## Draws the global illumination buffer from `VoxelGI` or SDFGI. Requires `VoxelGI` (at least one visible baked VoxelGI node) or SDFGI (`Environment.sdfgi_enabled`) to be enabled to have a visible effect.
  const VIEWPORT_DEBUG_DRAW_GI_BUFFER = 18

  ## Disable mesh LOD. All meshes are drawn with full detail, which can be used to compare performance.
  const VIEWPORT_DEBUG_DRAW_DISABLE_LOD = 19

  ## Draws the `OmniLight3D` cluster. Clustering determines where lights are positioned in screen-space, which allows the engine to only process these portions of the screen for lighting.
  const VIEWPORT_DEBUG_DRAW_CLUSTER_OMNI_LIGHTS = 20

  ## Draws the `SpotLight3D` cluster. Clustering determines where lights are positioned in screen-space, which allows the engine to only process these portions of the screen for lighting.
  const VIEWPORT_DEBUG_DRAW_CLUSTER_SPOT_LIGHTS = 21

  ## Draws the `Decal` cluster. Clustering determines where decals are positioned in screen-space, which allows the engine to only process these portions of the screen for decals.
  const VIEWPORT_DEBUG_DRAW_CLUSTER_DECALS = 22

  ## Draws the `ReflectionProbe` cluster. Clustering determines where reflection probes are positioned in screen-space, which allows the engine to only process these portions of the screen for reflection probes.
  const VIEWPORT_DEBUG_DRAW_CLUSTER_REFLECTION_PROBES = 23

  ## Draws the occlusion culling buffer. This low-resolution occlusion culling buffer is rasterized on the CPU and is used to check whether instances are occluded by other objects.
  const VIEWPORT_DEBUG_DRAW_OCCLUDERS = 24

  ## Draws the motion vectors buffer. This is used by temporal antialiasing to correct for motion that occurs during gameplay.
  const VIEWPORT_DEBUG_DRAW_MOTION_VECTORS = 25

  ## Internal buffer is drawn instead of regular scene so you can see the per-pixel output that will be used by post-processing effects.
  const VIEWPORT_DEBUG_DRAW_INTERNAL_BUFFER = 26

  ## Variable rate shading is disabled.
  const VIEWPORT_VRS_DISABLED = 0

  ## Variable rate shading uses a texture. Note, for stereoscopic use a texture atlas with a texture for each view.
  const VIEWPORT_VRS_TEXTURE = 1

  ## Variable rate shading texture is supplied by the primary `XRInterface`. Note that this may override the update mode.
  const VIEWPORT_VRS_XR = 2

  ## Represents the size of the `ViewportVRSMode` enum.
  const VIEWPORT_VRS_MAX = 3

  ## The input texture for variable rate shading will not be processed.
  const VIEWPORT_VRS_UPDATE_DISABLED = 0

  ## The input texture for variable rate shading will be processed once.
  const VIEWPORT_VRS_UPDATE_ONCE = 1

  ## The input texture for variable rate shading will be processed each frame.
  const VIEWPORT_VRS_UPDATE_ALWAYS = 2

  ## Represents the size of the `ViewportVRSUpdateMode` enum.
  const VIEWPORT_VRS_UPDATE_MAX = 3

  ## Automatically selects the appropriate process mode based on your sky shader. If your shader uses `TIME` or `POSITION`, this will use `SKY_MODE_REALTIME`. If your shader uses any of the `LIGHT_*` variables or any custom uniforms, this uses `SKY_MODE_INCREMENTAL`. Otherwise, this defaults to `SKY_MODE_QUALITY`.
  const SKY_MODE_AUTOMATIC = 0

  ## Uses high quality importance sampling to process the radiance map. In general, this results in much higher quality than `SKY_MODE_REALTIME` but takes much longer to generate. This should not be used if you plan on changing the sky at runtime. If you are finding that the reflection is not blurry enough and is showing sparkles or fireflies, try increasing [member ProjectSettings.rendering/reflections/sky_reflections/ggx_samples].
  const SKY_MODE_QUALITY = 1

  ## Uses the same high quality importance sampling to process the radiance map as `SKY_MODE_QUALITY`, but updates over several frames. The number of frames is determined by [member ProjectSettings.rendering/reflections/sky_reflections/roughness_layers]. Use this when you need highest quality radiance maps, but have a sky that updates slowly.
  const SKY_MODE_INCREMENTAL = 2

  ## Uses the fast filtering algorithm to process the radiance map. In general this results in lower quality, but substantially faster run times. If you need better quality, but still need to update the sky every frame, consider turning on [member ProjectSettings.rendering/reflections/sky_reflections/fast_filter_high_quality].
  const SKY_MODE_REALTIME = 3

  ## The rendering effect requires the color buffer to be resolved if MSAA is enabled.
  const COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_COLOR = 1

  ## The rendering effect requires the depth buffer to be resolved if MSAA is enabled.
  const COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_DEPTH = 2

  ## The rendering effect requires motion vectors to be produced.
  const COMPOSITOR_EFFECT_FLAG_NEEDS_MOTION_VECTORS = 4

  ## The rendering effect requires normals and roughness g-buffer to be produced (Forward+ only).
  const COMPOSITOR_EFFECT_FLAG_NEEDS_ROUGHNESS = 8

  ## The rendering effect requires specular data to be separated out (Forward+ only).
  const COMPOSITOR_EFFECT_FLAG_NEEDS_SEPARATE_SPECULAR = 16

  ## The callback is called before our opaque rendering pass, but after depth prepass (if applicable).
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_OPAQUE = 0

  ## The callback is called after our opaque rendering pass, but before our sky is rendered.
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_OPAQUE = 1

  ## The callback is called after our sky is rendered, but before our back buffers are created (and if enabled, before subsurface scattering and/or screen space reflections).
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_SKY = 2

  ## The callback is called before our transparent rendering pass, but after our sky is rendered and we've created our back buffers.
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT = 3

  ## The callback is called after our transparent rendering pass, but before any built-in post-processing effects and output to our render target.
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_TRANSPARENT = 4
  ## Select compositor effect callback type any in `CompositorEffectCallbackType`. Compare against the named constant when interpreting the returned setting.
  const COMPOSITOR_EFFECT_CALLBACK_TYPE_ANY = -1

  ## Use the clear color as background.
  const ENV_BG_CLEAR_COLOR = 0

  ## Use a specified color as the background.
  const ENV_BG_COLOR = 1

  ## Use a sky resource for the background.
  const ENV_BG_SKY = 2

  ## Use a specified canvas layer as the background. This can be useful for instantiating a 2D scene in a 3D world.
  const ENV_BG_CANVAS = 3

  ## Do not clear the background, use whatever was rendered last frame as the background.
  const ENV_BG_KEEP = 4

  ## Displays a camera feed in the background.
  const ENV_BG_CAMERA_FEED = 5

  ## Represents the size of the `EnvironmentBG` enum.
  const ENV_BG_MAX = 6

  ## Gather ambient light from whichever source is specified as the background.
  const ENV_AMBIENT_SOURCE_BG = 0

  ## Disable ambient light.
  const ENV_AMBIENT_SOURCE_DISABLED = 1

  ## Specify a specific `Color` for ambient light.
  const ENV_AMBIENT_SOURCE_COLOR = 2

  ## Gather ambient light from the `Sky` regardless of what the background is.
  const ENV_AMBIENT_SOURCE_SKY = 3

  ## Use the background for reflections.
  const ENV_REFLECTION_SOURCE_BG = 0

  ## Disable reflections.
  const ENV_REFLECTION_SOURCE_DISABLED = 1

  ## Use the `Sky` for reflections regardless of what the background is.
  const ENV_REFLECTION_SOURCE_SKY = 2

  ## Adds the glow effect to the scene.
  const ENV_GLOW_BLEND_MODE_ADDITIVE = 0

  ## Adds the glow effect to the scene after modifying the glow influence based on the scene value; dark values will be highly influenced by glow and bright values will not be influenced by glow. This approach avoids bright values becoming overly bright from the glow effect. `Environment.tonemap_white` is used to determine the maximum scene value where the glow should have no influence. When `Environment.tonemap_mode` is set to `Environment.TONE_MAPPER_LINEAR` and `Viewport.use_hdr_2d` is `true`, the parent window's `Window.get_output_max_linear_value` will be used as the maximum scene value.
  const ENV_GLOW_BLEND_MODE_SCREEN = 1

  ## Adds the glow effect to the tonemapped image after modifying the glow influence based on the image value; dark values and bright values will not be influenced by glow and mid-range values will be highly influenced by glow. This approach avoids bright values becoming overly bright from the glow effect. The glow will have the largest influence on image values of `0.25` and will have no influence when applied to image values greater than `1.0`.
  const ENV_GLOW_BLEND_MODE_SOFTLIGHT = 2

  ## Replaces all pixels' color by the glow effect. This can be used to simulate a full-screen blur effect by tweaking the glow parameters to match the original image's brightness or to preview glow configuration in the editor.
  const ENV_GLOW_BLEND_MODE_REPLACE = 3

  ## Mixes the glow image with the scene image. Best used with `Environment.glow_bloom` to avoid darkening the scene.
  const ENV_GLOW_BLEND_MODE_MIX = 4

  ## Use a physically-based fog model defined primarily by fog density.
  const ENV_FOG_MODE_EXPONENTIAL = 0

  ## Use a simple fog model defined by start and end positions and a custom curve. While not physically accurate, this model can be useful when you need more artistic control.
  const ENV_FOG_MODE_DEPTH = 1

  ## Does not modify color data, resulting in a linear tonemapping curve which unnaturally clips bright values, causing bright lighting to look blown out. The simplest and fastest tonemapper.
  const ENV_TONE_MAPPER_LINEAR = 0

  ## A simple tonemapping curve that rolls off bright values to prevent clipping. This results in an image that can appear dull and low contrast. Slower than `ENV_TONE_MAPPER_LINEAR`.
  const ENV_TONE_MAPPER_REINHARD = 1

  ## Uses a film-like tonemapping curve to prevent clipping of bright values and provide better contrast than `ENV_TONE_MAPPER_REINHARD`. Slightly slower than `ENV_TONE_MAPPER_REINHARD`.
  const ENV_TONE_MAPPER_FILMIC = 2

  ## Uses a high-contrast film-like tonemapping curve and desaturates bright values for a more realistic appearance. Slightly slower than `ENV_TONE_MAPPER_FILMIC`.
  const ENV_TONE_MAPPER_ACES = 3

  ## Uses an adjustable film-like tonemapping curve and desaturates bright values for a more realistic appearance. Better than other tonemappers at maintaining the hue of colors as they become brighter. The slowest tonemapping option.
  const ENV_TONE_MAPPER_AGX = 4

  ## Lowest quality of roughness filter for screen-space reflections. Rough materials will not have blurrier screen-space reflections compared to smooth (non-rough) materials. This is the fastest option.
  const ENV_SSR_ROUGHNESS_QUALITY_DISABLED = 0

  ## Low quality of roughness filter for screen-space reflections.
  const ENV_SSR_ROUGHNESS_QUALITY_LOW = 1

  ## Medium quality of roughness filter for screen-space reflections.
  const ENV_SSR_ROUGHNESS_QUALITY_MEDIUM = 2

  ## High quality of roughness filter for screen-space reflections. This is the slowest option.
  const ENV_SSR_ROUGHNESS_QUALITY_HIGH = 3

  ## Lowest quality of screen-space ambient occlusion.
  const ENV_SSAO_QUALITY_VERY_LOW = 0

  ## Low quality screen-space ambient occlusion.
  const ENV_SSAO_QUALITY_LOW = 1

  ## Medium quality screen-space ambient occlusion.
  const ENV_SSAO_QUALITY_MEDIUM = 2

  ## High quality screen-space ambient occlusion.
  const ENV_SSAO_QUALITY_HIGH = 3

  ## Highest quality screen-space ambient occlusion. Uses the adaptive target setting which can be dynamically adjusted to smoothly balance performance and visual quality.
  const ENV_SSAO_QUALITY_ULTRA = 4

  ## Lowest quality of screen-space indirect lighting.
  const ENV_SSIL_QUALITY_VERY_LOW = 0

  ## Low quality screen-space indirect lighting.
  const ENV_SSIL_QUALITY_LOW = 1

  ## High quality screen-space indirect lighting.
  const ENV_SSIL_QUALITY_MEDIUM = 2

  ## High quality screen-space indirect lighting.
  const ENV_SSIL_QUALITY_HIGH = 3

  ## Highest quality screen-space indirect lighting. Uses the adaptive target setting which can be dynamically adjusted to smoothly balance performance and visual quality.
  const ENV_SSIL_QUALITY_ULTRA = 4

  ## Use 50% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be twice as short as they are wide. This allows providing increased GI detail and reduced light leaking with thin floors and ceilings. This is usually the best choice for scenes that don't feature much verticality.
  const ENV_SDFGI_Y_SCALE_50_PERCENT = 0

  ## Use 75% scale for SDFGI on the Y (vertical) axis. This is a balance between the 50% and 100% SDFGI Y scales.
  const ENV_SDFGI_Y_SCALE_75_PERCENT = 1

  ## Use 100% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be as tall as they are wide. This is usually the best choice for highly vertical scenes. The downside is that light leaking may become more noticeable with thin floors and ceilings.
  const ENV_SDFGI_Y_SCALE_100_PERCENT = 2

  ## Throw 4 rays per frame when converging SDFGI. This has the lowest GPU requirements, but creates the most noisy result.
  const ENV_SDFGI_RAY_COUNT_4 = 0

  ## Throw 8 rays per frame when converging SDFGI.
  const ENV_SDFGI_RAY_COUNT_8 = 1

  ## Throw 16 rays per frame when converging SDFGI.
  const ENV_SDFGI_RAY_COUNT_16 = 2

  ## Throw 32 rays per frame when converging SDFGI.
  const ENV_SDFGI_RAY_COUNT_32 = 3

  ## Throw 64 rays per frame when converging SDFGI.
  const ENV_SDFGI_RAY_COUNT_64 = 4

  ## Throw 96 rays per frame when converging SDFGI. This has high GPU requirements.
  const ENV_SDFGI_RAY_COUNT_96 = 5

  ## Throw 128 rays per frame when converging SDFGI. This has very high GPU requirements, but creates the least noisy result.
  const ENV_SDFGI_RAY_COUNT_128 = 6

  ## Represents the size of the `EnvironmentSDFGIRayCount` enum.
  const ENV_SDFGI_RAY_COUNT_MAX = 7

  ## Converge SDFGI over 5 frames. This is the most responsive, but creates the most noisy result with a given ray count.
  const ENV_SDFGI_CONVERGE_IN_5_FRAMES = 0

  ## Configure SDFGI to fully converge over 10 frames.
  const ENV_SDFGI_CONVERGE_IN_10_FRAMES = 1

  ## Configure SDFGI to fully converge over 15 frames.
  const ENV_SDFGI_CONVERGE_IN_15_FRAMES = 2

  ## Configure SDFGI to fully converge over 20 frames.
  const ENV_SDFGI_CONVERGE_IN_20_FRAMES = 3

  ## Configure SDFGI to fully converge over 25 frames.
  const ENV_SDFGI_CONVERGE_IN_25_FRAMES = 4

  ## Configure SDFGI to fully converge over 30 frames. This is the least responsive, but creates the least noisy result with a given ray count.
  const ENV_SDFGI_CONVERGE_IN_30_FRAMES = 5

  ## Represents the size of the `EnvironmentSDFGIFramesToConverge` enum.
  const ENV_SDFGI_CONVERGE_MAX = 6

  ## Update indirect light from dynamic lights in SDFGI over 1 frame. This is the most responsive, but has the highest GPU requirements.
  const ENV_SDFGI_UPDATE_LIGHT_IN_1_FRAME = 0

  ## Update indirect light from dynamic lights in SDFGI over 2 frames.
  const ENV_SDFGI_UPDATE_LIGHT_IN_2_FRAMES = 1

  ## Update indirect light from dynamic lights in SDFGI over 4 frames.
  const ENV_SDFGI_UPDATE_LIGHT_IN_4_FRAMES = 2

  ## Update indirect light from dynamic lights in SDFGI over 8 frames.
  const ENV_SDFGI_UPDATE_LIGHT_IN_8_FRAMES = 3

  ## Update indirect light from dynamic lights in SDFGI over 16 frames. This is the least responsive, but has the lowest GPU requirements.
  const ENV_SDFGI_UPDATE_LIGHT_IN_16_FRAMES = 4

  ## Represents the size of the `EnvironmentSDFGIFramesToUpdateLight` enum.
  const ENV_SDFGI_UPDATE_LIGHT_MAX = 5

  ## Disables subsurface scattering entirely, even on materials that have `BaseMaterial3D.subsurf_scatter_enabled` set to `true`. This has the lowest GPU requirements.
  const SUB_SURFACE_SCATTERING_QUALITY_DISABLED = 0

  ## Low subsurface scattering quality.
  const SUB_SURFACE_SCATTERING_QUALITY_LOW = 1

  ## Medium subsurface scattering quality.
  const SUB_SURFACE_SCATTERING_QUALITY_MEDIUM = 2

  ## High subsurface scattering quality. This has the highest GPU requirements.
  const SUB_SURFACE_SCATTERING_QUALITY_HIGH = 3

  ## Calculate the DOF blur using a box filter. The fastest option, but results in obvious lines in blur pattern.
  const DOF_BOKEH_BOX = 0

  ## Calculates DOF blur using a hexagon shaped filter.
  const DOF_BOKEH_HEXAGON = 1

  ## Calculates DOF blur using a circle shaped filter. Best quality and most realistic, but slowest. Use only for areas where a lot of performance can be dedicated to post-processing (e.g. cutscenes).
  const DOF_BOKEH_CIRCLE = 2

  ## Lowest quality DOF blur. This is the fastest setting, but you may be able to see filtering artifacts.
  const DOF_BLUR_QUALITY_VERY_LOW = 0

  ## Low quality DOF blur.
  const DOF_BLUR_QUALITY_LOW = 1

  ## Medium quality DOF blur.
  const DOF_BLUR_QUALITY_MEDIUM = 2

  ## Highest quality DOF blur. Results in the smoothest looking blur by taking the most samples, but is also significantly slower.
  const DOF_BLUR_QUALITY_HIGH = 3

  ## The instance does not have a type.
  const INSTANCE_NONE = 0

  ## The instance is a mesh.
  const INSTANCE_MESH = 1

  ## The instance is a multimesh.
  const INSTANCE_MULTIMESH = 2

  ## The instance is a particle emitter.
  const INSTANCE_PARTICLES = 3

  ## The instance is a GPUParticles collision shape.
  const INSTANCE_PARTICLES_COLLISION = 4

  ## The instance is a light.
  const INSTANCE_LIGHT = 5

  ## The instance is a reflection probe.
  const INSTANCE_REFLECTION_PROBE = 6

  ## The instance is a decal.
  const INSTANCE_DECAL = 7

  ## The instance is a VoxelGI.
  const INSTANCE_VOXEL_GI = 8

  ## The instance is a lightmap.
  const INSTANCE_LIGHTMAP = 9

  ## The instance is an occlusion culling occluder.
  const INSTANCE_OCCLUDER = 10

  ## The instance is a visible on-screen notifier.
  const INSTANCE_VISIBLITY_NOTIFIER = 11

  ## The instance is a fog volume.
  const INSTANCE_FOG_VOLUME = 12

  ## Represents the size of the `InstanceType` enum.
  const INSTANCE_MAX = 13

  ## A combination of the flags of geometry instances (mesh, multimesh, immediate and particles).
  const INSTANCE_GEOMETRY_MASK = 14

  ## Allows the instance to be used in baked lighting.
  const INSTANCE_FLAG_USE_BAKED_LIGHT = 0

  ## Allows the instance to be used with dynamic global illumination.
  const INSTANCE_FLAG_USE_DYNAMIC_GI = 1

  ## When set, manually requests to draw geometry on next frame.
  const INSTANCE_FLAG_DRAW_NEXT_FRAME_IF_VISIBLE = 2

  ## Always draw, even if the instance would be culled by occlusion culling. Does not affect view frustum culling.
  const INSTANCE_FLAG_IGNORE_OCCLUSION_CULLING = 3

  ## Represents the size of the `InstanceFlags` enum.
  const INSTANCE_FLAG_MAX = 4

  ## Disable shadows from this instance.
  const SHADOW_CASTING_SETTING_OFF = 0

  ## Cast shadows from this instance.
  const SHADOW_CASTING_SETTING_ON = 1

  ## Disable backface culling when rendering the shadow of the object. This is slightly slower but may result in more correct shadows.
  const SHADOW_CASTING_SETTING_DOUBLE_SIDED = 2

  ## Only render the shadows from the object. The object itself will not be drawn.
  const SHADOW_CASTING_SETTING_SHADOWS_ONLY = 3

  ## Disable visibility range fading for the given instance.
  const VISIBILITY_RANGE_FADE_DISABLED = 0

  ## Fade-out the given instance when it approaches its visibility range limits.
  const VISIBILITY_RANGE_FADE_SELF = 1

  ## Fade-in the given instance's dependencies when reaching its visibility range limits.
  const VISIBILITY_RANGE_FADE_DEPENDENCIES = 2

  ## Index of `Image` in array of `Image`s returned by `bake_render_uv2`. Image uses `Image.FORMAT_RGBA8` and contains albedo color in the `.rgb` channels and alpha in the `.a` channel.
  const BAKE_CHANNEL_ALBEDO_ALPHA = 0

  ## Index of `Image` in array of `Image`s returned by `bake_render_uv2`. Image uses `Image.FORMAT_RGBA8` and contains the per-pixel normal of the object in the `.rgb` channels and nothing in the `.a` channel. The per-pixel normal is encoded as `normal * 0.5 + 0.5`.
  const BAKE_CHANNEL_NORMAL = 1

  ## Index of `Image` in array of `Image`s returned by `bake_render_uv2`. Image uses `Image.FORMAT_RGBA8` and contains ambient occlusion (from material and decals only) in the `.r` channel, roughness in the `.g` channel, metallic in the `.b` channel and sub surface scattering amount in the `.a` channel.
  const BAKE_CHANNEL_ORM = 2

  ## Index of `Image` in array of `Image`s returned by `bake_render_uv2`. Image uses `Image.FORMAT_RGBAH` and contains emission color in the `.rgb` channels and nothing in the `.a` channel.
  const BAKE_CHANNEL_EMISSION = 3

  ## Diffuse canvas texture (`CanvasTexture.diffuse_texture`).
  const CANVAS_TEXTURE_CHANNEL_DIFFUSE = 0

  ## Normal map canvas texture (`CanvasTexture.normal_texture`).
  const CANVAS_TEXTURE_CHANNEL_NORMAL = 1

  ## Specular map canvas texture (`CanvasTexture.specular_texture`).
  const CANVAS_TEXTURE_CHANNEL_SPECULAR = 2

  ## The nine patch gets stretched where needed.
  const NINE_PATCH_STRETCH = 0

  ## The nine patch gets filled with tiles where needed.
  const NINE_PATCH_TILE = 1

  ## The nine patch gets filled with tiles where needed and stretches them a bit if needed.
  const NINE_PATCH_TILE_FIT = 2

  ## Uses the default filter mode for this `Viewport`.
  const CANVAS_ITEM_TEXTURE_FILTER_DEFAULT = 0

  ## The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up close, and grainy from a distance (due to mipmaps not being sampled).
  const CANVAS_ITEM_TEXTURE_FILTER_NEAREST = 1

  ## The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up close, and grainy from a distance (due to mipmaps not being sampled).
  const CANVAS_ITEM_TEXTURE_FILTER_LINEAR = 2

  ## The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look pixelated from up close, and smooth from a distance.
  const CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS = 3

  ## The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look smooth from up close, and smooth from a distance.
  const CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS = 4

  ## The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look pixelated from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC = 5

  ## The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look smooth from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC = 6

  ## Max value for `CanvasItemTextureFilter` enum.
  const CANVAS_ITEM_TEXTURE_FILTER_MAX = 7

  ## Uses the default repeat mode for this `Viewport`.
  const CANVAS_ITEM_TEXTURE_REPEAT_DEFAULT = 0

  ## Disables textures repeating. Instead, when reading UVs outside the 0-1 range, the value will be clamped to the edge of the texture, resulting in a stretched out look at the borders of the texture.
  const CANVAS_ITEM_TEXTURE_REPEAT_DISABLED = 1

  ## Enables the texture to repeat when UV coordinates are outside the 0-1 range. If using one of the linear filtering modes, this can result in artifacts at the edges of a texture when the sampler filters across the edges of the texture.
  const CANVAS_ITEM_TEXTURE_REPEAT_ENABLED = 2

  ## Flip the texture when repeating so that the edge lines up instead of abruptly changing.
  const CANVAS_ITEM_TEXTURE_REPEAT_MIRROR = 3

  ## Max value for `CanvasItemTextureRepeat` enum.
  const CANVAS_ITEM_TEXTURE_REPEAT_MAX = 4

  ## Child draws over parent and is not clipped.
  const CANVAS_GROUP_MODE_DISABLED = 0

  ## Parent is used for the purposes of clipping only. Child is clipped to the parent's visible area, parent is not drawn.
  const CANVAS_GROUP_MODE_CLIP_ONLY = 1

  ## Parent is used for clipping child, but parent is also drawn underneath child as normal before clipping child to its visible area.
  const CANVAS_GROUP_MODE_CLIP_AND_DRAW = 2
  ## Select canvas group mode transparent in `CanvasGroupMode`. Compare against the named constant when interpreting the returned setting.
  const CANVAS_GROUP_MODE_TRANSPARENT = 3

  ## 2D point light (see `PointLight2D`).
  const CANVAS_LIGHT_MODE_POINT = 0

  ## 2D directional (sun/moon) light (see `DirectionalLight2D`).
  const CANVAS_LIGHT_MODE_DIRECTIONAL = 1

  ## Adds light color additive to the canvas.
  const CANVAS_LIGHT_BLEND_MODE_ADD = 0

  ## Adds light color subtractive to the canvas.
  const CANVAS_LIGHT_BLEND_MODE_SUB = 1

  ## The light adds color depending on transparency.
  const CANVAS_LIGHT_BLEND_MODE_MIX = 2

  ## Do not apply a filter to canvas light shadows.
  const CANVAS_LIGHT_FILTER_NONE = 0

  ## Use PCF5 filtering to filter canvas light shadows.
  const CANVAS_LIGHT_FILTER_PCF5 = 1

  ## Use PCF13 filtering to filter canvas light shadows.
  const CANVAS_LIGHT_FILTER_PCF13 = 2

  ## Max value of the `CanvasLightShadowFilter` enum.
  const CANVAS_LIGHT_FILTER_MAX = 3

  ## Culling of the canvas occluder is disabled.
  const CANVAS_OCCLUDER_POLYGON_CULL_DISABLED = 0

  ## Culling of the canvas occluder is clockwise.
  const CANVAS_OCCLUDER_POLYGON_CULL_CLOCKWISE = 1

  ## Culling of the canvas occluder is counterclockwise.
  const CANVAS_OCCLUDER_POLYGON_CULL_COUNTER_CLOCKWISE = 2

  ## Boolean global shader parameter (`global uniform bool ...`).
  const GLOBAL_VAR_TYPE_BOOL = 0

  ## 2-dimensional boolean vector global shader parameter (`global uniform bvec2 ...`).
  const GLOBAL_VAR_TYPE_BVEC2 = 1

  ## 3-dimensional boolean vector global shader parameter (`global uniform bvec3 ...`).
  const GLOBAL_VAR_TYPE_BVEC3 = 2

  ## 4-dimensional boolean vector global shader parameter (`global uniform bvec4 ...`).
  const GLOBAL_VAR_TYPE_BVEC4 = 3

  ## Integer global shader parameter (`global uniform int ...`).
  const GLOBAL_VAR_TYPE_INT = 4

  ## 2-dimensional integer vector global shader parameter (`global uniform ivec2 ...`).
  const GLOBAL_VAR_TYPE_IVEC2 = 5

  ## 3-dimensional integer vector global shader parameter (`global uniform ivec3 ...`).
  const GLOBAL_VAR_TYPE_IVEC3 = 6

  ## 4-dimensional integer vector global shader parameter (`global uniform ivec4 ...`).
  const GLOBAL_VAR_TYPE_IVEC4 = 7

  ## 2-dimensional integer rectangle global shader parameter (`global uniform ivec4 ...`). Equivalent to `GLOBAL_VAR_TYPE_IVEC4` in shader code, but exposed as a `Rect2i` in the editor UI.
  const GLOBAL_VAR_TYPE_RECT2I = 8

  ## Unsigned integer global shader parameter (`global uniform uint ...`).
  const GLOBAL_VAR_TYPE_UINT = 9

  ## 2-dimensional unsigned integer vector global shader parameter (`global uniform uvec2 ...`).
  const GLOBAL_VAR_TYPE_UVEC2 = 10

  ## 3-dimensional unsigned integer vector global shader parameter (`global uniform uvec3 ...`).
  const GLOBAL_VAR_TYPE_UVEC3 = 11

  ## 4-dimensional unsigned integer vector global shader parameter (`global uniform uvec4 ...`).
  const GLOBAL_VAR_TYPE_UVEC4 = 12

  ## Single-precision floating-point global shader parameter (`global uniform float ...`).
  const GLOBAL_VAR_TYPE_FLOAT = 13

  ## 2-dimensional floating-point vector global shader parameter (`global uniform vec2 ...`).
  const GLOBAL_VAR_TYPE_VEC2 = 14

  ## 3-dimensional floating-point vector global shader parameter (`global uniform vec3 ...`).
  const GLOBAL_VAR_TYPE_VEC3 = 15

  ## 4-dimensional floating-point vector global shader parameter (`global uniform vec4 ...`).
  const GLOBAL_VAR_TYPE_VEC4 = 16

  ## Color global shader parameter (`global uniform vec4 ...`). Equivalent to `GLOBAL_VAR_TYPE_VEC4` in shader code, but exposed as a `Color` in the editor UI.
  const GLOBAL_VAR_TYPE_COLOR = 17

  ## 2-dimensional floating-point rectangle global shader parameter (`global uniform vec4 ...`). Equivalent to `GLOBAL_VAR_TYPE_VEC4` in shader code, but exposed as a `Rect2` in the editor UI.
  const GLOBAL_VAR_TYPE_RECT2 = 18

  ## 2×2 matrix global shader parameter (`global uniform mat2 ...`). Exposed as a `PackedInt32Array` in the editor UI.
  const GLOBAL_VAR_TYPE_MAT2 = 19

  ## 3×3 matrix global shader parameter (`global uniform mat3 ...`). Exposed as a `Basis` in the editor UI.
  const GLOBAL_VAR_TYPE_MAT3 = 20

  ## 4×4 matrix global shader parameter (`global uniform mat4 ...`). Exposed as a `Projection` in the editor UI.
  const GLOBAL_VAR_TYPE_MAT4 = 21

  ## 2-dimensional transform global shader parameter (`global uniform mat2x3 ...`). Exposed as a `Transform2D` in the editor UI.
  const GLOBAL_VAR_TYPE_TRANSFORM_2D = 22

  ## 3-dimensional transform global shader parameter (`global uniform mat3x4 ...`). Exposed as a `Transform3D` in the editor UI.
  const GLOBAL_VAR_TYPE_TRANSFORM = 23

  ## 2D sampler global shader parameter (`global uniform sampler2D ...`). Exposed as a `Texture2D` in the editor UI.
  const GLOBAL_VAR_TYPE_SAMPLER2D = 24

  ## 2D sampler array global shader parameter (`global uniform sampler2DArray ...`). Exposed as a `Texture2DArray` in the editor UI.
  const GLOBAL_VAR_TYPE_SAMPLER2DARRAY = 25

  ## 3D sampler global shader parameter (`global uniform sampler3D ...`). Exposed as a `Texture3D` in the editor UI.
  const GLOBAL_VAR_TYPE_SAMPLER3D = 26

  ## Cubemap sampler global shader parameter (`global uniform samplerCube ...`). Exposed as a `Cubemap` in the editor UI.
  const GLOBAL_VAR_TYPE_SAMPLERCUBE = 27

  ## External sampler global shader parameter (`global uniform samplerExternalOES ...`). Exposed as an `ExternalTexture` in the editor UI.
  const GLOBAL_VAR_TYPE_SAMPLEREXT = 28

  ## Represents the size of the `GlobalShaderParameterType` enum.
  const GLOBAL_VAR_TYPE_MAX = 29

  ## Number of objects rendered in the current 3D scene. This varies depending on camera position and rotation.
  const RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME = 0

  ## Number of points, lines, or triangles rendered in the current 3D scene. This varies depending on camera position and rotation.
  const RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME = 1

  ## Number of draw calls performed to render in the current 3D scene. This varies depending on camera position and rotation.
  const RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME = 2

  ## Texture memory used (in bytes).
  const RENDERING_INFO_TEXTURE_MEM_USED = 3

  ## Buffer memory used (in bytes). This includes vertex data, uniform buffers, and many miscellaneous buffer types used internally.
  const RENDERING_INFO_BUFFER_MEM_USED = 4

  ## Video memory used (in bytes). When using the Forward+ or Mobile renderers, this is always greater than the sum of `RENDERING_INFO_TEXTURE_MEM_USED` and `RENDERING_INFO_BUFFER_MEM_USED`, since there is miscellaneous data not accounted for by those two metrics. When using the Compatibility renderer, this is equal to the sum of `RENDERING_INFO_TEXTURE_MEM_USED` and `RENDERING_INFO_BUFFER_MEM_USED`.
  const RENDERING_INFO_VIDEO_MEM_USED = 5

  ## Number of pipeline compilations that were triggered by the 2D canvas renderer.
  const RENDERING_INFO_PIPELINE_COMPILATIONS_CANVAS = 6

  ## Number of pipeline compilations that were triggered by loading meshes. These compilations will show up as longer loading times the first time a user runs the game and the pipeline is required.
  const RENDERING_INFO_PIPELINE_COMPILATIONS_MESH = 7

  ## Number of pipeline compilations that were triggered by building the surface cache before rendering the scene. These compilations will show up as a stutter when loading a scene the first time a user runs the game and the pipeline is required.
  const RENDERING_INFO_PIPELINE_COMPILATIONS_SURFACE = 8

  ## Number of pipeline compilations that were triggered while drawing the scene. These compilations will show up as stutters during gameplay the first time a user runs the game and the pipeline is required.
  const RENDERING_INFO_PIPELINE_COMPILATIONS_DRAW = 9

  ## Number of pipeline compilations that were triggered to optimize the current scene. These compilations are done in the background and should not cause any stutters whatsoever.
  const RENDERING_INFO_PIPELINE_COMPILATIONS_SPECIALIZATION = 10

  ## Pipeline compilation that was triggered by the 2D canvas renderer.
  const PIPELINE_SOURCE_CANVAS = 0

  ## Pipeline compilation that was triggered by loading a mesh.
  const PIPELINE_SOURCE_MESH = 1

  ## Pipeline compilation that was triggered by building the surface cache before rendering the scene.
  const PIPELINE_SOURCE_SURFACE = 2

  ## Pipeline compilation that was triggered while drawing the scene.
  const PIPELINE_SOURCE_DRAW = 3

  ## Pipeline compilation that was triggered to optimize the current scene.
  const PIPELINE_SOURCE_SPECIALIZATION = 4

  ## Represents the size of the `PipelineSource` enum.
  const PIPELINE_SOURCE_MAX = 5

  ## No stretching is applied.
  const SPLASH_STRETCH_MODE_DISABLED = 0

  ## Stretches image to fullscreen while preserving aspect ratio.
  const SPLASH_STRETCH_MODE_KEEP = 1

  ## Stretches the height of the image based on the width of the screen.
  const SPLASH_STRETCH_MODE_KEEP_WIDTH = 2

  ## Stretches the width of the image based on the height of the screen.
  const SPLASH_STRETCH_MODE_KEEP_HEIGHT = 3

  ## Stretches the image to cover the entire screen while preserving aspect ratio.
  const SPLASH_STRETCH_MODE_COVER = 4

  ## Stretches the image to cover the entire screen but doesn't preserve aspect ratio.
  const SPLASH_STRETCH_MODE_IGNORE = 5
  ## Select feature shaders in `Features`. Compare against the named constant when interpreting the returned setting.
  const FEATURE_SHADERS = 0
  ## Select feature multithreaded in `Features`. Compare against the named constant when interpreting the returned setting.
  const FEATURE_MULTITHREADED = 1
