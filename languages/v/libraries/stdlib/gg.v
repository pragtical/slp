// `gg` is V's simple graphics module. It is currently implemented using `sokol`, and makes easy creating apps that just need a way to draw simple 2D shapes, and to react to user's keyboard/mouse input.
module gg
  // Align left in `gg`, defined as `HorizontalAlign.left`.
  pub const align_left
  // Align right in `gg`, defined as `HorizontalAlign.right`.
  pub const align_right
  // Black constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const black
  // Blue constant used by `gg`. Pass to `gg.WindowSglContext.c3b()` and `gg.WindowSglContext.c3f()`.
  pub const blue
  // Cyan constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const cyan
  // Dark blue constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const dark_blue
  // Dark gray constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const dark_gray
  // Dark green constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const dark_green
  // Dark red constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const dark_red
  // Gray constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const gray
  // Green constant used by `gg`. Pass to `gg.WindowSglContext.c3b()` and `gg.WindowSglContext.c3f()`.
  pub const green
  // Indigo constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const indigo
  // Light blue constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const light_blue
  // Light gray constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const light_gray
  // Light green constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const light_green
  // Light red constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const light_red
  // Magenta constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const magenta
  // Orange constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const orange
  // Pink constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const pink
  // Purple constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const purple
  // Red constant used by `gg`. Pass to `gg.WindowSglContext.c3b()` and `gg.WindowSglContext.c3f()`.
  pub const red
  // Violet constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const violet
  // White constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const white
  // Yellow constant used by `gg`. Refer to the named constant so the value follows the selected target.
  pub const yellow
  // Select one of the end enum alternatives in `gg`. Use the named variants when matching a value.
  pub enum EndEnum
  // Select one of the horizontal align alternatives in `gg`. Use the named variants when matching a value.
  pub enum HorizontalAlign
  // Select one of the image effect alternatives in `gg`. Use the named variants when matching a value.
  pub enum ImageEffect
  // Select one of the key code alternatives in `gg`. Pass to `gg.Context.is_key_down()`.
  pub enum KeyCode
  // Select one of the modifier alternatives in `gg`. Use the named variants when matching a value.
  pub enum Modifier
  // Select one of the mouse button alternatives in `gg`. Use the named variants when matching a value.
  pub enum MouseButton
  // Select one of the mouse buttons alternatives in `gg`. Use the named variants when matching a value.
  pub enum MouseButtons

  // MultiWindowBackend selects the implementation behind gg.App.
  pub enum MultiWindowBackend
  // Select one of the paint style alternatives in `gg`. Use the named variants when matching a value.
  pub enum PaintStyle
  // Select one of the pen line type alternatives in `gg`. Use the named variants when matching a value.
  pub enum PenLineType

  // TextureFilter controls how gg samples textures when images are scaled.
  pub enum TextureFilter
  // Select one of the vertical align alternatives in `gg`. Use the named variants when matching a value.
  pub enum VerticalAlign

  // WindowCleanupReason identifies why a window render lifetime is ending.
  pub enum WindowCleanupReason

  // WindowCursorShape identifies a native cursor image for hover feedback.
  pub enum WindowCursorShape

  // WindowEventKind describes lifecycle events routed to a specific window.
  pub enum WindowEventKind

  // WindowMappingState reports whether a native window is attached to the
  // platform's visible window hierarchy.
  pub enum WindowMappingState

  // WindowObservedBool distinguishes an observed false value from unavailable
  // native state.
  pub enum WindowObservedBool

  // WindowOperation identifies a runtime native-window service.
  pub enum WindowOperation

  // WindowQueuedEventKind identifies one of the four canonical queue families.
  pub enum WindowQueuedEventKind

  // WindowReadbackStatus is the terminal state of an asynchronous readback.
  pub enum WindowReadbackStatus

  // WindowRedrawMode controls when a window is eligible for a render frame.
  pub enum WindowRedrawMode

  // WindowResizeEdge identifies the edge or corner used for an interactive,
  // user-driven native resize operation.
  pub enum WindowResizeEdge

  // WindowServiceEventKind selects the payload carried by WindowServiceEvent.
  pub enum WindowServiceEventKind

  // WindowServiceStatus is the terminal status of an asynchronous service request.
  pub enum WindowServiceStatus

  // WindowSupportLevel reports whether a native operation is usable for one
  // live window on the selected backend.
  pub enum WindowSupportLevel

  // WindowTitlebarAppearance requests the platform default or a light/dark
  // native titlebar where the backend exposes such an operation.
  pub enum WindowTitlebarAppearance

  // WindowVisibilityState is the latest native visibility observation.
  pub enum WindowVisibilityState

  // begin_window_move starts a user-driven native move for a live window.
  pub fn (s App) begin_window_move(id WindowId) !

  // begin_window_resize starts a user-driven native resize for a live resizable window.
  pub fn (s App) begin_window_resize(id WindowId, edge WindowResizeEdge) !

  // capabilities reports the active app backend contract.
  pub fn (s App) capabilities() Capabilities

  // create_window creates a window managed by this app.
  pub fn (s App) create_window(config WindowConfig) !WindowId

  // destroy_window destroys a live window and its owned descendants child-first.
  // Destroying the final window does not stop the app; call stop explicitly.
  pub fn (s App) destroy_window(id WindowId) !

  // drain_events consumes only the contiguous lifecycle prefix of the ordered queue.
  pub fn (s App) drain_events() ![]WindowEvent

  // drain_input_events consumes only the contiguous input prefix of the ordered queue.
  pub fn (s App) drain_input_events() ![]WindowInputEvent

  // drain_pending executes up to max_jobs queued owner-side callbacks.
  pub fn (s App) drain_pending(max_jobs int) !int

  // drain_window_queued_events consumes lifecycle, input, service, and readback
  // events in exact global admission order.
  pub fn (s App) drain_window_queued_events() ![]WindowQueuedEvent

  // drain_window_service_events consumes only the contiguous service prefix of
  // the ordered queue. It never skips lifecycle, input, or readback events.
  pub fn (s App) drain_window_service_events() ![]WindowServiceEvent

  // draw_window renders one live window through its WindowContext.
  pub fn (s App) draw_window(id WindowId, draw WindowDrawFn) !

  // hide_window requests that a live window become hidden or unmapped.
  pub fn (s App) hide_window(id WindowId) !

  // maximize_window requests native maximization.
  pub fn (s App) maximize_window(id WindowId) !

  // minimize_window requests native minimization.
  pub fn (s App) minimize_window(id WindowId) !

  // monitor_ids returns generation-checked ids for currently available monitors.
  pub fn (s App) monitor_ids() ![]WindowMonitorId

  // monitor_info returns the latest snapshot for a monitor generation. Names are
  // descriptive; the generation-checked id is the identity.
  pub fn (s App) monitor_info(id WindowMonitorId) !WindowMonitorInfo

  // poll_events routes native lifecycle, input, service, and readback events into
  // the gg.App canonical queue.
  pub fn (s App) poll_events() !int

  // post submits a short callback to be executed when owner-side work is drained.
  pub fn (s App) post(f AppJobFn) !

  // raise_window asks the platform to raise a live window.
  pub fn (s App) raise_window(id WindowId) !

  // release_portal_parent releases a ready portal-parent export lease.
  pub fn (s App) release_portal_parent(id PortalParentLeaseId) !

  // request_clipboard_text starts an asynchronous clipboard read. Match the id
  // with a terminal clipboard WindowServiceEvent.
  pub fn (s App) request_clipboard_text(id WindowId) !ClipboardRequestId

  // request_portal_parent starts an asynchronous native-parent export. A ready
  // event owns a lease that must be released explicitly.
  pub fn (s App) request_portal_parent(id WindowId) !PortalParentRequestId

  // request_redraw makes a window eligible for a future on-demand frame.
  pub fn (s App) request_redraw(id WindowId) !

  // request_window_capture queues an asynchronous full-target or bounded-region
  // capture. The terminal result is delivered by RunConfig.readback_fn or the
  // canonical window queue; gg has no separate readback drain.
  pub fn (s App) request_window_capture(id WindowId, config WindowReadbackConfig) !WindowReadbackId

  // request_window_focus asks the platform to focus a live window.
  pub fn (s App) request_window_focus(id WindowId) !

  // resize_window requests a live window resize.
  pub fn (s App) resize_window(id WindowId, width int, height int) !

  // restore_window leaves the supported minimized, maximized, or fullscreen state.
  pub fn (s App) restore_window(id WindowId) !

  // run starts the owner loop and dispatches lifecycle, input, service, and
  // readback callbacks in canonical order. Rendering callbacks require swapchains.
  // A queue-callback error reinserts the current event and untouched suffix, so
  // event, input, service, and readback handlers must be idempotent.
  pub fn (s App) run(config RunConfig) !

  // set_clipboard_text starts an asynchronous clipboard write. Match the id with
  // a terminal clipboard WindowServiceEvent.
  pub fn (s App) set_clipboard_text(id WindowId, text string) !ClipboardRequestId

  // set_window_clear_color updates the clear color used for the window's managed swapchain pass.
  pub fn (s App) set_window_clear_color(id WindowId, color Color) !

  // set_window_cursor updates the native hover cursor for a live window.
  pub fn (s App) set_window_cursor(id WindowId, shape WindowCursorShape) !

  // set_window_fullscreen requests or leaves native fullscreen state.
  pub fn (s App) set_window_fullscreen(id WindowId, enabled bool) !

  // set_window_mouse_lock requests or releases relative pointer confinement.
  pub fn (s App) set_window_mouse_lock(id WindowId, enabled bool) !

  // set_window_position requests a native top-level position when supported.
  pub fn (s App) set_window_position(id WindowId, x int, y int) !

  // set_window_title updates a live window title.
  pub fn (s App) set_window_title(id WindowId, title string) !

  // set_window_titlebar_appearance requests a supported native titlebar theme.
  pub fn (s App) set_window_titlebar_appearance(id WindowId, appearance WindowTitlebarAppearance) !

  // show_window requests that a live window become mapped and visible.
  pub fn (s App) show_window(id WindowId) !

  // stop shuts down the app and destroys live windows.
  pub fn (s App) stop() !

  // supports_window_cursor reports support for one native cursor shape.
  pub fn (s App) supports_window_cursor(id WindowId, shape WindowCursorShape) !WindowSupportLevel

  // try_post submits a short callback without waiting for queue capacity.
  pub fn (s App) try_post(f AppJobFn) !

  // window_exists reports whether id still refers to a live window.
  pub fn (s App) window_exists(id WindowId) bool

  // window_ids returns live window ids in stable app order.
  pub fn (s App) window_ids() ![]WindowId

  // window_info returns a snapshot of a live window.
  pub fn (s App) window_info(id WindowId) !WindowInfo

  // window_infos returns live window snapshots in stable app order.
  pub fn (s App) window_infos() ![]WindowInfo

  // window_metrics returns the latest committed logical and framebuffer metrics for a window.
  pub fn (s App) window_metrics(id WindowId) !WindowMetrics

  // window_operation_capability reports authoritative runtime support for one
  // operation on one live window. Query it immediately before optional operations.
  pub fn (s App) window_operation_capability(id WindowId, operation WindowOperation) !WindowOperationCapability

  // window_readback_capabilities reports current path availability for one live
  // window. Requests still validate ownership, same-window image scope,
  // single-sample render-target eligibility, and rectangle bounds.
  pub fn (s App) window_readback_capabilities(id WindowId) !WindowReadbackCapabilities

  // window_render_target_info returns the current color, depth, and sampling contract for a window.
  pub fn (s App) window_render_target_info(id WindowId) !WindowRenderTargetInfo

  // window_state returns the latest native state observed for a live window.
  // Unknown fields were not reported by the running backend.
  pub fn (s App) window_state(id WindowId) !WindowState

  // with_native_window borrows a live native window only for the callback. The
  // lease and nested backend handles must not escape or be retained.
  pub fn (s App) with_native_window(id WindowId, f NativeWindowBorrowFn) !

  // str returns a diagnostic clipboard request identity.
  pub fn (s ClipboardRequestId) str() string

  // abgr8 converts a color value to an 32bit int in the ABGR8 order.
  // see https://developer.apple.com/documentation/coreimage/ciformat
  // Note: the result keeps the raw bit pattern in a signed i32, so colors with
  // the high bit set come back negative; convert with u32(x) to recover
  // the unsigned value.
  pub fn (s Color) abgr8() i32

  // bgra8 converts a color value to an 32bit int in the BGRA8 order.
  // see https://developer.apple.com/documentation/coreimage/ciformat
  // Note: the result keeps the raw bit pattern in a signed i32, so colors with
  // the high bit set come back negative; convert with u32(x) to recover
  // the unsigned value.
  pub fn (s Color) bgra8() i32

  // eq checks if color `c` and `c2` are equal in every channel
  pub fn (s Color) eq(c2 Color) bool

  // over implements an `a` over `b` operation.
  // see https://keithp.com/~keithp/porterduff/p253-porter.pdf
  // Compositing two fully transparent colors yields a fully transparent color.
  pub fn (s Color) over(b Color) Color

  // rgba8 converts a color value to an 32bit int in the RGBA8 order.
  // see https://developer.apple.com/documentation/coreimage/ciformat
  // Note: the result keeps the raw bit pattern in a signed i32, so colors with
  // the high bit set (e.g. white) come back negative; convert with u32(x)
  // to recover the unsigned value.
  pub fn (s Color) rgba8() i32

  // str returns a string representation of the Color `c`
  pub fn (s Color) str() string

  // to_css_string returns a CSS compatible string e.g. `rgba(10,11,12,13)` of the color `c`.
  pub fn (s Color) to_css_string() string

  // begin prepares the context for drawing.
  pub fn (s Context) begin()

  // cache_image caches the image `img` in memory for later reuse.
  // cache_image returns the cache index of the cached image.
  //
  // See also: get_cached_image_by_idx
  // See also: remove_cached_image_by_idx
  pub fn (s Context) cache_image(img Image) int

  // create_image creates an `Image` from `file`.
  pub fn (s Context) create_image(file string, cfg ImageConfig) !Image

  // create_image_from_byte_array creates an `Image` from the
  // byte array `b`.
  //
  // See also: create_image_from_memory
  pub fn (s Context) create_image_from_byte_array(b []u8, cfg ImageConfig) !Image

  // create_image_from_memory creates an `Image` from the
  // memory buffer `buf` of size `bufsize`.
  //
  // See also: create_image_from_byte_array
  pub fn (s Context) create_image_from_memory(buf &u8, bufsize int, cfg ImageConfig) !Image

  // draw_9slice draws an image scaled to fit the target rect using 9-slice scaling.
  pub fn (s Context) draw_9slice(img &Image, x f32, y f32, w f32, h f32, slice_left int, slice_top int, slice_right int, slice_bottom int)

  // draw_arc_empty draws the outline of an arc.
  // `x`,`y` defines the end point of the arc (center of the circle that the arc is part of).
  // `inner_radius` defines the radius of the arc (length from the center point where the arc is drawn).
  // `thickness` defines how wide the arc is drawn.
  // `start_angle` is the angle in radians at which the arc starts.
  // `end_angle` is the angle in radians at which the arc ends.
  // `segments` affects how smooth/round the arc is.
  // `c` is the color of the arc outline.
  pub fn (s Context) draw_arc_empty(x f32, y f32, inner_radius f32, thickness f32, start_angle f32, end_angle f32, segments int, c Color)

  // draw_arc_filled draws a filled arc.
  // `x`,`y` defines the central point of the arc (center of the circle that the arc is part of).
  // `inner_radius` defines the radius of the arc (length from the center point where the arc is drawn).
  // `thickness` defines how wide the arc is drawn.
  // `start_angle` is the angle in radians at which the arc starts.
  // `end_angle` is the angle in radians at which the arc ends.
  // `segments` affects how smooth/round the arc is.
  // `c` is the fill color of the arc.
  pub fn (s Context) draw_arc_filled(x f32, y f32, inner_radius f32, thickness f32, start_angle f32, end_angle f32, segments int, c Color)

  // draw_arc_line draws a line arc.
  // `x`,`y` defines the end point of the arc (center of the circle that the arc is part of).
  // `radius` defines the radius of the arc (length from the center point where the arc is drawn).
  // `start_angle` is the angle in radians at which the arc starts.
  // `end_angle` is the angle in radians at which the arc ends.
  // `segments` affects how smooth/round the arc is.
  // `c` is the color of the arc/outline.
  pub fn (s Context) draw_arc_line(x f32, y f32, radius f32, start_angle f32, end_angle f32, segments int, c Color)

  // draw_circle_empty draws the outline of a circle.
  // `x`,`y` defines the center of the circle.
  // `radius` defines the radius of the circle.
  // `c` is the color of the outline.
  pub fn (s Context) draw_circle_empty(x f32, y f32, radius f32, c Color)

  // draw_circle_filled draws a filled circle.
  // `x`,`y` defines the center of the circle.
  // `radius` defines the radius of the circle.
  // `c` is the fill color.
  pub fn (s Context) draw_circle_filled(x f32, y f32, radius f32, c Color)

  // draw_circle_line draws the outline of a circle with a specific number of segments.
  // `x`,`y` defines the center of the circle.
  // `radius` defines the radius of the circle.
  // `segments` affects how smooth/round the circle is.
  // `c` is the color of the outline.
  pub fn (s Context) draw_circle_line(x f32, y f32, radius int, segments int, c Color)

  // draw_circle_with_segments draws a filled circle with a specific number of segments.
  // `x`,`y` defines the center of the circle.
  // `radius` defines the radius of the circle.
  // `segments` affects how smooth/round the circle is.
  // `c` is the fill color.
  pub fn (s Context) draw_circle_with_segments(x f32, y f32, radius f32, segments int, c Color)

  // draw_convex_poly draws a convex polygon, given an array of points, and a color.
  // NOTE that the points must be given in clockwise winding order.
  // The contents of the `points` array should be `x` and `y` coordinate pairs.
  pub fn (s Context) draw_convex_poly(points []f32, c Color)

  // draw_cubic_bezier draws a cubic Bézier curve, also known as a spline, from four points.
  // The four points is provided as one `points` array which contains a stream of point pairs (x and y coordinates).
  // Thus a cubic Bézier could be declared as: `points := [x1, y1, control_x1, control_y1, control_x2, control_y2, x2, y2]`.
  // Please see `draw_cubic_bezier_in_steps` to control the amount of steps (segments) used to draw the curve.
  pub fn (s Context) draw_cubic_bezier(points []f32, c Color)

  // draw_cubic_bezier_in_steps draws a cubic Bézier curve, also known as a spline, from four points.
  // The smoothness of the curve can be controlled with the `steps` parameter. `steps` determines how many iterations is
  // taken to draw the curve.
  // The four points is provided as one `points` array which contains a stream of point pairs (x and y coordinates).
  // Thus a cubic Bézier could be declared as: `points := [x1, y1, control_x1, control_y1, control_x2, control_y2, x2, y2]`.
  pub fn (s Context) draw_cubic_bezier_in_steps(points []f32, steps u32, c Color)

  // draw_cubic_bezier_recursive draws a cubic Bézier curve, also known as a spline, from four points,
  // where the first and the last points, *will* be part of the curve, and the middle 2 points are control ones.
  // Unlike `draw_cubic_bezier_in_steps`, this method does not use a fixed number of steps for the whole curve,
  // but tries to produce more tesselation points dynamically for the curvier parts.
  pub fn (s Context) draw_cubic_bezier_recursive(points []f32, c Color)

  // draw_cubic_bezier_recursive_scalar is the same as `draw_cubic_bezier_recursive`, except that the `points` are given
  // as indiviual x,y f32 scalar parameters, and not in a single dynamic array parameter.
  pub fn (s Context) draw_cubic_bezier_recursive_scalar(x1 f32, y1 f32, x2 f32, y2 f32, x3 f32, y3 f32, x4 f32, y4 f32, c Color)

  // draw_ellipse_empty draws the outline of an ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `c` is the color of the outline.
  pub fn (s Context) draw_ellipse_empty(x f32, y f32, rw f32, rh f32, c Color)

  // draw_ellipse_empty_rotate draws the outline of an ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `rota` defines the *rotation* angle of the ellipse, in radians.
  // `c` is the color of the outline.
  pub fn (s Context) draw_ellipse_empty_rotate(x f32, y f32, rw f32, rh f32, rota f32, c Color)

  // draw_ellipse_filled draws an opaque ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `c` is the fill color.
  pub fn (s Context) draw_ellipse_filled(x f32, y f32, rw f32, rh f32, c Color)

  // draw_ellipse_filled_rotate draws an opaque rotated ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `rota` defines the *rotation* angle of the ellipse, in radians.
  // `c` is the fill color.
  pub fn (s Context) draw_ellipse_filled_rotate(x f32, y f32, rw f32, rh f32, rota f32, c Color)

  // draw_ellipse_thick draws the outline of an ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `th` defines the *thickness* of the ellipse.
  // `c` is the color of the outline.
  pub fn (s Context) draw_ellipse_thick(x f32, y f32, rw f32, rh f32, th f32, c Color)

  // draw_ellipse_thick_rotate draws the outline of an ellipse.
  // `x`,`y` defines the center of the ellipse.
  // `rw` defines the *width* radius of the ellipse.
  // `rh` defines the *height* radius of the ellipse.
  // `th` defines the *thickness* of the ellipse.
  // `rota` defines the *rotation* angle of the ellipse, in radians.
  // `c` is the color of the outline.
  pub fn (s Context) draw_ellipse_thick_rotate(x f32, y f32, rw f32, rh f32, th f32, rota f32, c Color)

  // draw_image draws the provided image onto the screen.
  pub fn (s Context) draw_image(x f32, y f32, width f32, height f32, img_ &Image)

  // draw_image_3d draws an image with a z depth
  pub fn (s Context) draw_image_3d(x f32, y f32, z f32, width f32, height f32, img_ &Image)

  // draw_image_by_id draws an image by its id
  pub fn (s Context) draw_image_by_id(x f32, y f32, width f32, height f32, id int)

  // draw_image_flipped draws the provided image flipped horizontally (use `draw_image_with_config` to flip vertically)
  pub fn (s Context) draw_image_flipped(x f32, y f32, width f32, height f32, img_ &Image)

  // Draw part of an image using uv coordinates
  // img_rect is the size and position (in pixels on screen) of the displayed rectangle (ie the draw_image args)
  // part_rect is the size and position (in absolute pixels in the image) of the wanted part
  // eg. On a 600*600 context, to display only the first 400*400 pixels of a 2000*2000 image
  // on the entire context surface, call :
  // draw_image_part(Rect{0, 0, 600, 600}, Rect{0, 0, 400, 400}, img)
  pub fn (s Context) draw_image_part(img_rect Rect, part_rect Rect, img_ &Image)

  // draw_image_with_config takes in a config that details how the
  // provided image should be drawn onto the screen
  pub fn (s Context) draw_image_with_config(config DrawImageConfig)

  // draw_line draws a line between the points `x,y` and `x2,y2` in color `c`.
  pub fn (s Context) draw_line(x f32, y f32, x2 f32, y2 f32, c Color)

  // draw_line_with_config draws a line between the points `x,y` and `x2,y2` using `PenConfig`.
  // Coordinates, thickness and dash spacing are in logical pixels.
  pub fn (s Context) draw_line_with_config(x f32, y f32, x2 f32, y2 f32, config PenConfig)

  // draw_line_with_thickness draws a centered line between the points `x,y` and `x2,y2`
  // with the given `thickness` and color `c`.
  pub fn (s Context) draw_line_with_thickness(x f32, y f32, x2 f32, y2 f32, thickness f32, c Color)

  // draw_pixel draws one pixel on the screen.
  //
  // NOTE calling this function frequently is very *inefficient*,
  // for drawing shapes it's recommended to draw whole primitives with
  // functions like `draw_rect_empty` or `draw_triangle_empty` etc.
  pub fn (s Context) draw_pixel(x f32, y f32, c Color, params DrawPixelConfig)

  // draw_pixels draws pixels from an array of points [x, y, x2, y2, etc...]
  //
  // NOTE calling this function frequently is very *inefficient*,
  // for drawing shapes it's recommended to draw whole primitives with
  // functions like `draw_rect_empty` or `draw_triangle_empty` etc.
  pub fn (s Context) draw_pixels(points []f32, c Color, params DrawPixelConfig)

  // draw_poly_empty draws the outline of a polygon, given an array of points, and a color.
  // NOTE that the points must be given in clockwise winding order.
  pub fn (s Context) draw_poly_empty(points []f32, c Color)

  // draw_polygon_filled draws a filled polygon.
  // `x`,`y` defines the center of the polygon.
  // `size` defines the size of the polygon.
  // `edges` defines number of edges in the polygon.
  // `rotation` defines rotation of the polygon.
  // `c` is the fill color.
  pub fn (s Context) draw_polygon_filled(x f32, y f32, size f32, edges int, rotation f32, c Color)
  // Draw rect using the current graphics context. Issue the call while recording the frame.
  pub fn (s Context) draw_rect(p DrawRectParams)

  // draw_rect_empty draws the outline of a rectangle.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height and `c` is the color of the outline.
  // Note: it is much more efficient to draw lots of empty rectangles one after the other,
  // without filled rectangles between them, than to draw a mix.
  pub fn (s Context) draw_rect_empty(x f32, y f32, w f32, h f32, c Color)

  // draw_rect_empty_no_context draws the outline of a rectangle, but without saving/restoring the context.
  // It is intended to be used in loops, where you do manually: `ctx.r.begin_lines()` *before* the loop,
  // then draw many rectangles, then call manually `ctx.r.end()` *after* the loop.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height and `c` is the color of the outline.
  // Note: it is much more efficient to draw lots of empty rectangles one after the other,
  // without filled rectangles between them, than to draw a mix.
  pub fn (s Context) draw_rect_empty_no_context(x f32, y f32, w f32, h f32, c Color)

  // draw_rect_filled draws a filled rectangle.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height and `c` is the color of the fill.
  // At fractional DPI scales, integer-positioned one-unit dimensions are pixel-aligned
  // with a consistent thickness of at least one framebuffer pixel.
  // Note: it is much more efficient to draw lots of filled rectangles one after the other,
  // without empty rectangles between them, than to draw a mix.
  pub fn (s Context) draw_rect_filled(x f32, y f32, w f32, h f32, c Color)

  // draw_rect_filled_gradient draws a filled rectangle with a color specified for each corner.
  // Colors are specified counter-clockwise: top-left, bottom-left, bottom-right, top-right.
  pub fn (s Context) draw_rect_filled_gradient(x f32, y f32, w f32, h f32, top_left Color, bottom_left Color, bottom_right Color, top_right Color)

  // draw_rect_filled_no_context draws a filled rectangle, but without saving/restoring the context.
  // It is intended to be used in loops, where you do manually: `ctx.r.begin_quads()` *before* the loop,
  // then draw many rectangles, then call manually `ctx.r.end()` *after* the loop.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height and `c` is the color of the fill.
  // One-unit dimensions use the same pixel alignment as draw_rect_filled.
  // Note: it is much more efficient to draw lots of filled rectangles one after the other,
  // without empty rectangles between them, than to draw a mix.
  pub fn (s Context) draw_rect_filled_no_context(x f32, y f32, w f32, h f32, c Color)

  // draw_rounded_rect_border  draws a rounded rectangle with a border using the given parameters.
  // when border width < 1 or the color is transparent, draws a borderless filled rounded rectangle.
  // when the background is transparent, draws a hollow rounded rectangle with only a border.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height.
  // `r` is the radius of the corner-rounding in pixels.
  // `border_w` is the width of the border,This implementation uses the mainstream inner border scheme (extending inward).
  // `border_c` is the color of the border.
  // `bg` is the background or fill color of the rounded rectangle,supporting transparent colors.
  pub fn (s Context) draw_rounded_rect_border(x f32, y f32, w f32, h f32, r f32, border_w f32, border_c Color, bg Color)

  // draw_rounded_rect_empty draws the outline of a rounded rectangle with a thickness of 1 px.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height.
  // `radius` is the radius of the corner-rounding in pixels.
  // `c` is the color of the outline.
  pub fn (s Context) draw_rounded_rect_empty(x f32, y f32, w f32, h f32, radius f32, c Color)

  // draw_rounded_rect_filled draws a filled rounded rectangle.
  // `x`,`y` is the top-left corner of the rectangle.
  // `w` is the width, `h` is the height .
  // `radius` is the radius of the corner-rounding in pixels.
  // `c` is the color of the filled.
  // it divides the rounded rectangle into 2 shapes, the top rounded part and the bottom rounded part which are connected at both extremes.
  pub fn (s Context) draw_rounded_rect_filled(x f32, y f32, w f32, h f32, radius f32, c Color)

  // draw_rounded_rect_filled_4 draws a filled rounded rectangle with per-corner radii.
  // `tl`, `tr`, `br`, `bl` are the radii for top-left, top-right, bottom-right, bottom-left.
  pub fn (s Context) draw_rounded_rect_filled_4(x f32, y f32, w f32, h f32, tl f32, tr f32, br f32, bl f32, c Color)

  // draw_slice_empty draws the outline of a circle slice/pie
  pub fn (s Context) draw_slice_empty(x f32, y f32, radius f32, start_angle f32, end_angle f32, segments int, c Color)

  // draw_slice_filled draws a filled circle slice/pie
  // `x`,`y` defines the end point of the slice (center of the circle that the slice is part of).
  // `radius` defines the radius ("length") of the slice.
  // `start_angle` is the angle in radians at which the slice starts.
  // `end_angle` is the angle in radians at which the slice ends.
  // `segments` affects how smooth/round the slice is.
  // `c` is the fill color.
  pub fn (s Context) draw_slice_filled(x f32, y f32, radius f32, start_angle f32, end_angle f32, segments int, c Color)

  // draw_square_empty draws the outline of a square.
  // `x`,`y` is the top-left corner of the square.
  // `s` is the length of each side of the square.
  // `c` is the color of the outline.
  pub fn (s Context) draw_square_empty(x f32, y f32, s f32, c Color)

  // draw_square_filled draws a filled square.
  // `x`,`y` is the top-left corner of the square.
  // `s` is the length of each side of the square.
  // `c` is the fill color.
  pub fn (s Context) draw_square_filled(x f32, y f32, s f32, c Color)

  // draw_text draws the string in `text_` starting at top-left position `x`,`y`.
  // Text settings can be provided with `cfg`. Drawing preserves the selected render pipeline.
  pub fn (s Context) draw_text(x int, y int, text_ string, cfg TextCfg)
  // Draw text2 using the current graphics context. Issue the call while recording the frame.
  pub fn (s Context) draw_text2(p DrawTextParams)

  // draw_text draws the string in `text_` starting at top-left position `x`,`y` using
  // default text settings.
  pub fn (s Context) draw_text_def(x int, y int, text string)

  // default draw_text (draw_text_def but without set_text_cfg)
  pub fn (s Context) draw_text_default(x int, y int, text string)

  // draw_triangle_empty draws the outline of a triangle.
  // `x`,`y` defines the first point
  // `x2`,`y2` defines the second point
  // `x3`,`y3` defines the third point
  // `c` is the color of the outline.
  pub fn (s Context) draw_triangle_empty(x f32, y f32, x2 f32, y2 f32, x3 f32, y3 f32, c Color)

  // draw_triangle_filled draws a filled triangle.
  // `x`,`y` defines the first point
  // `x2`,`y2` defines the second point
  // `x3`,`y3` defines the third point
  // `c` is the color of the outline.
  pub fn (s Context) draw_triangle_filled(x f32, y f32, x2 f32, y2 f32, x3 f32, y3 f32, c Color)

  // end finishes all the drawing for the context ctx.
  // All accumulated draw calls before ctx.end(), will be done in a separate Sokol pass.
  //
  // Note: each Sokol pass, has a limit on the number of draw calls, that can be done in it.
  // Once that limit is reached, the whole pass will not draw anything, which can be frustrating.
  //
  // To overcome this limitation, you may use *several passes*, when you want to make thousands
  // of draw calls (for example, if you need to draw thousands of circles/rectangles/sprites etc),
  // where each pass will render just a limited amount of primitives.
  //
  // In the context of the gg module (without dropping to using sgl and gfx directly), it means,
  // that you will need a new pair of ctx.begin() and ctx.end() calls, surrounding all the draw
  // calls, that should be done in each pass.
  //
  // The default ctx.end() is equivalent to ctx.end(how:.clear). It will erase the existing
  // rendered content with the background color, before drawing anything else.
  // You can call ctx.end(how:.passthru) for a pass, that *will not* erase the previously
  // rendered content in the context.
  pub fn (s Context) end(options EndOptions)

  // get_cached_image_by_idx returns a cached `Image` identified by `image_idx`.
  // If image not found, returns a fresh `Image{ok: false}` placeholder, so
  // callers can never mutate shared state through the returned pointer.
  //
  // See also: cache_image
  // See also: remove_cached_image_by_idx
  pub fn (s Context) get_cached_image_by_idx(image_idx int) &Image

  // empty function
  pub fn (s Context) has_text_style() bool

  // is_key_down returns whether the given key is currently pressed.
  // You can use this, if you do not want to implement your own key event handling.
  pub fn (s Context) is_key_down(k KeyCode) bool

  // new_streaming_image returns a cached `image_idx` of a special image, that
  // can be updated *each frame* by calling:  gg.update_pixel_data(image_idx, buf)
  // ... where buf is a pointer to the actual pixel data for the image.
  // Note: you still need to call app.gg.draw_image after that, to actually draw it.
  // Note: Sokol needs to be setup, *before* calling this function. In practice,
  // this often means, that you have to call it once in the `init_fn` callback of
  // gg.new_context, or gg.start, and then store the result in your app instance.
  pub fn (s Context) new_streaming_image(w int, h int, channels int, sicfg StreamingImageConfig) int

  // quit closes the context window and exits the event loop for it
  pub fn (s Context) quit()

  // record_frame records the current frame to a file or stdout.
  // record_frame acts according to settings specified in `gg.recorder_settings`.
  pub fn (s Context) record_frame()

  // refresh_ui requests a complete re-draw of the window contents. It only
  // atomically sets the pending flag, so it is safe to call from any thread.
  // Requests made during drawing are kept for the next frame; the frame thread
  // resets the trailing-frame counter itself.
  pub fn (s Context) refresh_ui()

  // remove_cached_image_by_idx removes an `Image` identified by `image_idx` from the
  // image cache. The slot is kept (marked invalid), with its `id` preserved,
  // so the `img.id == cache index` invariant still holds for stale handles.
  //
  // See also: cache_image
  // See also: get_cached_image_by_idx
  pub fn (s Context) remove_cached_image_by_idx(image_idx int)

  // Resize the context's Window
  pub fn (s Context) resize(width int, height int)

  // run starts the main loop of the context.
  pub fn (s Context) run()

  // scissor_rect clips drawing to the given rectangle in logical pixels.
  // The pixel bounds enclose the scaled rectangle, using the same alignment as filled
  // rectangles for one-unit dimensions. Nonpositive dimensions produce an empty clip.
  // required for ui.DrawDevice interface (with &gg.Context as an instance)
  pub fn (s Context) scissor_rect(x int, y int, w int, h int)

  // scissor_rectf converts logical clip edges to framebuffer pixels once,
  // rounding the outer edges away from the clip. Scaling an integer origin and
  // extent separately truncates twice and can leave a one- or two-pixel seam.
  pub fn (s Context) scissor_rectf(x f64, y f64, w f64, h f64)

  // set_bg_color sets the color of the window background to `c`.
  pub fn (s Context) set_bg_color(c Color)

  // set_text_cfg sets the current text configuration without changing the render pipeline.
  pub fn (s Context) set_text_cfg(cfg TextCfg)

  // empty function
  pub fn (s Context) set_text_style(font_name string, font_path string, size int, color Color, align int, vertical_align int)
  // Show fps using the `gg` API. Use `Context.show_fps` with the context state.
  pub fn (s Context) show_fps()

  // text_atlas_pending_upload reports whether fontstash rasterized glyphs that
  // are not on the GPU yet. Context.end uploads them before drawing the current
  // frame, so callers do not need to request an extra frame for new glyphs.
  pub fn (s Context) text_atlas_pending_upload() bool

  // text_height returns the height of the `string` `s` in pixels.
  pub fn (s Context) text_height(s string) int

  // text_size returns the width and height of the `string` `s` in pixels.
  pub fn (s Context) text_size(s string) (int, int)

  // text_width returns the width of the `string` `s` in pixels.
  pub fn (s Context) text_width(s string) int

  // text_width returns the width of the `string` `s` in pixels.
  pub fn (s Context) text_width_f(s string) f32

  // update_pixel_data is a helper for working with image streams (i.e. images,
  // that are updated dynamically by the CPU on each frame)
  pub fn (s Context) update_pixel_data(cached_image_idx int, buf &u8)

  // window_size returns the current dimensions of the window.
  pub fn (s Context) window_size() Size

  // flush uploads pending glyphs before drawing the font atlas.
  pub fn (s FT) flush()

  // init_sokol_image initializes this `Image` for use with the
  // sokol graphical backend system.
  pub fn (s Image) init_sokol_image() &Image

  // update_pixel_data updates the sokol specific pixel data associated
  // with this `Image`.
  pub fn (s Image) update_pixel_data(buf &u8)

  // with_appkit exposes the borrowed NSWindow pointer only during f.
  pub fn (s NativeWindowLease) with_appkit(f AppKitNativeWindowFn) !

  // with_wayland exposes borrowed wl_display and wl_surface pointers only during f.
  pub fn (s NativeWindowLease) with_wayland(f WaylandNativeWindowFn) !

  // with_win32 exposes the borrowed HWND only during f.
  pub fn (s NativeWindowLease) with_win32(f Win32NativeWindowFn) !

  // with_x11 exposes borrowed Display and Window handles only during f.
  pub fn (s NativeWindowLease) with_x11(f X11NativeWindowFn) !

  // str returns a diagnostic portal-parent lease identity.
  pub fn (s PortalParentLeaseId) str() string

  // str returns a diagnostic portal-parent request identity.
  pub fn (s PortalParentRequestId) str() string

  // to_css_string returns a CSS compatible string of the TextCfg `cfg`.
  // For example: `'mono 14px serif'`.
  pub fn (s TextCfg) to_css_string() string

  // graphics_available reports whether managed graphics teardown is still permitted.
  pub fn (s WindowCleanupContext) graphics_available() bool

  // metrics returns the final immutable metrics snapshot supplied to cleanup.
  pub fn (s WindowCleanupContext) metrics() WindowMetrics

  // reason identifies why the window's render lifetime is ending.
  pub fn (s WindowCleanupContext) reason() WindowCleanupReason

  // render_target_info returns the final render-target contract supplied to cleanup.
  pub fn (s WindowCleanupContext) render_target_info() WindowRenderTargetInfo

  // window_id identifies the window that owns this cleanup callback.
  pub fn (s WindowCleanupContext) window_id() WindowId

  // with_native_window borrows the backend's live native window for the duration of the callback.
  pub fn (s WindowCleanupContext) with_native_window(f NativeWindowBorrowFn) !

  // with_resources grants managed resource teardown authority during cleanup.
  pub fn (s WindowCleanupContext) with_resources(f WindowResourceFn) !

  // capabilities reports the app backend capabilities captured for this context.
  pub fn (s WindowContext) capabilities() Capabilities

  // draw_rect_empty draws a one-pixel outline rectangle into this window's current draw frame.
  // Coordinates are in window framebuffer pixels with top-left origin.
  pub fn (s WindowContext) draw_rect_empty(x f32, y f32, w f32, h f32, color Color)

  // draw_rect_filled draws a filled rectangle into this window's current draw frame.
  // Coordinates are in window framebuffer pixels with top-left origin.
  pub fn (s WindowContext) draw_rect_filled(x f32, y f32, w f32, h f32, color Color)

  // exists reports whether this context still targets a live window.
  pub fn (s WindowContext) exists() bool

  // frame_info returns the immutable window and target snapshot bound to this frame callback.
  pub fn (s WindowContext) frame_info() WindowFrameInfo

  // framebuffer_size returns the current render target size in pixels.
  pub fn (s WindowContext) framebuffer_size() Size

  // logical_bounds returns the current logical drawable rectangle with an origin of zero.
  pub fn (s WindowContext) logical_bounds() WindowLogicalRect

  // logical_size returns the current drawable size in logical coordinates.
  pub fn (s WindowContext) logical_size() WindowLogicalSize

  // logical_to_pixel_rect converts a logical rectangle using this frame's admitted metrics.
  pub fn (s WindowContext) logical_to_pixel_rect(rect WindowLogicalRect) WindowPixelRect

  // pixel_bounds returns the current framebuffer rectangle with an origin of zero.
  pub fn (s WindowContext) pixel_bounds() WindowPixelRect

  // pixel_to_logical_rect converts a framebuffer rectangle using this frame's admitted metrics.
  pub fn (s WindowContext) pixel_to_logical_rect(rect WindowPixelRect) WindowLogicalRect

  // request_image_readback queues an asynchronous full-image or bounded-region
  // readback of a managed single-sample 2D image created with render_target: true.
  // The result is terminal and ordered.
  pub fn (s WindowContext) request_image_readback(id WindowImageId, config WindowReadbackConfig) !WindowReadbackId

  // size returns the current draw size. Logical scaling will be added with native DPI routing.
  pub fn (s WindowContext) size() Size

  // window_id returns the id routed to this draw context.
  pub fn (s WindowContext) window_id() WindowId

  // with_offscreen runs a managed render pass against managed offscreen attachments.
  pub fn (s WindowContext) with_offscreen(config WindowOffscreenPassConfig, f WindowPassFn) !

  // with_offscreen_sgl runs scoped SGL drawing against managed offscreen attachments.
  pub fn (s WindowContext) with_offscreen_sgl(config WindowOffscreenPassConfig, f WindowSglFn) !

  // with_resources grants managed resource authority scoped to the current frame callback.
  pub fn (s WindowContext) with_resources(f WindowResourceFn) !

  // with_swapchain runs a managed render pass against the current window swapchain.
  pub fn (s WindowContext) with_swapchain(action gfx.PassAction, f WindowPassFn) !

  // with_swapchain_sgl runs scoped SGL drawing against the current window swapchain.
  pub fn (s WindowContext) with_swapchain_sgl(action gfx.PassAction, f WindowSglFn) !

  // str returns a diagnostic representation of a WindowId.
  pub fn (s WindowId) str() string

  // metrics returns the immutable window metrics admitted for initialization.
  pub fn (s WindowInitContext) metrics() WindowMetrics

  // render_target_info returns the render-target contract admitted for initialization.
  pub fn (s WindowInitContext) render_target_info() WindowRenderTargetInfo

  // window_id identifies the window that owns this initialization callback.
  pub fn (s WindowInitContext) window_id() WindowId

  // with_resources grants managed resource authority scoped to the initialization callback.
  pub fn (s WindowInitContext) with_resources(f WindowResourceFn) !

  // str returns a diagnostic monitor identity without exposing mutable fields.
  pub fn (s WindowMonitorId) str() string

  // apply_bindings binds managed buffers, images, and samplers for this pass.
  pub fn (s WindowPassContext) apply_bindings(bindings WindowBindings) !

  // apply_pipeline selects a managed pipeline for subsequent draw calls in this pass.
  pub fn (s WindowPassContext) apply_pipeline(id WindowPipelineId) !

  // apply_scissor sets the framebuffer-space scissor rectangle for the active managed pass.
  pub fn (s WindowPassContext) apply_scissor(rect WindowPixelRect) !

  // apply_uniforms uploads one shader-stage uniform block for this pass.
  pub fn (s WindowPassContext) apply_uniforms(stage gfx.ShaderStage, block int, data &gfx.Range) !

  // apply_viewport sets the framebuffer-space viewport for the active managed pass.
  pub fn (s WindowPassContext) apply_viewport(rect WindowPixelRect) !

  // draw submits indexed or non-indexed geometry through the active managed pass.
  pub fn (s WindowPassContext) draw(base_element int, num_elements int, num_instances int) !

  // append_buffer appends data to a managed streaming buffer and returns its byte offset.
  pub fn (s WindowResourceContext) append_buffer(id WindowBufferId, data &gfx.Range) !int

  // make_attachments creates attachments owned by the resource context's scope from managed images.
  pub fn (s WindowResourceContext) make_attachments(config WindowAttachmentsConfig) !WindowAttachmentsId

  // make_buffer creates a buffer owned by the resource context's scope.
  pub fn (s WindowResourceContext) make_buffer(desc &gfx.BufferDesc) !WindowBufferId

  // make_image creates an image owned by the resource context's scope.
  pub fn (s WindowResourceContext) make_image(desc &gfx.ImageDesc) !WindowImageId

  // make_pipeline creates a pipeline owned by the resource context's scope using a managed shader.
  pub fn (s WindowResourceContext) make_pipeline(desc &gfx.PipelineDesc, shader WindowShaderId) !WindowPipelineId

  // make_sampler creates a sampler owned by the resource context's scope.
  pub fn (s WindowResourceContext) make_sampler(desc &gfx.SamplerDesc) !WindowSamplerId

  // make_sgl_pipeline creates an SGL pipeline owned by the resource context's scope.
  pub fn (s WindowResourceContext) make_sgl_pipeline(desc &gfx.PipelineDesc) !WindowSglPipelineId

  // make_sgl_pipeline_with_shader creates an SGL pipeline owned by the resource context's scope using a managed shader.
  pub fn (s WindowResourceContext) make_sgl_pipeline_with_shader(desc &gfx.PipelineDesc, shader WindowShaderId) !WindowSglPipelineId

  // make_shader creates a shader owned by the resource context's scope.
  pub fn (s WindowResourceContext) make_shader(desc &gfx.ShaderDesc) !WindowShaderId

  // replace_image recreates a managed image and returns the replacement generation.
  pub fn (s WindowResourceContext) replace_image(id WindowImageId, desc &gfx.ImageDesc) !WindowImageId

  // retire_attachments releases managed attachments and invalidates their identifier.
  pub fn (s WindowResourceContext) retire_attachments(id WindowAttachmentsId) !

  // retire_buffer releases a managed buffer and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_buffer(id WindowBufferId) !

  // retire_image releases a managed image and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_image(id WindowImageId) !

  // retire_pipeline releases a managed pipeline and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_pipeline(id WindowPipelineId) !

  // retire_sampler releases a managed sampler and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_sampler(id WindowSamplerId) !

  // retire_sgl_pipeline releases a managed SGL pipeline and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_sgl_pipeline(id WindowSglPipelineId) !

  // retire_shader releases a managed shader and invalidates its identifier.
  pub fn (s WindowResourceContext) retire_shader(id WindowShaderId) !

  // update_buffer replaces the contents of a managed buffer.
  pub fn (s WindowResourceContext) update_buffer(id WindowBufferId, data &gfx.Range) !

  // update_image replaces the uploaded contents of a managed image.
  pub fn (s WindowResourceContext) update_image(id WindowImageId, data &gfx.ImageData) !

  // begin_line_strip starts a connected-line batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_line_strip()

  // begin_lines starts an independent-line batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_lines()

  // begin_points starts a point primitive batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_points()

  // begin_quads starts a quad batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_quads()

  // begin_triangle_strip starts a connected-triangle batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_triangle_strip()

  // begin_triangles starts an independent-triangle batch that must be closed with `end`.
  pub fn (s WindowSglContext) begin_triangles()

  // c1i sets a packed RGBA color for subsequently emitted vertices.
  pub fn (s WindowSglContext) c1i(rgba u32)

  // c3b sets a byte RGB color for subsequently emitted vertices.
  pub fn (s WindowSglContext) c3b(red u8, green u8, blue u8)

  // c3f sets a floating-point RGB color for subsequently emitted vertices.
  pub fn (s WindowSglContext) c3f(red f32, green f32, blue f32)

  // c4b sets a byte RGBA color for subsequently emitted vertices.
  pub fn (s WindowSglContext) c4b(red u8, green u8, blue u8, alpha u8)

  // c4f sets a floating-point RGBA color for subsequently emitted vertices.
  pub fn (s WindowSglContext) c4f(red f32, green f32, blue f32, alpha f32)

  // default_pipeline selects SGL's built-in pipeline through the legacy alias.
  pub fn (s WindowSglContext) default_pipeline()

  // defaults restores SGL's default drawing state for this window context.
  pub fn (s WindowSglContext) defaults()

  // disable_texture disables texture sampling for subsequent SGL vertices.
  pub fn (s WindowSglContext) disable_texture()

  // enable_texture enables sampling from the texture selected on this window context.
  pub fn (s WindowSglContext) enable_texture()

  // end closes the current primitive batch and records it for this window's SGL pass.
  pub fn (s WindowSglContext) end()

  // frustum multiplies the selected SGL matrix by a perspective frustum projection.
  pub fn (s WindowSglContext) frustum(left f32, right f32, bottom f32, top f32, near_plane f32, far_plane f32)

  // load_default_pipeline selects SGL's built-in pipeline for subsequent drawing.
  pub fn (s WindowSglContext) load_default_pipeline()

  // load_identity replaces the selected SGL matrix with the identity matrix.
  pub fn (s WindowSglContext) load_identity()

  // load_matrix replaces the selected SGL matrix with a column-major matrix.
  pub fn (s WindowSglContext) load_matrix(matrix []f32)

  // load_pipeline selects a window-owned SGL pipeline for subsequent drawing.
  pub fn (s WindowSglContext) load_pipeline(id WindowSglPipelineId) !

  // load_transpose_matrix replaces the selected SGL matrix with the transpose of `matrix`.
  pub fn (s WindowSglContext) load_transpose_matrix(matrix []f32)

  // lookat multiplies the selected SGL matrix by a camera view transform.
  pub fn (s WindowSglContext) lookat(eye_x f32, eye_y f32, eye_z f32, center_x f32, center_y f32, center_z f32, up_x f32, up_y f32, up_z f32)

  // matrix_mode_modelview selects the model-view matrix stack for subsequent operations.
  pub fn (s WindowSglContext) matrix_mode_modelview()

  // matrix_mode_projection selects the projection matrix stack for subsequent operations.
  pub fn (s WindowSglContext) matrix_mode_projection()

  // matrix_mode_texture selects the texture matrix stack for subsequent operations.
  pub fn (s WindowSglContext) matrix_mode_texture()

  // mult_matrix multiplies the selected SGL matrix by a column-major matrix.
  pub fn (s WindowSglContext) mult_matrix(matrix []f32)

  // mult_transpose_matrix multiplies the selected SGL matrix by the transpose of `matrix`.
  pub fn (s WindowSglContext) mult_transpose_matrix(matrix []f32)

  // ortho multiplies the selected SGL matrix by an orthographic projection.
  pub fn (s WindowSglContext) ortho(left f32, right f32, bottom f32, top f32, near_plane f32, far_plane f32)

  // perspective multiplies the selected SGL matrix by a perspective projection.
  pub fn (s WindowSglContext) perspective(fov_y f32, aspect f32, z_near f32, z_far f32)

  // point_size sets the rasterized size of subsequently emitted points.
  pub fn (s WindowSglContext) point_size(size f32)

  // pop_matrix restores the selected SGL matrix from its current stack.
  pub fn (s WindowSglContext) pop_matrix()

  // pop_pipeline restores the previous SGL pipeline selection from its stack.
  pub fn (s WindowSglContext) pop_pipeline()

  // push_matrix saves the selected SGL matrix on its current stack.
  pub fn (s WindowSglContext) push_matrix()

  // push_pipeline saves the current SGL pipeline selection on its stack.
  pub fn (s WindowSglContext) push_pipeline()

  // rotate applies an axis-angle rotation to the selected SGL matrix.
  pub fn (s WindowSglContext) rotate(angle_rad f32, x f32, y f32, z f32)

  // scale applies a three-axis scale to the selected SGL matrix.
  pub fn (s WindowSglContext) scale(x f32, y f32, z f32)

  // scissor_rect sets an integer framebuffer scissor for subsequent SGL drawing.
  pub fn (s WindowSglContext) scissor_rect(x int, y int, width int, height int, origin_top_left bool)

  // scissor_rectf sets a floating-point framebuffer scissor for subsequent SGL drawing.
  pub fn (s WindowSglContext) scissor_rectf(x f32, y f32, width f32, height f32, origin_top_left bool)

  // t2f sets the texture coordinates attached to subsequently emitted vertices.
  pub fn (s WindowSglContext) t2f(u f32, v f32)

  // texture selects a window-owned image and sampler for subsequent textured primitives.
  pub fn (s WindowSglContext) texture(image WindowImageId, sampler WindowSamplerId) !

  // translate applies a three-axis translation to the selected SGL matrix.
  pub fn (s WindowSglContext) translate(x f32, y f32, z f32)

  // v2f emits a 2D vertex using the current color and texture coordinates.
  pub fn (s WindowSglContext) v2f(x f32, y f32)

  // v2f_c1i emits a 2D vertex with a packed RGBA color.
  pub fn (s WindowSglContext) v2f_c1i(x f32, y f32, rgba u32)

  // v2f_c3b emits a 2D vertex with a byte RGB color.
  pub fn (s WindowSglContext) v2f_c3b(x f32, y f32, red u8, green u8, blue u8)

  // v2f_c3f emits a 2D vertex with a floating-point RGB color.
  pub fn (s WindowSglContext) v2f_c3f(x f32, y f32, red f32, green f32, blue f32)

  // v2f_c4b emits a 2D vertex with a byte RGBA color.
  pub fn (s WindowSglContext) v2f_c4b(x f32, y f32, red u8, green u8, blue u8, alpha u8)

  // v2f_c4f emits a 2D vertex with a floating-point RGBA color.
  pub fn (s WindowSglContext) v2f_c4f(x f32, y f32, red f32, green f32, blue f32, alpha f32)

  // v2f_t2f emits a 2D vertex with explicit texture coordinates and the current color.
  pub fn (s WindowSglContext) v2f_t2f(x f32, y f32, u f32, v f32)

  // v2f_t2f_c1i emits a 2D vertex with texture coordinates and a packed RGBA color.
  pub fn (s WindowSglContext) v2f_t2f_c1i(x f32, y f32, u f32, v f32, rgba u32)

  // v2f_t2f_c3b emits a 2D vertex with texture coordinates and a byte RGB color.
  pub fn (s WindowSglContext) v2f_t2f_c3b(x f32, y f32, u f32, v f32, red u8, green u8, blue u8)

  // v2f_t2f_c3f emits a 2D vertex with texture coordinates and a floating-point RGB color.
  pub fn (s WindowSglContext) v2f_t2f_c3f(x f32, y f32, u f32, v f32, red f32, green f32, blue f32)

  // v2f_t2f_c4b emits a 2D vertex with texture coordinates and a byte RGBA color.
  pub fn (s WindowSglContext) v2f_t2f_c4b(x f32, y f32, u f32, v f32, red u8, green u8, blue u8, alpha u8)

  // v2f_t2f_c4f emits a 2D vertex with texture coordinates and a floating-point RGBA color.
  pub fn (s WindowSglContext) v2f_t2f_c4f(x f32, y f32, u f32, v f32, red f32, green f32, blue f32, alpha f32)

  // v3f emits a 3D vertex using the current color and texture coordinates.
  pub fn (s WindowSglContext) v3f(x f32, y f32, z f32)

  // v3f_c1i emits a 3D vertex with a packed RGBA color.
  pub fn (s WindowSglContext) v3f_c1i(x f32, y f32, z f32, rgba u32)

  // v3f_c3b emits a 3D vertex with a byte RGB color.
  pub fn (s WindowSglContext) v3f_c3b(x f32, y f32, z f32, red u8, green u8, blue u8)

  // v3f_c3f emits a 3D vertex with a floating-point RGB color.
  pub fn (s WindowSglContext) v3f_c3f(x f32, y f32, z f32, red f32, green f32, blue f32)

  // v3f_c4b emits a 3D vertex with a byte RGBA color.
  pub fn (s WindowSglContext) v3f_c4b(x f32, y f32, z f32, red u8, green u8, blue u8, alpha u8)

  // v3f_c4f emits a 3D vertex with a floating-point RGBA color.
  pub fn (s WindowSglContext) v3f_c4f(x f32, y f32, z f32, red f32, green f32, blue f32, alpha f32)

  // v3f_t2f emits a 3D vertex with explicit texture coordinates and the current color.
  pub fn (s WindowSglContext) v3f_t2f(x f32, y f32, z f32, u f32, v f32)

  // v3f_t2f_c1i emits a 3D vertex with texture coordinates and a packed RGBA color.
  pub fn (s WindowSglContext) v3f_t2f_c1i(x f32, y f32, z f32, u f32, v f32, rgba u32)

  // v3f_t2f_c3b emits a 3D vertex with texture coordinates and a byte RGB color.
  pub fn (s WindowSglContext) v3f_t2f_c3b(x f32, y f32, z f32, u f32, v f32, red u8, green u8, blue u8)

  // v3f_t2f_c3f emits a 3D vertex with texture coordinates and a floating-point RGB color.
  pub fn (s WindowSglContext) v3f_t2f_c3f(x f32, y f32, z f32, u f32, v f32, red f32, green f32, blue f32)

  // v3f_t2f_c4b emits a 3D vertex with texture coordinates and a byte RGBA color.
  pub fn (s WindowSglContext) v3f_t2f_c4b(x f32, y f32, z f32, u f32, v f32, red u8, green u8, blue u8, alpha u8)

  // v3f_t2f_c4f emits a 3D vertex with texture coordinates and a floating-point RGBA color.
  pub fn (s WindowSglContext) v3f_t2f_c4f(x f32, y f32, z f32, u f32, v f32, red f32, green f32, blue f32, alpha f32)

  // viewport sets the framebuffer viewport used by subsequent SGL drawing.
  pub fn (s WindowSglContext) viewport(x int, y int, width int, height int, origin_top_left bool)

  // android_dpi_scale returns the scale factor of the device.
  pub fn android_dpi_scale() f32

  // capabilities_for_backend reports capabilities for a backend policy.
  pub fn capabilities_for_backend(backend MultiWindowBackend) !Capabilities

  // capabilities_for_backend_with_renderer reports capabilities while requiring
  // renderer startup. Compile with `-d gg_multiwindow` to enable this API.
  pub fn capabilities_for_backend_with_renderer(backend MultiWindowBackend) !Capabilities

  // color_from_string returns a Color, corresponding to the given string,
  // or the opaque black Color if the string is neither a known color name,
  // nor a valid hex color, nor a supported length.
  // The hex form accepts the CSS shorthand notations: #RGB and #RGBA, where every digit
  // is doubled, as well as the full #RRGGBB and #RRGGBBAA forms, where the last
  // two digits (when present) give the alpha channel.
  // Invalid hex digits or lengths return black.
  pub fn color_from_string(s string) Color
  // Create default pass using the `gg` API. Import `gg` and call `gg.create_default_pass`.
  pub fn create_default_pass(action gfx.PassAction) gfx.Pass
  // Darwin create image using the `gg` API. Import `gg` and call `gg.darwin_create_image`.
  pub fn darwin_create_image(path string) Image

  // darwin_draw_circle fills a circle in the current macOS graphics context.
  pub fn darwin_draw_circle(x f32, y f32, d f32, color Color)

  // darwin_draw_circle_empty draws a circle outline in the current macOS graphics context.
  pub fn darwin_draw_circle_empty(x f32, y f32, d f32, color Color)
  // Darwin draw image using the `gg` API. Import `gg` and call `gg.darwin_draw_image`.
  pub fn darwin_draw_image(x f32, y f32, w f32, h f32, img &Image)

  // darwin_draw_rect fills a rectangle in the current macOS graphics context.
  pub fn darwin_draw_rect(x f32, y f32, width f32, height f32, c Color)
  // Darwin draw string using the `gg` API. Import `gg` and call `gg.darwin_draw_string`.
  pub fn darwin_draw_string(x int, y int, s string, cfg TextCfg)
  // Darwin text width using the `gg` API. Import `gg` and call `gg.darwin_text_width`.
  pub fn darwin_text_width(s string) int
  // Darwin text width with configuration using the `gg` API. Import `gg` and call `gg.darwin_text_width_with_cfg`.
  pub fn darwin_text_width_with_cfg(s string, cfg TextCfg) int

  // darwin_window_refresh schedules the active window's redraw on the main queue.
  pub fn darwin_window_refresh()

  // dpi_scale returns the DPI scale coefficient for the screen.
  // Do not use for Android development, use `Context.scale` instead.
  pub fn dpi_scale() f32

  // frgb builds a Color instance from the given floating point values (between 0.0 and 1.0) r, g, b
  pub fn frgb(r T, g T, b T) Color

  // frgba builds a Color instance from the given floating point values (between 0.0 and 1.0) r, g, b, a
  // Inputs outside [0.0, 1.0] are clamped to the nearest bound, and NaN is treated as 0.0.
  pub fn frgba(r T, g T, b T, a T) Color

  // gg_get_screen_size returns the size of the current window's screen, or the main screen.
  pub fn gg_get_screen_size() Size
  // Gg macos resize window using the `gg` API. Import `gg` and call `gg.gg_macos_resize_window`.
  pub fn gg_macos_resize_window(window_ptr voidptr, width int, height int)
  // Gg macos set window resizable using the `gg` API. Import `gg` and call `gg.gg_macos_set_window_resizable`.
  pub fn gg_macos_set_window_resizable(window_ptr voidptr, resizable bool)
  // Gg set force mono using the `gg` API. Import `gg` and call `gg.gg_set_force_mono`.
  pub fn gg_set_force_mono(on int)

  // hex takes in a 32 bit integer and splits its lower 24 bits into 3 byte values r, g, b.
  // The top byte is ignored, so an ARGB value like 0xAARRGGBB loses its alpha;
  // the resulting alpha is always 255 (opaque). Use rgba() or color_from_string()
  // with the #RRGGBBAA form when an explicit alpha is needed.
  pub fn hex(color u32) Color

  // high_dpi returns true if `gg` is running on a high DPI monitor or screen.
  pub fn high_dpi() bool

  // is it fullscreen
  pub fn is_fullscreen() bool

  // new_app creates a gg multi-window application.
  pub fn new_app(config AppConfig) !&App

  // new_context returns an initialized `Context` allocated on the heap.
  pub fn new_context(cfg Config) &Context

  // rgb builds a Color instance from the given r, g, b u8 values
  pub fn rgb(r u8, g u8, b u8) Color

  // rgba builds a Color instance from the given r, g, b, a u8 values
  pub fn rgba(r u8, g u8, b u8, a u8) Color

  // screen_size returns the size of the active screen.
  pub fn screen_size() Size

  // set_window_title sets main window's title
  pub fn set_window_title(title string)

  // start creates a new context and runs it right away.
  // It is a convenient way to start short/throwaway gg based prototypes,
  // that do not need to keep and update their own state, like simple
  // animations/visualisations that depend only on the time, or the ctx.frame counter.
  // Use gg.new_context() for more complex ones.
  pub fn start(cfg Config)

  // toggle fullscreen
  pub fn toggle_fullscreen()
  // Suspend event processing until the window system delivers an event.
  pub fn wait_events()

  // window_size returns the `Size` of the active window.
  // Do not use for Android development, use `Context.window_size()` instead.
  pub fn window_size() Size

  // window_size_real_pixels returns the `Size` of the active window without scale
  pub fn window_size_real_pixels() Size

  // App is the additive multi-window facade for gg users.
  //
  // Native handles, window registry, lifecycle and owner queue are managed by
  // the lower-level core; gg.App exposes the public gg-facing API.
  pub struct App {
  pub:
    // Config of `App`. Used by `create_window()` and `capabilities()`.
    config AppConfig
  }

  // AppConfig configures a multi-window gg application facade. app_id supplies
  // the native application identity where supported (currently Wayland xdg-shell).
  pub struct AppConfig {
  pub:
    // Set app ID when constructing `AppConfig`. Pass to `gg.new_app()`.
    app_id string
    // Set backend when constructing `AppConfig`. Defaults to `.auto`.
    backend MultiWindowBackend

    // Defaults to `128` when omitted from the `AppConfig` initializer.
    queue_size int
    // Controls require renderer for `AppConfig`. Example initializer: `require_renderer: true`.
    require_renderer bool
  }

  // Capabilities reports the active gg.App backend-wide contract. Optional
  // per-window service/readback queries remain authoritative for runtime state.
  pub struct Capabilities {
  pub:
    // Backend of `Capabilities`. Example initializer: `backend: app.config.backend`.
    backend MultiWindowBackend
    // Flag indicating cursor shapes for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    cursor_shapes bool
    // Flag indicating d3d11 for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    d3d11 bool
    // Flag indicating drop events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    drop_events bool
    // Flag indicating explicit swapchain for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    explicit_swapchain bool
    // Flag indicating focus events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    focus_events bool
    // Flag indicating GL for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    gl bool
    // Flag indicating input events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    input_events bool
    // Flag indicating interactive move resize for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    interactive_move_resize bool
    // Flag indicating keyboard events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    keyboard_events bool
    // Flag indicating metal for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    metal bool
    // Flag indicating mock for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    mock bool
    // Flag indicating mouse events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    mouse_events bool
    // Flag indicating multi window for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    multi_window bool
    // Flag indicating native for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    native bool
    // Flag indicating native decorations for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    native_decorations bool
    // Flag indicating owner queue for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    owner_queue bool
    // Flag indicating readback for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    readback bool
    // Flag indicating text events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    text_events bool
    // Flag indicating touch events for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    touch_events bool
    // Flag indicating wayland for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    wayland bool
    // Flag indicating win32 for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    win32 bool
    // Flag indicating x11 for `Capabilities`. Returned by `gg.App.capabilities()` and `gg.WindowContext.capabilities()`.
    x11 bool
  }

  // ClipboardRequestId identifies one accepted asynchronous clipboard request.
  pub struct ClipboardRequestId {
  }

  // ClipboardResult is the terminal result matched to ClipboardRequestId.
  pub struct ClipboardResult {
  pub:
    // Failure information returned for this `ClipboardResult` operation. Check it before relying on the associated data. Example initializer: `error: event.clipboard.error`.
    error string
    // Identifier used to distinguish this `ClipboardResult` from other entries. ClipboardResult is the terminal result matched to ClipboardRequestId.
    id ClipboardRequestId
    // Status of `ClipboardResult`. ClipboardResult is the terminal result matched to ClipboardRequestId.
    status WindowServiceStatus
    // Text of `ClipboardResult`. Example initializer: `text: event.clipboard.text`.
    text string
    // Window of `ClipboardResult`. ClipboardResult is the terminal result matched to ClipboardRequestId.
    window WindowId
  }

  // Color represents a 32 bit color value in sRGB format
  pub struct Color {
  pub:

    // Defaults to `255` when omitted from the `Color` initializer.
    a u8
    // Blue color channel of `Color`. Example initializer: `b: 0`. Used by `over()` and `eq()`.
    b u8
    // Green color channel of `Color`. Example initializer: `g: 0`. Used by `over()` and `eq()`.
    g u8
    // Red color channel of `Color`. Example initializer: `r: 0`. Used by `over()` and `eq()`.
    r u8
  }
  // Represents config in `gg`. Pass to `gg.new_context()` and `gg.start()`.
  pub struct Config {
  pub:
    // Request a window that stays above other windows. This legacy option can be ignored by the current backend.
    always_on_top bool

    // The background color of the window. By default, the first thing gg does in ctx.begin(), is clear the whole buffer with that color.
    bg_color Color

    // create the window without native decorations when supported by the platform backend
    borderless_window bool

    // Called once per character (after the key is pressed down, and then released). Note that you can access the character/utf8 rune here, not just the scan code.
    char_fn FNChar

    // Called once, after Sokol determines that the application is finished/closed. Put your app specific cleanup/free actions here.
    cleanup_fn FNCb

    // Called once when the mouse/touch button is clicked.
    click_fn FNClick
    // Legacy request to create the graphics window during setup. Support depends on the backend’s event loop.
    create_window bool
    // Set custom bold font path when constructing `Config`. Pass to `gg.new_context()` and `gg.start()`.
    custom_bold_font_path string

    // drag&drop
    // enable file dropping (drag'n'drop), default is false
    enable_dragndrop bool

    // Called once when the mouse/touch point enters again the window.
    enter_fn FNEvent

    // Called once per each user initiated event, received by Sokol/GG.
    event_fn FNEvent

    // Called once per Sokol error/log message. TODO: currently it does nothing with latest Sokol, reimplement using Sokol's new sapp_logger APIs.
    fail_fn FNFail
    // Set font bytes bold when constructing `Config`. Iterate over `obj.font_bytes_bold` or inspect `obj.font_bytes_bold.len` before indexing.
    font_bytes_bold []u8
    // Set font bytes italic when constructing `Config`. Iterate over `obj.font_bytes_italic` or inspect `obj.font_bytes_italic.len` before indexing.
    font_bytes_italic []u8
    // Set font bytes mono when constructing `Config`. Iterate over `obj.font_bytes_mono` or inspect `obj.font_bytes_mono.len` before indexing.
    font_bytes_mono []u8

    // font bytes for embedding
    font_bytes_normal []u8

    // ved needs this
    // init_text bool
    font_path string
    // Legacy default text size. Set the size in the text configuration passed to drawing operations for explicit control.
    font_size int

    // Called once per frame, usually 60 times a second (depends on swap_interval). See also https://dri.freedesktop.org/wiki/ConfigurationOptions/#synchronizationwithverticalrefreshswapintervals
    frame_fn FNCb

    // wait_events       bool // set this to true for UIs, to save power
    // set this to true, if you want your window to start in fullscreen mode (suitable for games/demos/screensavers)
    fullscreen bool

    // desired start height of the window
    height int
    // the id/name of the canvas element, that will be used to render GG apps
    html5_canvas_name string
    // Set icon when constructing `Config`. Used by `new_context()`.
    icon sapp.IconDesc

    // Called once, after Sokol has finished its setup. Some gg and Sokol functions have to be called *in this* callback, or after this callback, but not before
    init_fn FNCb

    // Called once per key press, no matter how long the key is held down. Note that here you can access the scan code/physical key, but not the logical character.
    keydown_fn FNKeyDown

    // Called once per key press, when the key is released.
    keyup_fn FNKeyUp

    // Called once when the mouse/touch point leaves the window.
    leave_fn FNEvent

    // max length in bytes of a dropped UTF-8 file path (default: 2048)
    max_dropped_file_path_length int

    // max number of dropped files to process (default: 1)
    max_dropped_files int

    // desired minimum height of the window
    min_height int

    // desired minimum width of the window
    min_width int

    // Called while the mouse/touch point is moving.
    move_fn FNMove
    // Set native frame function when constructing `Config`. Defaults to `unsafe { nil }`.
    native_frame_fn FNCb

    // Cocoa on macOS/iOS, GDI+ on Windows
    native_rendering bool

    // Called once per each user initiated event, received by Sokol/GG. Same as event_fn, just the parameter order is different. TODO: deprecate this, in favor of event_fn
    on_event FNEvent2

    // Called when the user closes the app window.
    quit_fn FNEvent

    // prevent user-initiated resizing when supported by the platform backend
    resizable bool

    // Called once when the window has changed its size.
    resized_fn FNEvent
    // Legacy high-density display option. Query the active drawing scale before converting between logical coordinates and pixels.
    retina bool

    // bigger values usually have performance impact, but can produce smoother/antialiased lines, if you draw lines or polygons (2 is usually good enough)
    sample_count int

    // Defaults to `1.0` when omitted from the `Config` initializer.
    scale f32

    // Called while the user is scrolling. The direction of scrolling is indicated by either 1 or -1.
    scroll_fn FNEvent

    // 1 = 60fps, 2 = 30fps etc. Honored on Windows, macOS, Linux, iOS, and HTML5; Android support is not implemented yet.
    swap_interval int

    // default texture filter for newly created images; use `.nearest` for pixel art scaling
    texture_filter TextureFilter

    // refreshes only on events to save CPU usage
    ui_mode bool

    // Called once when the mouse/touch button is released.
    unclick_fn FNUnClick

    // Called once at the start of each frame, so usually ~60 times a second. The first argument is the delta `dt` time passed, since the *previous* update call (in seconds).
    update_fn FNUpdate

    // a custom pointer to the application data/instance. When it is not set explicitly, it will default to a pointer to the current gg.Context instance.
    user_data voidptr

    // desired start width of the window
    width int

    // window_user_ptr voidptr
    // the desired title of the window
    window_title string
  }
  // Represents context in `gg`. Returned by `gg.new_context()`.
  pub struct Context {
  pub:
    // Background color used when clearing the drawing surface before rendering the next frame. Used by `set_bg_color()` and `begin()`.
    bg_color Color
    // Clear pass of `Context`. Used by `set_bg_color()`.
    clear_pass gfx.PassAction
    // Config of `Context`. Used by `create_image()` and `create_image_with_size()`.
    config Config
    // Flag indicating font inited for `Context`. Used by `end()` and `show_fps()`.
    font_inited bool

    // *before* the current event was different
    fps FPSConfig

    // the current frame counted from the start of the application; always increasing
    frame u64

    // enforces swap_interval as a fallback when the platform ignores vsync.
    frame_timer time.StopWatch
    // Ft referenced by `Context`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `end()` and `draw_text_default()`.
    ft &FT
    // Whether `Context` has started. Returned by `gg.new_context()`.
    has_started bool
    // Vertical extent of `Context`. Used by `draw_line()` and `draw_rect_filled()`.
    height int

    // the current key modifiers
    key_modifiers Modifier

    // whether the pressed key was an autorepeated one
    key_repeat bool

    // Note: when there is an update_fn, this timer is reset by GG itself, at the start of each frame.
    mbtn_mask u8

    // typed version of mbtn_mask; easier to use for user programs
    mouse_buttons MouseButtons
    // Mouse dx of `Context`. Returned by `gg.new_context()`.
    mouse_dx int
    // Mouse dy of `Context`. Returned by `gg.new_context()`.
    mouse_dy int
    // Mouse position x of `Context`. Returned by `gg.new_context()`.
    mouse_pos_x int
    // Mouse position y of `Context`. Returned by `gg.new_context()`.
    mouse_pos_y int
    // Flag indicating native rendering for `Context`. Used by `draw_line()` and `draw_rect_filled()`.
    native_rendering bool
    // Pipeline referenced by `Context`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `draw_pixel()` and `draw_pixels()`.
    pipeline &PipelineContainer

    // an array representing all currently pressed keys
    pressed_keys [key_code_max]bool

    // true when the previous state of pressed_keys,
    pressed_keys_edge [key_code_max]bool
    // Red color channel of `Context`. Defaults to `unsafe { nil }`. Used by `draw_pixel()` and `draw_pixels()`.
    r &render.Context

    // will get set to 2.0 for retina, will remain 1.0 for normal
    scale f32
    // Scroll x of `Context`. Returned by `gg.new_context()`.
    scroll_x int
    // Scroll y of `Context`. Returned by `gg.new_context()`.
    scroll_y int

    //
    // starts right after new_context, and can be controlled/stopped/restarted in whatever way the user wants.
    timer time.StopWatch

    // do not redraw everything 60 times/second, but only when the user requests
    ui_mode bool

    // measures how much time has passed since the start of the frame.
    update_timer time.StopWatch
    // User data of `Context`. Used by `run()`.
    user_data voidptr
    // Horizontal extent of `Context`. Used by `begin()`.
    width int
    // Window of `Context`. Used by `run()`.
    window sapp.Desc
  }

  // DrawImageConfig struct defines the various options
  // that can be used to draw an image onto the screen
  pub struct DrawImageConfig {
  pub:
    // Color applied when rendering of `DrawImageConfig`. Defaults to `white`. Used by `draw_image_with_config()`.
    color Color
    // Set effect when constructing `DrawImageConfig`. Defaults to `.alpha`. Used by `draw_image_with_config()`.
    effect ImageEffect

    // set to true, if you need to flip the image horizontally (around a vertical axis), <- will become ->
    flip_x bool

    // set to true, if you need to flip the image vertically (around a horizontal axiz), -\/- will become -/\-
    flip_y bool
    // Set img when constructing `DrawImageConfig`. Defaults to `unsafe { nil }`. Used by `draw_image_with_config()`.
    img &Image
    // Set img ID when constructing `DrawImageConfig`. Used by `draw_image_with_config()`.
    img_id int

    // defines the size and position on image when rendering to the screen
    img_rect Rect

    // defines the size and position of part of the image to use when rendering
    part_rect Rect

    // the amount to rotate the image in degrees, counterclockwise. Use a negative value, to rotate it clockwise.
    rotation f32
    // Depth coordinate of `DrawImageConfig`. Used by `draw_image_with_config()`.
    z f32
  }
  // Options for draw pixel in `gg`. Pass to `gg.Context.draw_pixel()` and `gg.Context.draw_pixels()`.
  pub struct DrawPixelConfig {
  pub:

    // Defaults to `1.0` when omitted from the `DrawPixelConfig` initializer.
    size f32
  }
  // Options for draw rect in `gg`. Pass to `gg.Context.draw_rect()`.
  pub struct DrawRectParams {
  pub:
    // Color applied when rendering of `DrawRectParams`. Defaults to `black`. Used by `draw_rect()`.
    color Color
    // Set h when constructing `DrawRectParams`. Example initializer: `h: 200`. Used by `draw_rect()`.
    h f32
    // Whether `DrawRectParams` is rounded. Used by `draw_rect()`.
    is_rounded bool
    // Distance from the center to the perimeter of `DrawRectParams`. Used by `draw_rect()`.
    radius f32
    // Set style when constructing `DrawRectParams`. Defaults to `.fill`. Used by `draw_rect()`.
    style PaintStyle
    // Set w when constructing `DrawRectParams`. Example initializer: `w: 1`. Used by `draw_rect()`.
    w f32
    // Horizontal coordinate of `DrawRectParams`. Example initializer: `x: 47`. Used by `draw_rect()`.
    x f32
    // Vertical coordinate of `DrawRectParams`. Example initializer: `y: 50`. Used by `draw_rect()`.
    y f32
  }
  // Options for draw text in `gg`. Pass to `gg.Context.draw_text2()`.
  pub struct DrawTextParams {
  pub:
    // Set align when constructing `DrawTextParams`. Defaults to `.left`. Used by `draw_text2()`.
    align HorizontalAlign
    // Controls bold for `DrawTextParams`. Used by `draw_text2()`.
    bold bool
    // Color applied when rendering of `DrawTextParams`. Defaults to `black`. Used by `draw_text2()`.
    color Color
    // Set family when constructing `DrawTextParams`. Used by `draw_text2()`.
    family string
    // Controls italic for `DrawTextParams`. Used by `draw_text2()`.
    italic bool
    // Set maximum width when constructing `DrawTextParams`. Used by `draw_text2()`.
    max_width int
    // Controls mono for `DrawTextParams`. Used by `draw_text2()`.
    mono bool

    // Defaults to `16` when omitted from the `DrawTextParams` initializer.
    size int
    // Set text when constructing `DrawTextParams`. Used by `draw_text2()`.
    text string
    // Set vertical align when constructing `DrawTextParams`. Defaults to `.top`. Used by `draw_text2()`.
    vertical_align VerticalAlign
    // Horizontal coordinate of `DrawTextParams`. Used by `draw_text2()`.
    x int
    // Vertical coordinate of `DrawTextParams`. Used by `draw_text2()`.
    y int
  }
  // Options for end in `gg`. Pass to `gg.Context.end()`.
  pub struct EndOptions {
  pub:
    // Set how when constructing `EndOptions`. Pass to `gg.Context.end()`.
    how EndEnum
  }
  // Represents event in `gg`. Inspect `char_code`, `frame_count` and `framebuffer_height` on an instance.
  pub struct Event {
  pub:
    // Char code of `Event`.
    char_code u32
    // Frame count of `Event`.
    frame_count u64
    // Framebuffer height of `Event`. Example initializer: `framebuffer_height: 720`.
    framebuffer_height int
    // Framebuffer width of `Event`. Example initializer: `framebuffer_width: 1280`.
    framebuffer_width int
    // Key code of `Event`. Example initializer: `key_code: .escape`.
    key_code KeyCode
    // Flag indicating key repeat for `Event`. Example initializer: `key_repeat: true`.
    key_repeat bool
    // Modifiers of `Event`.
    modifiers u32
    // Mouse button of `Event`. Example initializer: `mouse_button: .middle`.
    mouse_button MouseButton
    // Mouse dx of `Event`.
    mouse_dx f32
    // Mouse dy of `Event`. Example initializer: `mouse_dy: 3.5`.
    mouse_dy f32
    // Mouse x of `Event`. Example initializer: `mouse_x: 10`.
    mouse_x f32
    // Mouse y of `Event`. Example initializer: `mouse_y: 20`.
    mouse_y f32
    // Number of touches tracked by `Event`. Example initializer: `num_touches: 2`.
    num_touches int
    // Scroll x of `Event`.
    scroll_x f32
    // Scroll y of `Event`. Example initializer: `scroll_y: 2.5`.
    scroll_y f32
    // Touches of `Event`.
    touches [8]TouchPoint
    // Typ of `Event`. Example initializer: `typ: .mouse_scroll`.
    typ sapp.EventType
    // Window height of `Event`. Example initializer: `window_height: 360`.
    window_height int
    // Logical window width recorded with this event. Use the framebuffer dimensions for pixel-based rendering.
    window_width int
  }
  // Options for fps in `gg`. Inspect `background_color`, `height` and `show` on an instance.
  pub struct FPSConfig {
  pub:
    // Set background color when constructing `FPSConfig`.
    background_color Color

    // minimum height
    height int

    // do not show by default, use `-d show_fps` or set it manually in your app to override with: `app.gg.fps.show = true`
    show bool
    // Set text config when constructing `FPSConfig`.
    text_config TextCfg

    // minimum width
    width int

    // horizontal position on screen
    x int

    // vertical position on screen
    y int
  }
  // Represents ft in `gg`. Available operations include `flush`.
  pub struct FT {
  pub:
    // Fons referenced by `FT`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `flush()`.
    fons &fontstash.Context
    // Font bold of `FT`.
    font_bold int
    // Font italic of `FT`.
    font_italic int
    // Font mono of `FT`.
    font_mono int
    // Font normal of `FT`.
    font_normal int
    // Fonts map of `FT`. Look up individual entries by key or iterate over key-value pairs.
    fonts_map map[string]int
    // Rt referenced by `FT`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `flush()`.
    rt &FonsRenderTarget

    // Defaults to `1.0` when omitted from the `FT` initializer.
    scale f32
  }

  // Image holds the fields and data needed to
  // represent a bitmap/pixel based image in memory.
  pub struct Image {
  pub:
    // Data of `Image`. Used by `darwin_draw_image()` and `init_sokol_image()`.
    data voidptr
    // Ext of `Image`. Pass to `gg.Context.cache_image()` and `gg.Context.draw_9slice()`.
    ext string
    // Vertical extent of `Image`. Used by `draw_9slice()` and `init_sokol_image()`.
    height int
    // Identifier used to distinguish this `Image` from other entries. Example initializer: `id: 900`.
    id int
    // Nr channels of `Image`. Used by `init_sokol_image()` and `update_pixel_data()`.
    nr_channels int
    // Nr mipmaps of `Image`. Used by `init_sokol_image()`.
    nr_mipmaps int
    // Flag indicating ok for `Image`. Example initializer: `ok: true`. Used by `init_sokol_image()`.
    ok bool
    // Path of `Image`. Used by `init_sokol_image()`.
    path string
    // Simg of `Image`. Used by `draw_9slice()` and `init_sokol_image()`.
    simg gfx.Image
    // Flag indicating simg ok for `Image`. Used by `draw_9slice()` and `init_sokol_image()`.
    simg_ok bool
    // Ssmp of `Image`. Used by `draw_9slice()` and `init_sokol_image()`.
    ssmp gfx.Sampler
    // Texture filter of `Image`. Defaults to `.linear`. Used by `init_sokol_image()`.
    texture_filter TextureFilter
    // Horizontal extent of `Image`. Used by `draw_9slice()` and `init_sokol_image()`.
    width int
  }
  // Options for image in `gg`. Pass to `gg.Context.create_image()` and `gg.Context.create_image_from_byte_array()`.
  pub struct ImageConfig {
  pub:

    // a value below 1 means as many as possible
    max_mipmaps int
    // Set texture filter when constructing `ImageConfig`. Used by `create_image()` and `create_image_from_memory()`.
    texture_filter ?TextureFilter
  }

  // NativeWindowLease is an opaque, callback-bounded native-service seam.
  pub struct NativeWindowLease {
  }
  // Options for pen in `gg`. Pass to `gg.Context.draw_line_with_config()`.
  pub struct PenConfig {
  pub:
    // Color applied when rendering of `PenConfig`. Used by `draw_line_with_config()`.
    color Color
    // Set line type when constructing `PenConfig`. Defaults to `.solid`. Used by `draw_line_with_config()`.
    line_type PenLineType

    // Defaults to `1` when omitted from the `PenConfig` initializer.
    thickness f32
  }
  // Represents pipeline container in `gg`. Inspect `add`, `alpha` and `font` on an instance.
  pub struct PipelineContainer {
  pub:
    // Add of `PipelineContainer`.
    add render.Pipeline
    // Alpha component controlling transparency of `PipelineContainer`.
    alpha render.Pipeline

    // font draws the text atlas: the same alpha blend as `alpha`, but with the
    // font shader that reads the r8 atlas's red channel as coverage.
    font render.Pipeline
    // Multiply of `PipelineContainer`.
    multiply render.Pipeline
    // Screen of `PipelineContainer`.
    screen render.Pipeline
  }

  // PortalParentLeaseId identifies a portal parent export until release or
  // window/app teardown invalidates it.
  pub struct PortalParentLeaseId {
  }

  // PortalParentRequestId identifies one accepted native-parent request.
  pub struct PortalParentRequestId {
  }

  // PortalParentResult is the terminal result matched to PortalParentRequestId.
  // A ready event already queued before teardown can carry a stale lease.
  pub struct PortalParentResult {
  pub:
    // Failure information returned for this `PortalParentResult` operation. Check it before relying on the associated data. Example initializer: `error: event.portal_parent.error`.
    error string
    // Identifier used to distinguish this `PortalParentResult` from other entries. PortalParentResult is the terminal result matched to PortalParentRequestId. A ready event already queued before teardown can carry a stale lease.
    id PortalParentRequestId
    // Identifier of `PortalParentResult`. Example initializer: `identifier: event.portal_parent.identifier`.
    identifier string
    // Lease of `PortalParentResult`. PortalParentResult is the terminal result matched to PortalParentRequestId. A ready event already queued before teardown can carry a stale lease.
    lease PortalParentLeaseId
    // Status of `PortalParentResult`. PortalParentResult is the terminal result matched to PortalParentRequestId. A ready event already queued before teardown can carry a stale lease.
    status WindowServiceStatus
    // Window of `PortalParentResult`. PortalParentResult is the terminal result matched to PortalParentRequestId. A ready event already queued before teardown can carry a stale lease.
    window WindowId
  }

  // Rect represents a rectangular shape in `gg`.
  pub struct Rect {
  pub:
    // Vertical extent of `Rect`. Pass to `gg.Context.draw_image_part()`.
    height f32
    // Horizontal extent of `Rect`. Pass to `gg.Context.draw_image_part()`.
    width f32
    // Horizontal coordinate of `Rect`. Pass to `gg.Context.draw_image_part()`.
    x f32
    // Vertical coordinate of `Rect`. Pass to `gg.Context.draw_image_part()`.
    y f32
  }

  // RunConfig configures the gg.App loop. event_fn, input_fn, window_service_fn,
  // and readback_fn receive the four canonical queue families in global order.
  // An error from any of those callbacks reinserts the current event and untouched
  // suffix in the same order, so all four handlers must be idempotent.
  // Use event_fn without frame_fn for lifecycle-only loops without a renderer.
  pub struct RunConfig {
  pub:
    // Set app resource cleanup function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    app_resource_cleanup_fn AppResourceCleanupFn
    // Set app resource frame function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    app_resource_frame_fn AppResourceFrameFn
    // Set app resource init function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    app_resource_init_fn AppResourceInitFn
    // Set event function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    event_fn AppEventFn
    // Set frame function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    frame_fn AppFrameFn
    // Set input function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    input_fn AppInputFn

    // Defaults to `64` when omitted from the `RunConfig` initializer.
    max_pending_jobs int
    // Set readback function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    readback_fn WindowReadbackFn
    // Set window service function when constructing `RunConfig`. Defaults to `unsafe { nil }`.
    window_service_fn WindowServiceFn
  }
  // Represents ss recorder settings in `gg`. Inspect `screenshot_folder`, `screenshot_frames` and `screenshot_output` on an instance.
  pub struct SSRecorderSettings {
  pub:
    // Screenshot folder of `SSRecorderSettings`.
    screenshot_folder string
    // Screenshot frames of `SSRecorderSettings`. Iterate over `obj.screenshot_frames` or inspect `obj.screenshot_frames.len` before indexing.
    screenshot_frames []u64
    // Screenshot output of `SSRecorderSettings`. Defaults to `.file`.
    screenshot_output ScreenshotOutput
    // Screenshot prefix of `SSRecorderSettings`.
    screenshot_prefix string

    // Defaults to `-1` when omitted from the `SSRecorderSettings` initializer.
    stop_at_frame i64
  }
  // Represents size in `gg`. Returned by `gg.Context.window_size()` and `gg.WindowContext.framebuffer_size()`.
  pub struct Size {
  pub:
    // Vertical extent of `Size`. Returned by `gg.Context.window_size()` and `gg.WindowContext.framebuffer_size()`.
    height int
    // Horizontal extent of `Size`. Returned by `gg.Context.window_size()` and `gg.WindowContext.framebuffer_size()`.
    width int
  }
  // Options for streaming image in `gg`. Pass to `gg.Context.new_streaming_image()`.
  pub struct StreamingImageConfig {
  pub:
    // Set mag filter when constructing `StreamingImageConfig`. Defaults to `.linear`. Used by `new_streaming_image()`.
    mag_filter gfx.Filter
    // Set minimum filter when constructing `StreamingImageConfig`. Defaults to `.linear`. Used by `new_streaming_image()`.
    min_filter gfx.Filter

    // Defaults to `1` when omitted from the `StreamingImageConfig` initializer.
    num_mipmaps int

    // Defaults to `1` when omitted from the `StreamingImageConfig` initializer.
    num_slices int
    // Set pixel format when constructing `StreamingImageConfig`. Defaults to `.rgba8`. Used by `new_streaming_image()`.
    pixel_format gfx.PixelFormat
    // Set wrap u when constructing `StreamingImageConfig`. Defaults to `.clamp_to_edge`. Used by `new_streaming_image()`.
    wrap_u gfx.Wrap
    // Set wrap v when constructing `StreamingImageConfig`. Defaults to `.clamp_to_edge`. Used by `new_streaming_image()`.
    wrap_v gfx.Wrap
  }
  // Represents text configuration in `gg`. Pass to `gg.Context.draw_text()` and `gg.Context.set_text_cfg()`.
  pub struct TextCfg {
  pub:
    // Align of `TextCfg`. Defaults to `.left`. Used by `set_text_cfg()` and `draw_text()`.
    align HorizontalAlign
    // Flag indicating bold for `TextCfg`. Used by `set_text_cfg()` and `to_css_string()`.
    bold bool
    // Color applied when rendering of `TextCfg`. Defaults to `black`. Used by `set_text_cfg()` and `draw_text()`.
    color Color
    // Family of `TextCfg`. Used by `set_text_cfg()` and `to_css_string()`.
    family string
    // Flag indicating italic for `TextCfg`. Used by `set_text_cfg()` and `to_css_string()`.
    italic bool
    // Maximum width tracked by `TextCfg`. Pass to `gg.Context.draw_text()` and `gg.Context.set_text_cfg()`.
    max_width int
    // Flag indicating mono for `TextCfg`. Used by `set_text_cfg()` and `to_css_string()`.
    mono bool

    // Defaults to `16` when omitted from the `TextCfg` initializer.
    size int
    // Vertical align of `TextCfg`. Defaults to `.top`. Used by `set_text_cfg()`.
    vertical_align VerticalAlign
  }

  // WindowAttachmentsConfig names managed image ids used by an offscreen pass.
  pub struct WindowAttachmentsConfig {
  pub:
    // Set colors when constructing `WindowAttachmentsConfig`. Iterate over `obj.colors` or inspect `obj.colors.len` before indexing.
    colors []WindowImageId
    // Set depth stencil when constructing `WindowAttachmentsConfig`. Match the option or use `or { ... }` when the field is absent.
    depth_stencil ?WindowImageId
    // Set resolves when constructing `WindowAttachmentsConfig`. Iterate over `obj.resolves` or inspect `obj.resolves.len` before indexing.
    resolves []WindowImageId
  }

  // WindowAttachmentsId is a generation-checked managed attachments identity.
  pub struct WindowAttachmentsId {
  }

  // WindowBindings is the managed binding set accepted by WindowPassContext.
  pub struct WindowBindings {
  pub:
    // Fs of `WindowBindings`. Pass to `gg.WindowPassContext.apply_bindings()`.
    fs WindowStageBindings
    // Index buffer of `WindowBindings`. Match the option or use `or { ... }` when the field is absent.
    index_buffer ?WindowBufferBinding
    // Vertex buffers of `WindowBindings`. Iterate over `obj.vertex_buffers` or inspect `obj.vertex_buffers.len` before indexing.
    vertex_buffers []WindowBufferBinding
    // Vs of `WindowBindings`. Pass to `gg.WindowPassContext.apply_bindings()`.
    vs WindowStageBindings
  }

  // WindowBufferBinding binds a managed buffer at one graphics slot.
  pub struct WindowBufferBinding {
  pub:
    // Buffer of `WindowBufferBinding`. WindowBufferBinding binds a managed buffer at one graphics slot.
    buffer WindowBufferId
    // Starting offset within the data described by `WindowBufferBinding`. WindowBufferBinding binds a managed buffer at one graphics slot.
    offset int
    // Slot of `WindowBufferBinding`. WindowBufferBinding binds a managed buffer at one graphics slot.
    slot int
  }

  // WindowBufferId is a generation-checked managed buffer identity.
  pub struct WindowBufferId {
  }

  // WindowCleanupContext is a callback-bounded window cleanup lease.
  pub struct WindowCleanupContext {
  }

  // WindowConfig describes one window at creation time. A modal window must name
  // a live same-app owner; ownerless modal configurations are rejected pre-allocation.
  pub struct WindowConfig {
  pub:
    // Controls borderless for `WindowConfig`. Pass to `gg.App.create_window()`.
    borderless bool
    // Set cleanup function when constructing `WindowConfig`. Defaults to `unsafe { nil }`.
    cleanup_fn WindowCleanupFn
    // Set clear color when constructing `WindowConfig`. Pass to `gg.App.create_window()`.
    clear_color Color
    // Set frame function when constructing `WindowConfig`. Defaults to `unsafe { nil }`. Used by `create_window()`.
    frame_fn WindowFrameFn
    // Controls fullscreen for `WindowConfig`. Pass to `gg.App.create_window()`.
    fullscreen bool

    // Defaults to `600` when omitted from the `WindowConfig` initializer.
    height int

    // Defaults to `true` when omitted from the `WindowConfig` initializer.
    high_dpi bool
    // Set init function when constructing `WindowConfig`. Defaults to `unsafe { nil }`. Used by `create_window()`.
    init_fn WindowInitFn
    // Set minimum height when constructing `WindowConfig`. Pass to `gg.App.create_window()`.
    min_height int
    // Set minimum width when constructing `WindowConfig`. Pass to `gg.App.create_window()`.
    min_width int
    // Controls modal for `WindowConfig`. Example initializer: `modal: true`.
    modal bool
    // Set owner when constructing `WindowConfig`. Match the option or use `or { ... }` when the field is absent.
    owner ?WindowId
    // Set redraw mode when constructing `WindowConfig`. Defaults to `.on_demand`.
    redraw_mode WindowRedrawMode

    // Defaults to `true` when omitted from the `WindowConfig` initializer.
    resizable bool

    // Defaults to `1` when omitted from the `WindowConfig` initializer.
    sample_count int
    // Set title when constructing `WindowConfig`. Defaults to `'A GG Window'`.
    title string

    // Defaults to `true` when omitted from the `WindowConfig` initializer.
    visible bool

    // Defaults to `800` when omitted from the `WindowConfig` initializer.
    width int
  }

  // WindowContext is a callback-bounded window frame lease.
  pub struct WindowContext {
  }

  // WindowEvent is the multi-window event wrapper. The existing gg.Event remains
  // the legacy single-window gg.Context event type.
  pub struct WindowEvent {
  pub:
    // Vertical extent of `WindowEvent`. Returned by `gg.App.drain_events()`.
    height int
    // Kind of `WindowEvent`. Returned by `gg.App.drain_events()`.
    kind WindowEventKind

    // width and height are meaningful for .window_created and .window_resized events.
    width int
    // Window of `WindowEvent`. Returned by `gg.App.drain_events()`.
    window WindowId
  }

  // WindowFrameInfo binds one callback to a window, frame, metrics, and target snapshot.
  pub struct WindowFrameInfo {
  pub:
    // Frame serial of `WindowFrameInfo`. Returned by `gg.WindowContext.frame_info()`.
    frame_serial u64
    // Metrics of `WindowFrameInfo`. Returned by `gg.WindowContext.frame_info()`.
    metrics WindowMetrics
    // Submitted frame of `WindowFrameInfo`. Returned by `gg.WindowContext.frame_info()`.
    submitted_frame u64
    // Target of `WindowFrameInfo`. Returned by `gg.WindowContext.frame_info()`.
    target WindowRenderTargetInfo
    // Window of `WindowFrameInfo`. Returned by `gg.WindowContext.frame_info()`.
    window WindowId
  }

  // WindowId identifies a window managed by gg.App.
  pub struct WindowId {
  }

  // WindowImageBinding binds a managed image at one graphics slot.
  pub struct WindowImageBinding {
  pub:
    // Image of `WindowImageBinding`. WindowImageBinding binds a managed image at one graphics slot.
    image WindowImageId
    // Slot of `WindowImageBinding`. WindowImageBinding binds a managed image at one graphics slot.
    slot int
  }

  // WindowImageId is a generation-checked managed image identity.
  pub struct WindowImageId {
  }

  // WindowInfo is a snapshot of a live gg.App window.
  pub struct WindowInfo {
  pub:
    // Flag indicating borderless for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    borderless bool
    // Flag indicating fullscreen for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    fullscreen bool
    // Vertical extent of `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    height int
    // Flag indicating high dpi for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    high_dpi bool
    // Identifier used to distinguish this `WindowInfo` from other entries. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    id WindowId
    // Minimum height tracked by `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    min_height int
    // Minimum width tracked by `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    min_width int
    // Flag indicating native decorations for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    native_decorations bool
    // Flag indicating resizable for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    resizable bool
    // Title of `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    title string
    // Flag indicating visible for `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    visible bool
    // Horizontal extent of `WindowInfo`. Returned by `gg.App.window_info()` and `gg.App.window_infos()`.
    width int
  }

  // WindowInitContext is a callback-bounded window initialization lease.
  pub struct WindowInitContext {
  }

  // WindowInputEvent routes a normal gg.Event to a specific gg.App window.
  pub struct WindowInputEvent {
  pub:
    // Dropped files of `WindowInputEvent`. Iterate over `obj.dropped_files` or inspect `obj.dropped_files.len` before indexing.
    dropped_files []string
    // Event of `WindowInputEvent`. Returned by `gg.App.drain_input_events()`.
    event Event
    // Window of `WindowInputEvent`. Returned by `gg.App.drain_input_events()`.
    window WindowId
  }

  // WindowKnownRect distinguishes an unavailable monitor rectangle from zeroes.
  pub struct WindowKnownRect {
  pub:
    // Flag indicating known for `WindowKnownRect`.
    known bool
    // Value stored in this `WindowKnownRect` entry, represented by `WindowRect`. WindowKnownRect distinguishes an unavailable monitor rectangle from zeroes.
    value WindowRect
  }

  // WindowKnownScale distinguishes an unavailable scale from zero.
  pub struct WindowKnownScale {
  pub:
    // Flag indicating known for `WindowKnownScale`. Example initializer: `known: info.scale.known`.
    known bool
    // Value stored in this `WindowKnownScale` entry, represented by `f32`. Example initializer: `value: info.scale.value`.
    value f32
  }

  // WindowLogicalRect is a region in logical coordinates.
  pub struct WindowLogicalRect {
  pub:
    // Vertical extent of `WindowLogicalRect`. Pass to `gg.WindowContext.logical_to_pixel_rect()`.
    height f32
    // Horizontal extent of `WindowLogicalRect`. Pass to `gg.WindowContext.logical_to_pixel_rect()`.
    width f32
    // Horizontal coordinate of `WindowLogicalRect`. Pass to `gg.WindowContext.logical_to_pixel_rect()`.
    x f32
    // Vertical coordinate of `WindowLogicalRect`. Pass to `gg.WindowContext.logical_to_pixel_rect()`.
    y f32
  }

  // WindowLogicalSize is a drawable size in logical coordinates.
  pub struct WindowLogicalSize {
  pub:
    // Vertical extent of `WindowLogicalSize`. Example initializer: `height: snapshot.metrics.logical_height`.
    height f32
    // Horizontal extent of `WindowLogicalSize`. Example initializer: `width: snapshot.metrics.logical_width`.
    width f32
  }

  // WindowMetrics is an immutable accepted logical/framebuffer metrics snapshot.
  pub struct WindowMetrics {
  pub:
    // Dpi scale of `WindowMetrics`. Returned by `gg.App.window_metrics()` and `gg.WindowCleanupContext.metrics()`.
    dpi_scale f32
    // Framebuffer size of `WindowMetrics`. Returned by `gg.App.window_metrics()` and `gg.WindowCleanupContext.metrics()`.
    framebuffer_size WindowPixelSize
    // Logical size of `WindowMetrics`. Returned by `gg.App.window_metrics()` and `gg.WindowCleanupContext.metrics()`.
    logical_size WindowLogicalSize
    // Metrics sequence of `WindowMetrics`. Returned by `gg.App.window_metrics()` and `gg.WindowCleanupContext.metrics()`.
    metrics_sequence u64
    // Submitted frame of `WindowMetrics`. Returned by `gg.App.window_metrics()` and `gg.WindowCleanupContext.metrics()`.
    submitted_frame u64
  }

  // WindowMonitorId is an opaque generation-checked monitor identity.
  pub struct WindowMonitorId {
  }

  // WindowMonitorInfo is an immutable observation for one monitor generation.
  // Names are descriptive; WindowMonitorId is the identity.
  pub struct WindowMonitorInfo {
  pub:
    // Flag indicating available for `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    available bool
    // Geometry of `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    geometry WindowKnownRect
    // Identifier used to distinguish this `WindowMonitorInfo` from other entries. Returned by `gg.App.monitor_info()`.
    id WindowMonitorId
    // Name identifying the `WindowMonitorInfo` entry in `gg`. Returned by `gg.App.monitor_info()`.
    name string
    // Primary of `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    primary WindowObservedBool
    // Scale of `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    scale WindowKnownScale
    // Sequence of `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    sequence u64
    // Work area of `WindowMonitorInfo`. Returned by `gg.App.monitor_info()`.
    work_area WindowKnownRect
  }

  // WindowOffscreenPassConfig selects managed attachments and the action used to begin an offscreen pass.
  pub struct WindowOffscreenPassConfig {
  pub:
    // Set action when constructing `WindowOffscreenPassConfig`. Pass to `gg.WindowContext.with_offscreen()` and `gg.WindowContext.with_offscreen_sgl()`.
    action gfx.PassAction
    // Set attachments when constructing `WindowOffscreenPassConfig`. Pass to `gg.WindowContext.with_offscreen()` and `gg.WindowContext.with_offscreen_sgl()`.
    attachments WindowAttachmentsId
  }

  // WindowOperationCapability is the authoritative per-window runtime answer for
  // one optional operation. asynchronous does not promise a later queued result;
  // state_observable says whether callers can rely on a resulting state
  // observation. Conditional operations can still require user action.
  pub struct WindowOperationCapability {
  pub:
    // Flag indicating asynchronous for `WindowOperationCapability`. Returned by `gg.App.window_operation_capability()`.
    asynchronous bool
    // Flag indicating requires user action for `WindowOperationCapability`. Returned by `gg.App.window_operation_capability()`.
    requires_user_action bool
    // Flag indicating state observable for `WindowOperationCapability`. Returned by `gg.App.window_operation_capability()`.
    state_observable bool
    // Support of `WindowOperationCapability`. Returned by `gg.App.window_operation_capability()`.
    support WindowSupportLevel
  }

  // WindowPassContext bounds draw recording to one managed pass.
  pub struct WindowPassContext {
  }

  // WindowPipelineId is a generation-checked managed pipeline identity.
  pub struct WindowPipelineId {
  }

  // WindowPixelRect is a region in framebuffer coordinates.
  pub struct WindowPixelRect {
  pub:
    // Vertical extent of `WindowPixelRect`. Example initializer: `height: 2`.
    height int
    // Horizontal extent of `WindowPixelRect`. Example initializer: `width: 2`.
    width int
    // Horizontal coordinate of `WindowPixelRect`. Example initializer: `x: 2`.
    x int
    // Vertical coordinate of `WindowPixelRect`. Example initializer: `y: 0`.
    y int
  }

  // WindowPixelSize is a drawable size in framebuffer pixels.
  pub struct WindowPixelSize {
  pub:
    // Vertical extent of `WindowPixelSize`. Example initializer: `height: snapshot.metrics.framebuffer_height`.
    height int
    // Horizontal extent of `WindowPixelSize`. Example initializer: `width: snapshot.metrics.framebuffer_width`.
    width int
  }

  // WindowPosition carries a native position only when known is true.
  pub struct WindowPosition {
  pub:
    // Flag indicating known for `WindowPosition`. Example initializer: `known: state.position.known`.
    known bool
    // Horizontal coordinate of `WindowPosition`. Example initializer: `x: state.position.x`.
    x int
    // Vertical coordinate of `WindowPosition`. Example initializer: `y: state.position.y`.
    y int
  }

  // WindowQueuedEvent is the canonical ordered delivery envelope for lifecycle,
  // input, service, and readback events. sequence preserves global admission order.
  pub struct WindowQueuedEvent {
  pub:
    // Input of `WindowQueuedEvent`. Returned by `gg.App.drain_window_queued_events()`.
    input WindowInputEvent
    // Kind of `WindowQueuedEvent`. Example initializer: `kind: .lifecycle`.
    kind WindowQueuedEventKind
    // Lifecycle of `WindowQueuedEvent`. Returned by `gg.App.drain_window_queued_events()`.
    lifecycle WindowEvent
    // Readback of `WindowQueuedEvent`. Returned by `gg.App.drain_window_queued_events()`.
    readback WindowReadbackResult
    // Sequence of `WindowQueuedEvent`. Returned by `gg.App.drain_window_queued_events()`.
    sequence u64
    // Service of `WindowQueuedEvent`. Returned by `gg.App.drain_window_queued_events()`.
    service WindowServiceEvent
  }

  // WindowReadbackCapabilities reports current per-window path availability.
  // Each request revalidates app ownership, same-window image scope,
  // render-target/sample eligibility, and rectangle bounds.
  pub struct WindowReadbackCapabilities {
  pub:
    // Flag indicating offscreen image for `WindowReadbackCapabilities`. Returned by `gg.App.window_readback_capabilities()`.
    offscreen_image bool
    // Flag indicating window capture for `WindowReadbackCapabilities`. Returned by `gg.App.window_readback_capabilities()`.
    window_capture bool
  }

  // WindowReadbackConfig selects a framebuffer-pixel region. A missing rect
  // requests the full target; a present rect must be positive and fully contained.
  pub struct WindowReadbackConfig {
  pub:
    // Set rect when constructing `WindowReadbackConfig`. Match the option or use `or { ... }` when the field is absent.
    rect ?WindowPixelRect
  }

  // WindowReadbackId identifies one asynchronous terminal readback request.
  pub struct WindowReadbackId {
  }

  // WindowReadbackResult is admitted and enqueued once with a terminal status.
  // Dispatch can replay it until callback acknowledgment, so handlers must be
  // idempotent. Ready results own top-left RGBA8 bytes and an explicit stride.
  pub struct WindowReadbackResult {
  pub:
    // Failure information returned for this `WindowReadbackResult` operation. Check it before relying on the associated data. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    error string
    // Vertical extent of `WindowReadbackResult`.
    height int
    // Identifier used to distinguish this `WindowReadbackResult` from other entries. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    id WindowReadbackId
    // Pixels rgba8 of `WindowReadbackResult`. Iterate over `obj.pixels_rgba8` or inspect `obj.pixels_rgba8.len` before indexing.
    pixels_rgba8 []u8
    // Status of `WindowReadbackResult`. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    status WindowReadbackStatus
    // Stride of `WindowReadbackResult`. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    stride int
    // Submitted frame of `WindowReadbackResult`. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    submitted_frame u64
    // Horizontal extent of `WindowReadbackResult`.
    width int
    // Window of `WindowReadbackResult`. WindowReadbackResult is admitted and enqueued once with a terminal status. Dispatch can replay it until callback acknowledgment, so handlers must be idempotent.
    window WindowId
  }

  // WindowRect is an integer native monitor rectangle.
  pub struct WindowRect {
  pub:
    // Vertical extent of `WindowRect`.
    height int
    // Horizontal extent of `WindowRect`.
    width int
    // Horizontal coordinate of `WindowRect`.
    x int
    // Vertical coordinate of `WindowRect`.
    y int
  }

  // WindowRenderTargetInfo describes a managed window target without exposing it.
  pub struct WindowRenderTargetInfo {
  pub:
    // Color format of `WindowRenderTargetInfo`. Returned by `gg.App.window_render_target_info()` and `gg.WindowCleanupContext.render_target_info()`.
    color_format gfx.PixelFormat
    // Depth format of `WindowRenderTargetInfo`. Returned by `gg.App.window_render_target_info()` and `gg.WindowCleanupContext.render_target_info()`.
    depth_format gfx.PixelFormat
    // Sample count of `WindowRenderTargetInfo`. Returned by `gg.App.window_render_target_info()` and `gg.WindowCleanupContext.render_target_info()`.
    sample_count int
  }

  // WindowResourceContext bounds managed resource operations to a callback lease.
  pub struct WindowResourceContext {
  }

  // WindowSamplerBinding binds a managed sampler at one graphics slot.
  pub struct WindowSamplerBinding {
  pub:
    // Sampler of `WindowSamplerBinding`. WindowSamplerBinding binds a managed sampler at one graphics slot.
    sampler WindowSamplerId
    // Slot of `WindowSamplerBinding`. WindowSamplerBinding binds a managed sampler at one graphics slot.
    slot int
  }

  // WindowSamplerId is a generation-checked managed sampler identity.
  pub struct WindowSamplerId {
  }

  // WindowServiceEvent carries one native service observation or terminal result.
  // kind selects the meaningful payload field.
  pub struct WindowServiceEvent {
  pub:
    // Capability of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    capability WindowOperationCapability
    // Clipboard of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    clipboard ClipboardResult
    // Kind of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    kind WindowServiceEventKind
    // Metrics of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    metrics WindowMetrics
    // Monitor of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    monitor WindowMonitorInfo
    // Monitors of `WindowServiceEvent`. Iterate over `obj.monitors` or inspect `obj.monitors.len` before indexing.
    monitors []WindowMonitorInfo
    // Operation of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    operation WindowOperation
    // Portal parent of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    portal_parent PortalParentResult
    // Sequence of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    sequence u64
    // State of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    state WindowState
    // Window of `WindowServiceEvent`. Returned by `gg.App.drain_window_service_events()`.
    window WindowId
  }

  // WindowSglContext bounds immediate-mode recording to one managed pass.
  pub struct WindowSglContext {
  pub:
    // Red color channel of `WindowSglContext`. Defaults to `unsafe { nil }`. Used by `defaults()` and `viewport()`.
    r &render.Context
  }

  // WindowSglPipelineId is a generation-checked managed SGL pipeline identity.
  pub struct WindowSglPipelineId {
  }

  // WindowShaderId is a generation-checked managed shader identity.
  pub struct WindowShaderId {
  }

  // WindowStageBindings groups managed resource bindings for one shader stage.
  pub struct WindowStageBindings {
  pub:
    // Images of `WindowStageBindings`. Iterate over `obj.images` or inspect `obj.images.len` before indexing.
    images []WindowImageBinding
    // Samplers of `WindowStageBindings`. Iterate over `obj.samplers` or inspect `obj.samplers.len` before indexing.
    samplers []WindowSamplerBinding
    // Storage buffers of `WindowStageBindings`. Iterate over `obj.storage_buffers` or inspect `obj.storage_buffers.len` before indexing.
    storage_buffers []WindowBufferBinding
  }

  // WindowState is the latest native observation for one live window. Unknown
  // fields were not reported by the backend; sequence orders accepted updates.
  pub struct WindowState {
  pub:
    // Active of `WindowState`. Returned by `gg.App.window_state()`.
    active WindowObservedBool
    // Focused of `WindowState`. Returned by `gg.App.window_state()`.
    focused WindowObservedBool
    // Fullscreen of `WindowState`. Returned by `gg.App.window_state()`.
    fullscreen WindowObservedBool
    // Mapping of `WindowState`. Returned by `gg.App.window_state()`.
    mapping WindowMappingState
    // Maximized of `WindowState`. Returned by `gg.App.window_state()`.
    maximized WindowObservedBool
    // Minimized of `WindowState`. Returned by `gg.App.window_state()`.
    minimized WindowObservedBool
    // Monitor ids of `WindowState`. Iterate over `obj.monitor_ids` or inspect `obj.monitor_ids.len` before indexing.
    monitor_ids []WindowMonitorId

    // monitor_membership_observed distinguishes an observed empty membership
    // from a partial state observation which did not report monitors.
    monitor_membership_observed bool
    // Mouse locked of `WindowState`. Returned by `gg.App.window_state()`.
    mouse_locked WindowObservedBool
    // Position of `WindowState`. Returned by `gg.App.window_state()`.
    position WindowPosition
    // Sequence of `WindowState`. Returned by `gg.App.window_state()`.
    sequence u64
    // Visibility of `WindowState`. Returned by `gg.App.window_state()`.
    visibility WindowVisibilityState
  }

  // AppEventFn is called by App.run() for each drained multi-window event.
  pub type AppEventFn

  // AppFrameFn is a render-frame callback and requires a render-capable backend
  // with explicit swapchains.
  pub type AppFrameFn

  // AppInputFn is called by App.run() for each drained multi-window input event.
  pub type AppInputFn

  // AppJobFn is executed later by app.drain_pending() on the owner side.
  pub type AppJobFn

  // AppKitNativeWindowFn receives a borrowed NSWindow pointer valid only for the callback.
  pub type AppKitNativeWindowFn

  // AppResourceCleanupFn releases app-scoped managed resources.
  pub type AppResourceCleanupFn

  // AppResourceContext uses the same managed resource operations with app scope.
  pub type AppResourceContext

  // AppResourceFrameFn updates app-scoped managed resources during a batch.
  pub type AppResourceFrameFn

  // AppResourceInitFn initializes app-scoped managed resources.
  pub type AppResourceInitFn
  // Represents function cb in `gg`. Refer to the type as `FNCb` in declarations that use this module.
  pub type FNCb

  // FNChar defines the type of a function that will be called once per character
  pub type FNChar

  // FNClick defines the type of a function that will be called for every mouse click
  pub type FNClick

  // FNEvent defines the type of a function that will be called for every event
  pub type FNEvent

  // FNEvent2 same as FNEvent with inverted arguments TODO: deprecate this, in favor of event_fn
  pub type FNEvent2

  // FNFail defines the type of a function that will be called when there is a fail
  pub type FNFail

  // FNKeyDown defines the type of a function that will be called for every key pressed down
  pub type FNKeyDown

  // FNKeyUp defines the type of a function that will be called for every release of a pressed key
  pub type FNKeyUp

  // FNMove defines the type of a function that will be called for every mouse move on the screen
  pub type FNMove

  // FNUnClick defines the type of a function that will be called every time a mouse button is released
  pub type FNUnClick

  // FNUpdate defines the type of a function, that will be called at the start of each frame
  // with an argument `dt`, that has the passed time in seconds, since the previous update.
  pub type FNUpdate

  // NativeWindowBorrowFn receives a native lease that expires with the callback.
  pub type NativeWindowBorrowFn
  // Represents touch point in `gg`. Refer to the type as `TouchPoint` in declarations that use this module.
  pub type TouchPoint

  // WaylandNativeWindowFn receives borrowed wl_display and wl_surface pointers valid only for the callback.
  pub type WaylandNativeWindowFn

  // Win32NativeWindowFn receives a borrowed HWND valid only for the callback.
  pub type Win32NativeWindowFn

  // WindowCleanupFn releases window-scoped resources during terminal cleanup.
  pub type WindowCleanupFn

  // WindowDrawFn records drawing commands for one WindowContext.
  pub type WindowDrawFn

  // WindowFrameFn records one managed window frame.
  pub type WindowFrameFn

  // WindowInitFn initializes window-scoped managed resources.
  pub type WindowInitFn

  // WindowPassFn records commands in one callback-bounded managed pass.
  pub type WindowPassFn

  // WindowReadbackFn receives ordered terminal readback results from App.run.
  pub type WindowReadbackFn

  // WindowResourceFn receives callback-bounded managed resource authority.
  pub type WindowResourceFn

  // WindowServiceFn is called by App.run for ordered native service events.
  pub type WindowServiceFn

  // WindowSglFn records SGL commands in one callback-bounded managed pass.
  pub type WindowSglFn

  // X11NativeWindowFn receives borrowed Display and Window handles valid only for the callback.
  pub type X11NativeWindowFn
