## Abstract base class for everything in 2D space.
class CanvasItem extends Node:

  ## Called when `CanvasItem` has been requested to redraw (after `queue_redraw` is called, either manually or by the engine).
  func _draw() -> void: pass

  ## Subsequent drawing commands will be ignored unless they fall within the specified animation slice. This is a faster way to implement animations that loop on background rather than redrawing constantly.
  func draw_animation_slice(animation_length: float, slice_begin: float, slice_end: float, offset: float = 0.0) -> void: pass

  ## Draws an unfilled arc between the given angles with a uniform `color` and `width` and optional antialiasing (supported only for positive `width`). The larger the value of `point_count`, the smoother the curve. `center` is defined in local space. For elliptical arcs, see `draw_ellipse_arc`. See also `draw_circle`.
  func draw_arc(center: Vector2, radius: float, start_angle: float, end_angle: float, point_count: int, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a string first character using a custom font. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used. `pos` is defined in local space.
  func draw_char(font: Font, pos: Vector2, char: String, font_size: int = 16, modulate: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draws a string first character outline using a custom font. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used. `pos` is defined in local space.
  func draw_char_outline(font: Font, pos: Vector2, char: String, font_size: int = 16, size: int = -1, modulate: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draws a circle, with `position` defined in local space. See also `draw_ellipse`, `draw_arc`, `draw_polyline`, and `draw_polygon`.
  func draw_circle(position: Vector2, radius: float, color: Color, filled: bool = true, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a colored polygon of any number of points, convex or concave. The points in the `points` array are defined in local space. Unlike `draw_polygon`, a single color must be specified for the whole polygon.
  func draw_colored_polygon(points: PackedVector2Array, color: Color, uvs: PackedVector2Array = PackedVector2Array(), texture: Texture2D = null) -> void: pass

  ## Draws a dashed line from a 2D point to another, with a given color and width. The `from` and `to` positions are defined in local space. See also `draw_line`, `draw_multiline`, and `draw_polyline`.
  func draw_dashed_line(from: Vector2, to: Vector2, color: Color, width: float = -1.0, dash: float = 2.0, aligned: bool = true, antialiased: bool = false) -> void: pass

  ## Draws an ellipse with semi-major axis `major` and semi-minor axis `minor`. See also `draw_circle`, `draw_ellipse_arc`, `draw_polyline`, and `draw_polygon`.
  func draw_ellipse(position: Vector2, major: float, minor: float, color: Color, filled: bool = true, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws an unfilled elliptical arc between the given angles with a uniform `color` and `width` and optional antialiasing (supported only for positive `width`). The larger the value of `point_count`, the smoother the curve. For circular arcs, see `draw_arc`. See also `draw_ellipse`.
  func draw_ellipse_arc(center: Vector2, major: float, minor: float, start_angle: float, end_angle: float, point_count: int, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## After submitting all animations slices via `draw_animation_slice`, this function can be used to revert drawing to its default state (all subsequent drawing commands will be visible). If you don't care about this particular use case, usage of this function after submitting the slices is not required.
  func draw_end_animation() -> void: pass

  ## Draws a textured rectangle region of the font texture with LCD subpixel anti-aliasing at a given position, optionally modulated by a color. The `rect` is defined in local space.
  func draw_lcd_texture_rect_region(texture: Texture2D, rect: Rect2, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1)) -> void: pass

  ## Draws a line from a 2D point to another, with a given color and width. It can be optionally antialiased. The `from` and `to` positions are defined in local space. See also `draw_dashed_line`, `draw_multiline`, and `draw_polyline`.
  func draw_line(from: Vector2, to: Vector2, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a `Mesh` in 2D, using the provided texture. See `MeshInstance2D` for related documentation. The `transform` is defined in local space.
  func draw_mesh(mesh: Mesh, texture: Texture2D, transform: Transform2D = Transform2D(1, 0, 0, 1, 0, 0), modulate: Color = Color(1, 1, 1, 1)) -> void: pass

  ## Draws a textured rectangle region of the multichannel signed distance field texture at a given position, optionally modulated by a color. The `rect` is defined in local space. See `FontFile.multichannel_signed_distance_field` for more information and caveats about MSDF font rendering.
  func draw_msdf_texture_rect_region(texture: Texture2D, rect: Rect2, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1), outline: float = 0.0, pixel_range: float = 4.0, scale: float = 1.0) -> void: pass

  ## Draws multiple disconnected lines with a uniform `width` and `color`. Each line is defined by two consecutive points from `points` array in local space, i.e. i-th segment consists of `points[2 * i]`, `points[2 * i + 1]` endpoints. When drawing large amounts of lines, this is faster than using individual `draw_line` calls. To draw interconnected lines, use `draw_polyline` instead.
  func draw_multiline(points: PackedVector2Array, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws multiple disconnected lines with a uniform `width` and segment-by-segment coloring. Each segment is defined by two consecutive points from `points` array in local space and a corresponding color from `colors` array, i.e. i-th segment consists of `points[2 * i]`, `points[2 * i + 1]` endpoints and has `colors` color. When drawing large amounts of lines, this is faster than using individual `draw_line` calls. To draw interconnected lines, use `draw_polyline_colors` instead.
  func draw_multiline_colors(points: PackedVector2Array, colors: PackedColorArray, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Breaks `text` into lines and draws it using the specified `font` at the `pos` in local space. `pos.x` indicates the left side of the column of text (including the full `width` even if the text is narrower, and regardless of `alignment`); `pos.y` indicates the vertical position of the baseline of the first line of text. The text will have its color multiplied by `modulate`. If `width` is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_multiline_string(font: Font, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, max_lines: int = -1, modulate: Color = Color(1, 1, 1, 1), brk_flags: int = 3, justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Breaks `text` to the lines and draws text outline using the specified `font` at the `pos` in local space (top-left corner). The text will have its color multiplied by `modulate`. If `width` is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_multiline_string_outline(font: Font, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, max_lines: int = -1, size: int = 1, modulate: Color = Color(1, 1, 1, 1), brk_flags: int = 3, justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Draws a `MultiMesh` in 2D with the provided texture. See `MultiMeshInstance2D` for related documentation.
  func draw_multimesh(multimesh: MultiMesh, texture: Texture2D) -> void: pass

  ## Draws a solid polygon of any number of points, convex or concave. Unlike `draw_colored_polygon`, each point's color can be changed individually. The `points` array is defined in local space. See also `draw_polyline` and `draw_polyline_colors`. If you need more flexibility (such as being able to use bones), use `RenderingServer.canvas_item_add_triangle_array` instead.
  func draw_polygon(points: PackedVector2Array, colors: PackedColorArray, uvs: PackedVector2Array = PackedVector2Array(), texture: Texture2D = null) -> void: pass

  ## Draws interconnected line segments with a uniform `color` and `width` and optional antialiasing (supported only for positive `width`). The `points` array is defined in local space. When drawing large amounts of lines, this is faster than using individual `draw_line` calls. To draw disconnected lines, use `draw_multiline` instead. See also `draw_polygon`.
  func draw_polyline(points: PackedVector2Array, color: Color, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws interconnected line segments with a uniform `width`, point-by-point coloring, and optional antialiasing (supported only for positive `width`). Colors assigned to line points match by index between `points` and `colors`, i.e. each line segment is filled with a gradient between the colors of the endpoints. The `points` array is defined in local space. When drawing large amounts of lines, this is faster than using individual `draw_line` calls. To draw disconnected lines, use `draw_multiline_colors` instead. See also `draw_polygon`.
  func draw_polyline_colors(points: PackedVector2Array, colors: PackedColorArray, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Draws a custom primitive. 1 point for a point, 2 points for a line, 3 points for a triangle, and 4 points for a quad. If 0 points or more than 4 points are specified, nothing will be drawn and an error message will be printed. The `points` array is defined in local space. See also `draw_line`, `draw_polyline`, `draw_polygon`, and `draw_rect`.
  func draw_primitive(points: PackedVector2Array, colors: PackedColorArray, uvs: PackedVector2Array, texture: Texture2D = null) -> void: pass

  ## Draws a rectangle. If `filled` is `true`, the rectangle will be filled with the `color` specified. If `filled` is `false`, the rectangle will be drawn as a stroke with the `color` and `width` specified. The `rect` is specified in local space. See also `draw_texture_rect`.
  func draw_rect(rect: Rect2, color: Color, filled: bool = true, width: float = -1.0, antialiased: bool = false) -> void: pass

  ## Sets a custom local transform for drawing via components. Anything drawn afterwards will be transformed by this.
  func draw_set_transform(position: Vector2, rotation: float = 0.0, scale: Vector2 = Vector2(1, 1)) -> void: pass

  ## Sets a custom local transform for drawing via matrix. Anything drawn afterwards will be transformed by this.
  func draw_set_transform_matrix(xform: Transform2D) -> void: pass

  ## Draws `text` using the specified `font` at the `pos` in local space (bottom-left corner using the baseline of the font). The text will have its color multiplied by `modulate`. If `width` is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_string(font: Font, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, modulate: Color = Color(1, 1, 1, 1), justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Draws `text` outline using the specified `font` at the `pos` in local space (bottom-left corner using the baseline of the font). The text will have its color multiplied by `modulate`. If `width` is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_string_outline(font: Font, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, size: int = 1, modulate: Color = Color(1, 1, 1, 1), justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Draws a styled rectangle. The `rect` is defined in local space.
  func draw_style_box(style_box: StyleBox, rect: Rect2) -> void: pass

  ## Draws a texture at a given position. The `position` is defined in local space.
  func draw_texture(texture: Texture2D, position: Vector2, modulate: Color = Color(1, 1, 1, 1)) -> void: pass

  ## Draws a textured rectangle at a given position, optionally modulated by a color. The `rect` is defined in local space. If `transpose` is `true`, the texture will have its X and Y coordinates swapped. See also `draw_rect` and `draw_texture_rect_region`.
  func draw_texture_rect(texture: Texture2D, rect: Rect2, tile: bool, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false) -> void: pass

  ## Draws a textured rectangle from a texture's region (specified by `src_rect`) at a given position in local space, optionally modulated by a color. If `transpose` is `true`, the texture will have its X and Y coordinates swapped. See also `draw_texture_rect`.
  func draw_texture_rect_region(texture: Texture2D, rect: Rect2, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false, clip_uv: bool = true) -> void: pass

  ## Forces the node's transform to update. Fails if the node is not inside the tree. See also `get_transform`.
  func force_update_transform() -> void: pass

  ## Returns the `RID` of the `World2D` canvas where this node is registered to, used by the `RenderingServer`.
  func get_canvas() -> RID: pass

  ## Returns the internal canvas item `RID` used by the `RenderingServer` for this node.
  func get_canvas_item() -> RID: pass

  ## Returns the `CanvasLayer` that contains this node, or `null` if the node is not in any `CanvasLayer`.
  func get_canvas_layer_node() -> CanvasLayer: pass

  ## Returns the transform of this node, converted from its registered canvas's coordinate system to its viewport's coordinate system. See also `Node.get_viewport`.
  func get_canvas_transform() -> Transform2D: pass

  ## Returns mouse cursor's global position relative to the `CanvasLayer` that contains this node.
  func get_global_mouse_position() -> Vector2: pass

  ## Returns the global transform matrix of this item, i.e. the combined transform up to the topmost `CanvasItem` node. The topmost item is a `CanvasItem` that either has no parent, has non-`CanvasItem` parent or it has `top_level` enabled.
  func get_global_transform() -> Transform2D: pass

  ## Returns the transform from the local coordinate system of this `CanvasItem` to the `Viewport`'s coordinate system.
  func get_global_transform_with_canvas() -> Transform2D: pass

  ## Get the value of a shader parameter as set on this instance.
  func get_instance_shader_parameter(name: StringName) -> Variant: pass

  ## Returns the mouse's position in this `CanvasItem` using the local coordinate system of this `CanvasItem`.
  func get_local_mouse_position() -> Vector2: pass

  ## Returns the transform of this `CanvasItem` in global screen coordinates (i.e. taking window position into account). Mostly useful for editor plugins.
  func get_screen_transform() -> Transform2D: pass

  ## Returns the transform matrix of this `CanvasItem`.
  func get_transform() -> Transform2D: pass

  ## Returns this node's viewport boundaries as a `Rect2`. See also `Node.get_viewport`.
  func get_viewport_rect() -> Rect2: pass

  ## Returns the transform of this node, converted from its registered canvas's coordinate system to its viewport embedder's coordinate system. See also `Viewport.get_final_transform` and `Node.get_viewport`.
  func get_viewport_transform() -> Transform2D: pass

  ## Returns `true` if the layer at the given index is set in `visibility_layer`.
  func get_visibility_layer_bit(layer: int) -> bool: pass

  ## Returns the `World2D` this node is registered to.
  func get_world_2d() -> World2D: pass

  ## Hide the `CanvasItem` if it's currently visible. This is equivalent to setting `visible` to `false`.
  func hide() -> void: pass

  ## Returns `true` if the node receives `NOTIFICATION_LOCAL_TRANSFORM_CHANGED` whenever its local transform changes. This is enabled with `set_notify_local_transform`.
  func is_local_transform_notification_enabled() -> bool: pass

  ## Returns `true` if the node receives `NOTIFICATION_TRANSFORM_CHANGED` whenever its global transform changes. This is enabled with `set_notify_transform`.
  func is_transform_notification_enabled() -> bool: pass

  ## Returns `true` if the node is present in the `SceneTree`, its `visible` property is `true` and all its ancestors are also visible. If any ancestor is hidden, this node will not be visible in the scene tree, and is therefore not drawn (see `_draw`).
  func is_visible_in_tree() -> bool: pass

  ## Transforms `viewport_point` from the viewport's coordinates to this node's local coordinates.
  func make_canvas_position_local(viewport_point: Vector2) -> Vector2: pass

  ## Returns a copy of the given `event` with its coordinates converted from global space to this `CanvasItem`'s local space. If not possible, returns the same `InputEvent` unchanged.
  func make_input_local(event: InputEvent) -> InputEvent: pass

  ## Moves this node below its siblings, usually causing the node to draw on top of its siblings. Does nothing if this node does not have a parent. See also `Node.move_child`.
  func move_to_front() -> void: pass

  ## Queues the `CanvasItem` to redraw. During idle time, if `CanvasItem` is visible, `NOTIFICATION_DRAW` is sent and `_draw` is called. This only occurs once per frame, even if this method has been called multiple times.
  func queue_redraw() -> void: pass

  ## Set the value of a shader uniform for this instance only ([url=$DOCS_URL/tutorials/shaders/shader_reference/shading_language.html#per-instance-uniforms]per-instance uniform[/url]). See also `ShaderMaterial.set_shader_parameter` to assign a uniform on all instances using the same `ShaderMaterial`.
  func set_instance_shader_parameter(name: StringName, value: Variant) -> void: pass

  ## If `true`, the node will receive `NOTIFICATION_LOCAL_TRANSFORM_CHANGED` whenever its local transform changes.
  func set_notify_local_transform(enable: bool) -> void: pass

  ## If `true`, the node will receive `NOTIFICATION_TRANSFORM_CHANGED` whenever its global transform changes.
  func set_notify_transform(enable: bool) -> void: pass

  ## Set/clear individual bits on the rendering visibility layer (`layer` is between `0` and `31`). This simplifies editing this `CanvasItem`'s visibility layer compared to assigning the `visibility_layer` property directly.
  func set_visibility_layer_bit(layer: int, enabled: bool) -> void: pass

  ## Show the `CanvasItem` if it's currently hidden. This is equivalent to setting `visible` to `true`.
  func show() -> void: pass

  ## Emitted when the `CanvasItem` must redraw, after the related `NOTIFICATION_DRAW` notification, and before `_draw` is called.
  signal draw()

  ## Emitted when this node becomes hidden, i.e. it's no longer visible in the tree (see `is_visible_in_tree`).
  signal hidden()

  ## Emitted when the `CanvasItem`'s boundaries (position or size) change, or when an action took place that may have affected these boundaries (e.g. changing `Sprite2D.texture`).
  signal item_rect_changed()

  ## Emitted when the `CanvasItem`'s visibility changes, either because its own `visible` property changed or because its visibility in the tree changed (see `is_visible_in_tree`).
  signal visibility_changed()

  ## The mode in which this node clips its children, acting as a mask.
  var clip_children: int

  ## The rendering layers in which this `CanvasItem` responds to `Light2D` nodes.
  var light_mask: int

  ## The material applied to this `CanvasItem`.
  var material: Material

  ## The color applied to this `CanvasItem`. This property does affect child `CanvasItem`s, unlike `self_modulate` which only affects the node itself.
  var modulate: Color

  ## If enabled, oversampling for this `CanvasItem` is automatically adjusted with scale. This makes fonts and `DPITexture` images automatically re-render to match the actual scale they are drawn at, for crisper visuals. This has a performance impact on the CPU every time the node's scale changes, so it is disabled by default.
  var oversampling_with_scale: int

  ## The color applied to this `CanvasItem`. This property does not affect child `CanvasItem`s, unlike `modulate` which affects both the node itself and its children.
  var self_modulate: Color

  ## If `true`, this node draws behind its parent.
  var show_behind_parent: bool

  ## The filtering mode used to render this `CanvasItem`'s texture(s).
  var texture_filter: int

  ## The repeating mode used to render this `CanvasItem`'s texture(s). It affects what happens when the texture is sampled outside its extents, for example by setting a `Sprite2D.region_rect` that is larger than the texture or assigning `Polygon2D` UV points outside the texture.
  var texture_repeat: int

  ## If `true`, this `CanvasItem` will not inherit its transform from parent `CanvasItem`s. Its draw order will also be changed to make it draw on top of other `CanvasItem`s that do not have `top_level` set to `true`. The `CanvasItem` will effectively act as if it was placed as a child of a bare `Node`.
  var top_level: bool

  ## If `true`, the parent `CanvasItem`'s `material` is used as this node's material.
  var use_parent_material: bool

  ## The rendering layer in which this `CanvasItem` is rendered by `Viewport` nodes. A `Viewport` will render a `CanvasItem` if it and all its parents share a layer with the `Viewport`'s canvas cull mask. For an easier way to change this value from a script, see `set_visibility_layer_bit`.
  var visibility_layer: int

  ## If `true`, this `CanvasItem` may be drawn. Whether this `CanvasItem` is actually drawn depends on the visibility of all of its `CanvasItem` ancestors. In other words: this `CanvasItem` will be drawn when `is_visible_in_tree` returns `true` and all `CanvasItem` ancestors share at least one `visibility_layer` with this `CanvasItem`.
  var visible: bool

  ## If `true`, this and child `CanvasItem` nodes with a higher Y position are rendered in front of nodes with a lower Y position. If `false`, this and child `CanvasItem` nodes are rendered normally in scene tree order.
  var y_sort_enabled: bool

  ## If `true`, this node's final Z index is relative to its parent's Z index.
  var z_as_relative: bool

  ## The order in which this node is drawn. A node with a higher Z index will display in front of others. Must be between `RenderingServer.CANVAS_ITEM_Z_MIN` and `RenderingServer.CANVAS_ITEM_Z_MAX` (inclusive).
  var z_index: int

  ## Notification received when this node's global transform changes, if `is_transform_notification_enabled` is `true`. See also `set_notify_transform` and `get_transform`.
  const NOTIFICATION_TRANSFORM_CHANGED = 2000

  ## Notification received when this node's transform changes, if `is_local_transform_notification_enabled` is `true`. This is not received when a parent `Node2D`'s transform changes. See also `set_notify_local_transform`.
  const NOTIFICATION_LOCAL_TRANSFORM_CHANGED = 35

  ## The `CanvasItem` is requested to draw (see `_draw`).
  const NOTIFICATION_DRAW = 30

  ## Notification received when this node's visibility changes (see `visible` and `is_visible_in_tree`).
  const NOTIFICATION_VISIBILITY_CHANGED = 31

  ## The `CanvasItem` has entered the canvas.
  const NOTIFICATION_ENTER_CANVAS = 32

  ## The `CanvasItem` has exited the canvas.
  const NOTIFICATION_EXIT_CANVAS = 33

  ## Notification received when this `CanvasItem` is registered to a new `World2D` (see `get_world_2d`).
  const NOTIFICATION_WORLD_2D_CHANGED = 36

  ## The `CanvasItem` will inherit the filter from its parent.
  const TEXTURE_FILTER_PARENT_NODE = 0

  ## The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up close, and grainy from a distance (due to mipmaps not being sampled).
  const TEXTURE_FILTER_NEAREST = 1

  ## The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up close, and grainy from a distance (due to mipmaps not being sampled).
  const TEXTURE_FILTER_LINEAR = 2

  ## The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look pixelated from up close, and smooth from a distance.
  const TEXTURE_FILTER_NEAREST_WITH_MIPMAPS = 3

  ## The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look smooth from up close, and smooth from a distance.
  const TEXTURE_FILTER_LINEAR_WITH_MIPMAPS = 4

  ## The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look pixelated from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC = 5

  ## The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look smooth from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC = 6

  ## Represents the size of the `TextureFilter` enum.
  const TEXTURE_FILTER_MAX = 7

  ## The `CanvasItem` will inherit the repeat mode from its parent.
  const TEXTURE_REPEAT_PARENT_NODE = 0

  ## The texture does not repeat. Sampling the texture outside its extents will result in "stretching" of the edge pixels. You can avoid this by ensuring a 1-pixel fully transparent border on each side of the texture.
  const TEXTURE_REPEAT_DISABLED = 1

  ## The texture repeats when exceeding the texture's size.
  const TEXTURE_REPEAT_ENABLED = 2

  ## The texture repeats when the exceeding the texture's size in a "2×2 tiled mode". Repeated textures at even positions are mirrored.
  const TEXTURE_REPEAT_MIRROR = 3

  ## Represents the size of the `TextureRepeat` enum.
  const TEXTURE_REPEAT_MAX = 4

  ## Children are drawn over this node and are not clipped.
  const CLIP_CHILDREN_DISABLED = 0

  ## This node is used as a mask and is not drawn. The mask is based on this node's alpha channel: Opaque pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in according to their opacity. Children are clipped to this node's drawn area.
  const CLIP_CHILDREN_ONLY = 1

  ## This node is used as a mask and is also drawn. The mask is based on this node's alpha channel: Opaque pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in according to their opacity. Children are clipped to the parent's drawn area.
  const CLIP_CHILDREN_AND_DRAW = 2

  ## Represents the size of the `ClipChildrenMode` enum.
  const CLIP_CHILDREN_MAX = 3

  ## The `CanvasItem` will inherit the oversampling mode from its parent.
  const OVERSAMPLING_WITH_SCALE_PARENT_NODE = 0

  ## The oversampling is not affected by `CanvasItem` scale, and is equal to the `Viewport` oversampling.
  const OVERSAMPLING_WITH_SCALE_DISABLED = 1

  ## The oversampling is a product of `CanvasItem` scale and `Viewport` oversampling.
  const OVERSAMPLING_WITH_SCALE_ENABLED = 2

  ## Represents the size of the `OversamplingWithScale` enum.
  const OVERSAMPLING_WITH_SCALE_MAX = 3
