## Base class for all windows, dialogs, and popups.
class Window extends Viewport:

  ## Virtual method to be implemented by the user. Overrides the value returned by `get_contents_minimum_size`.
  func _get_contents_minimum_size() -> Vector2: pass

  ## Creates a local override for a theme `Color` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_color_override`.
  func add_theme_color_override(name: StringName, color: Color) -> void: pass

  ## Creates a local override for a theme constant with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_constant_override`.
  func add_theme_constant_override(name: StringName, constant: int) -> void: pass

  ## Creates a local override for a theme `Font` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_font_override`.
  func add_theme_font_override(name: StringName, font: Font) -> void: pass

  ## Creates a local override for a theme font size with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_font_size_override`.
  func add_theme_font_size_override(name: StringName, font_size: int) -> void: pass

  ## Creates a local override for a theme icon with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_icon_override`.
  func add_theme_icon_override(name: StringName, texture: Texture2D) -> void: pass

  ## Creates a local override for a theme sound with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_sound_override`.
  func add_theme_sound_override(name: StringName, sound: AudioStream) -> void: pass

  ## Creates a local override for a theme `StyleBox` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_stylebox_override`.
  func add_theme_stylebox_override(name: StringName, stylebox: StyleBox) -> void: pass

  ## Prevents `*_theme_*_override` methods from emitting `NOTIFICATION_THEME_CHANGED` until `end_bulk_theme_override` is called.
  func begin_bulk_theme_override() -> void: pass

  ## Returns whether the window is being drawn to the screen.
  func can_draw() -> bool: pass

  ## Requests an update of the `Window` size to fit underlying `Control` nodes.
  func child_controls_changed() -> void: pass

  ## Ends a bulk theme override update. See `begin_bulk_theme_override`.
  func end_bulk_theme_override() -> void: pass

  ## Returns the combined minimum size from the child `Control` nodes of the window. Use `child_controls_changed` to update it when child nodes have changed.
  func get_contents_minimum_size() -> Vector2: pass

  ## Returns `true` if the `flag` is set.
  func get_flag(flag: int) -> bool: pass

  ## Returns the focused window.
  static func get_focused_window() -> Window: pass

  ## Returns layout direction and text writing direction.
  func get_layout_direction() -> int: pass

  ## Returns the maximum value for linear color components that can be displayed in this window, regardless of SDR or HDR output. Returns `1.0` if HDR is not enabled or not supported. The `output_max_linear_value_changed` signal will be emitted whenever this value changes.
  func get_output_max_linear_value() -> float: pass

  ## Returns the window's position including its border.
  func get_position_with_decorations() -> Vector2i: pass

  ## Returns the window's size including its border.
  func get_size_with_decorations() -> Vector2i: pass

  ## Returns a `Color` from the first matching `Theme` in the tree if that `Theme` has a color item with the specified `name` and `theme_type`.
  func get_theme_color(name: StringName, theme_type: StringName = &"") -> Color: pass

  ## Returns a constant from the first matching `Theme` in the tree if that `Theme` has a constant item with the specified `name` and `theme_type`.
  func get_theme_constant(name: StringName, theme_type: StringName = &"") -> int: pass

  ## Returns the default base scale value from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_base_scale` value.
  func get_theme_default_base_scale() -> float: pass

  ## Returns the default font from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_font` value.
  func get_theme_default_font() -> Font: pass

  ## Returns the default font size value from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_font_size` value.
  func get_theme_default_font_size() -> int: pass

  ## Returns a `Font` from the first matching `Theme` in the tree if that `Theme` has a font item with the specified `name` and `theme_type`.
  func get_theme_font(name: StringName, theme_type: StringName = &"") -> Font: pass

  ## Returns a font size from the first matching `Theme` in the tree if that `Theme` has a font size item with the specified `name` and `theme_type`.
  func get_theme_font_size(name: StringName, theme_type: StringName = &"") -> int: pass

  ## Returns an icon from the first matching `Theme` in the tree if that `Theme` has an icon item with the specified `name` and `theme_type`.
  func get_theme_icon(name: StringName, theme_type: StringName = &"") -> Texture2D: pass

  ## Returns a sound from the first matching `Theme` in the tree if that `Theme` has a sound item with the specified `name` and `theme_type`.
  func get_theme_sound(name: StringName, theme_type: StringName = &"") -> AudioStream: pass

  ## Returns a `StyleBox` from the first matching `Theme` in the tree if that `Theme` has a stylebox item with the specified `name` and `theme_type`.
  func get_theme_stylebox(name: StringName, theme_type: StringName = &"") -> StyleBox: pass

  ## Returns the ID of the window.
  func get_window_id() -> int: pass

  ## Causes the window to grab focus, allowing it to receive user input.
  func grab_focus() -> void: pass

  ## Returns `true` if the window is focused.
  func has_focus() -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a color item with the specified `name` and `theme_type`.
  func has_theme_color(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `Color` with the specified `name` in this `Control` node.
  func has_theme_color_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a constant item with the specified `name` and `theme_type`.
  func has_theme_constant(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme constant with the specified `name` in this `Control` node.
  func has_theme_constant_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a font item with the specified `name` and `theme_type`.
  func has_theme_font(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `Font` with the specified `name` in this `Control` node.
  func has_theme_font_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a font size item with the specified `name` and `theme_type`.
  func has_theme_font_size(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme font size with the specified `name` in this `Control` node.
  func has_theme_font_size_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has an icon item with the specified `name` and `theme_type`.
  func has_theme_icon(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme icon with the specified `name` in this `Control` node.
  func has_theme_icon_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a sound item with the specified `name` and `theme_type`.
  func has_theme_sound(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme sound with the specified `name` in this `Control` node.
  func has_theme_sound_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a stylebox item with the specified `name` and `theme_type`.
  func has_theme_stylebox(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `StyleBox` with the specified `name` in this `Control` node.
  func has_theme_stylebox_override(name: StringName) -> bool: pass

  ## Hides the window. This is not the same as minimized state. Hidden window can't be interacted with and needs to be made visible with `show`.
  func hide() -> void: pass

  ## Returns `true` if the window is currently embedded in another window.
  func is_embedded() -> bool: pass

  ## Returns `true` if the layout is right-to-left.
  func is_layout_rtl() -> bool: pass

  ## Returns `true` if the window can be maximized (the maximize button is enabled).
  func is_maximize_allowed() -> bool: pass

  ## Returns `true` if font oversampling is enabled. See `set_use_font_oversampling`.
  func is_using_font_oversampling() -> bool: pass

  ## Centers the window in the current screen. If the window is embedded, it is centered in the embedder `Viewport` instead.
  func move_to_center() -> void: pass

  ## Causes the window to grab focus, allowing it to receive user input.
  func move_to_foreground() -> void: pass

  ## Shows the `Window` and makes it transient (see `transient`). If `rect` is provided, it will be set as the `Window`'s size. Fails if called on the main window.
  func popup(rect: Rect2i = Rect2i(0, 0, 0, 0)) -> void: pass

  ## Popups the `Window` at the center of the current screen, with optionally given minimum size. If the `Window` is embedded, it will be centered in the parent `Viewport` instead.
  func popup_centered(minsize: Vector2i = Vector2i(0, 0)) -> void: pass

  ## Popups the `Window` centered inside its parent `Window`. `fallback_ratio` determines the maximum size of the `Window`, in relation to its parent.
  func popup_centered_clamped(minsize: Vector2i = Vector2i(0, 0), fallback_ratio: float = 0.75) -> void: pass

  ## If `Window` is embedded, popups the `Window` centered inside its embedder and sets its size as a `ratio` of embedder's size.
  func popup_centered_ratio(ratio: float = 0.8) -> void: pass

  ## Attempts to parent this dialog to the last exclusive window relative to `from_node`, and then calls `Window.popup` on it. The dialog must have no current parent, otherwise the method fails.
  func popup_exclusive(from_node: Node, rect: Rect2i = Rect2i(0, 0, 0, 0)) -> void: pass

  ## Attempts to parent this dialog to the last exclusive window relative to `from_node`, and then calls `Window.popup_centered` on it. The dialog must have no current parent, otherwise the method fails.
  func popup_exclusive_centered(from_node: Node, minsize: Vector2i = Vector2i(0, 0)) -> void: pass

  ## Attempts to parent this dialog to the last exclusive window relative to `from_node`, and then calls `Window.popup_centered_clamped` on it. The dialog must have no current parent, otherwise the method fails.
  func popup_exclusive_centered_clamped(from_node: Node, minsize: Vector2i = Vector2i(0, 0), fallback_ratio: float = 0.75) -> void: pass

  ## Attempts to parent this dialog to the last exclusive window relative to `from_node`, and then calls `Window.popup_centered_ratio` on it. The dialog must have no current parent, otherwise the method fails.
  func popup_exclusive_centered_ratio(from_node: Node, ratio: float = 0.8) -> void: pass

  ## Attempts to parent this dialog to the last exclusive window relative to `from_node`, and then calls `Window.popup_on_parent` on it. The dialog must have no current parent, otherwise the method fails.
  func popup_exclusive_on_parent(from_node: Node, parent_rect: Rect2i) -> void: pass

  ## Popups the `Window` with a position shifted by parent `Window`'s position. If the `Window` is embedded, has the same effect as `popup`.
  func popup_on_parent(parent_rect: Rect2i) -> void: pass

  ## Removes a local override for a theme `Color` with the specified `name` previously added by `add_theme_color_override` or via the Inspector dock.
  func remove_theme_color_override(name: StringName) -> void: pass

  ## Removes a local override for a theme constant with the specified `name` previously added by `add_theme_constant_override` or via the Inspector dock.
  func remove_theme_constant_override(name: StringName) -> void: pass

  ## Removes a local override for a theme `Font` with the specified `name` previously added by `add_theme_font_override` or via the Inspector dock.
  func remove_theme_font_override(name: StringName) -> void: pass

  ## Removes a local override for a theme font size with the specified `name` previously added by `add_theme_font_size_override` or via the Inspector dock.
  func remove_theme_font_size_override(name: StringName) -> void: pass

  ## Removes a local override for a theme icon with the specified `name` previously added by `add_theme_icon_override` or via the Inspector dock.
  func remove_theme_icon_override(name: StringName) -> void: pass

  ## Removes a local override for a theme sound with the specified `name` previously added by `add_theme_sound_override` or via the Inspector dock.
  func remove_theme_sound_override(name: StringName) -> void: pass

  ## Removes a local override for a theme `StyleBox` with the specified `name` previously added by `add_theme_stylebox_override` or via the Inspector dock.
  func remove_theme_stylebox_override(name: StringName) -> void: pass

  ## Tells the OS that the `Window` needs an attention. This makes the window stand out in some way depending on the system, e.g. it might blink on the task bar.
  func request_attention() -> void: pass

  ## Resets the size to the minimum size, which is the max of `min_size` and (if `wrap_controls` is enabled) `get_contents_minimum_size`. This is equivalent to calling `set_size(Vector2i())` (or any size below the minimum).
  func reset_size() -> void: pass

  ## Sets a specified window flag.
  func set_flag(flag: int, enabled: bool) -> void: pass

  ## If `active` is `true`, enables system's native IME (Input Method Editor).
  func set_ime_active(active: bool) -> void: pass

  ## Moves IME to the given position.
  func set_ime_position(position: Vector2i) -> void: pass

  ## Sets a rectangle which should not be obstructed by the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] popup.
  func set_ime_rect(rect: Rect2i) -> void: pass

  ## Sets layout direction and text writing direction. Right-to-left layouts are necessary for certain languages (e.g. Arabic and Hebrew).
  func set_layout_direction(direction: int) -> void: pass

  ## Sets the type and state of the progress bar on the taskbar/dock icon of the `Window`. See `DisplayServer.ProgressState` for possible values and how each mode behaves.
  func set_taskbar_progress_state(state: int) -> void: pass

  ## Creates a progress bar on the taskbar/dock icon of the `Window` if it does not exist, sets the progress of the icon.
  func set_taskbar_progress_value(value: float) -> void: pass

  ## If `unparent` is `true`, the window is automatically unparented when going invisible.
  func set_unparent_when_invisible(unparent: bool) -> void: pass

  ## Enables font oversampling. This makes fonts look better when they are scaled up.
  func set_use_font_oversampling(enable: bool) -> void: pass

  ## Makes the `Window` appear. This enables interactions with the `Window` and doesn't change any of its property other than visibility (unlike e.g. `popup`).
  func show() -> void: pass

  ## Starts an interactive drag operation on the window, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's title bar. Using this method allows the window to participate in space switching, tiling, and other system features.
  func start_drag() -> void: pass

  ## Starts an interactive resize operation on the window, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's edge.
  func start_resize(edge: int) -> void: pass

  ## Emitted right after `popup` call, before the `Window` appears or does anything.
  signal about_to_popup()

  ## Emitted when the `Window`'s close button is pressed or when `popup_window` is enabled and user clicks outside the window.
  signal close_requested()

  ## Emitted when the `Window`'s DPI changes as a result of OS-level changes (e.g. moving the window from a Retina display to a lower resolution one).
  signal dpi_changed()

  ## Emitted when files are dragged from the OS file manager and dropped in the game window. The argument is a list of file paths.
  signal files_dropped(files: PackedStringArray)

  ## Emitted when the `Window` gains focus.
  signal focus_entered()

  ## Emitted when the `Window` loses its focus.
  signal focus_exited()

  ## Emitted when a go back request is sent (e.g. pressing the "Back" button on Android), right after `Node.NOTIFICATION_WM_GO_BACK_REQUEST`.
  signal go_back_requested()

  ## Emitted when the status or angle of the hinge has changed.
  signal hinge_status_changed(status: int, angle: float)

  ## Emitted when the mouse cursor enters the `Window`'s visible area, that is not occluded behind other `Control`s or windows, provided its `Viewport.gui_disable_input` is `false` and regardless if it's currently focused or not.
  signal mouse_entered()

  ## Emitted when the mouse cursor leaves the `Window`'s visible area, that is not occluded behind other `Control`s or windows, provided its `Viewport.gui_disable_input` is `false` and regardless if it's currently focused or not.
  signal mouse_exited()

  ## Emitted when the mouse event is received by the custom decoration area defined by `nonclient_area`, and normal input to the window is blocked (such as when it has an exclusive child opened). `event`'s position is in the embedder's coordinate system.
  signal nonclient_window_input(event: InputEvent)

  ## Emitted when the output max linear value returned by `Window.get_output_max_linear_value` has changed. This occurs when HDR output is enabled or disabled and when any HDR output luminance values of the window have changed, such as when the player adjusts their screen brightness setting or moves the window to a different screen. `output_max_linear_value` is the new value.
  signal output_max_linear_value_changed(output_max_linear_value: float)

  ## Emitted when the `NOTIFICATION_THEME_CHANGED` notification is sent.
  signal theme_changed()

  ## Emitted when window title bar text is changed.
  signal title_changed()

  ## Emitted when window title bar decorations are changed, e.g. macOS window enter/exit full screen mode, or extend-to-title flag is changed.
  signal titlebar_changed()

  ## Emitted when `Window` is made visible or disappears.
  signal visibility_changed()

  ## Emitted when the `Window` is currently focused and receives any input, passing the received event as an argument. The event's position, if present, is in the embedder's coordinate system.
  signal window_input(event: InputEvent)

  ## The human-readable node description that is reported to assistive apps.
  var accessibility_description: String

  ## The human-readable node name that is reported to assistive apps.
  var accessibility_name: String

  ## If `true`, the window will be on top of all other windows. Does not work if `transient` is enabled.
  var always_on_top: bool

  ## Toggles if any text should automatically change to its translated version depending on the current locale.
  var auto_translate: bool

  ## If `true`, the window will have no borders.
  var borderless: bool

  ## Specifies how the content's aspect behaves when the `Window` is resized. The base aspect is determined by `content_scale_size`.
  var content_scale_aspect: int

  ## Specifies the base scale of `Window`'s content when its `size` is equal to `content_scale_size`. See also `Viewport.get_stretch_transform`.
  var content_scale_factor: float

  ## Specifies how the content is scaled when the `Window` is resized.
  var content_scale_mode: int

  ## The content's base size in "virtual" pixels. Not to be confused with `size`, which sets the actual window's physical size in pixels. If set to a value greater than `0` and `content_scale_mode` is set to a value other than `CONTENT_SCALE_MODE_DISABLED`, the `Window`'s content will be scaled when the window is resized to a different size. Higher values will make the content appear smaller, as it will be able to fit more of the project in view. On the root `Window`, this is set to match [member ProjectSettings.display/window/size/viewport_width] and [member ProjectSettings.display/window/size/viewport_height] by default.
  var content_scale_size: Vector2i

  ## The policy to use to determine the final scale factor for 2D elements. This affects how `content_scale_factor` is applied, in addition to the automatic scale factor determined by `content_scale_size`.
  var content_scale_stretch: int

  ## The screen the window is currently on.
  var current_screen: int

  ## If `true`, the `Window` is excluded from screenshots taken by `DisplayServer.screen_get_image`, `DisplayServer.screen_get_image_rect`, and `DisplayServer.screen_get_pixel`.
  var exclude_from_capture: bool

  ## If `true`, the `Window` will be in exclusive mode. Exclusive windows are always on top of their parent and will block all input going to the parent `Window`.
  var exclusive: bool

  ## If `true`, the `Window` contents is expanded to the full size of the window, window title bar is transparent.
  var extend_to_title: bool

  ## If `true`, native window will be used regardless of parent viewport and project settings.
  var force_native: bool

  ## If `true`, allows the user to toggle fullscreen mode by pressing the shortcut defined in [member ProjectSettings.input/ui_toggle_fullscreen] (`kbd`Alt + Enter[/kbd] by default). This is enabled on the main window according to the [member ProjectSettings.display/window/size/enable_toggle_fullscreen_shortcut] project setting.
  var fullscreen_shortcut_enabled: bool

  ## If `true`, requests HDR output for the `Window`, falling back to SDR if not supported, and automatically switching between HDR and SDR as the window moves between screens, screen capabilities change, or system settings are modified. This will internally force `Viewport.use_hdr_2d` to be enabled on the main `Viewport`. All other `SubViewport` of this `Window` must have their `Viewport.use_hdr_2d` property enabled to produce HDR output.
  var hdr_output_requested: bool

  ## Specifies the initial type of position for the `Window`.
  var initial_position: int

  ## If `true`, the `Window` width is expanded to keep the title bar text fully visible.
  var keep_title_visible: bool

  ## If non-zero, the `Window` can't be resized to be bigger than this size.
  var max_size: Vector2i

  ## If `true`, the `Window`'s maximize button is disabled.
  var maximize_disabled: bool

  ## If non-zero, the `Window` can't be resized to be smaller than this size.
  var min_size: Vector2i

  ## If `true`, the `Window`'s minimize button is disabled.
  var minimize_disabled: bool

  ## Set's the window's current mode.
  var mode: int

  ## If `true`, all mouse events will be passed to the underlying window of the same application. See also `mouse_passthrough_polygon`.
  var mouse_passthrough: bool

  ## Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be passed through.
  var mouse_passthrough_polygon: PackedVector2Array

  ## If set, defines the window's custom decoration area which will receive mouse input, even if normal input to the window is blocked (such as when it has an exclusive child opened). See also `nonclient_window_input`.
  var nonclient_area: Rect2i

  ## If `true`, the `Window` will be considered a popup. Popups are sub-windows that don't show as separate windows in system's window manager's window list and will send close request when anything is clicked outside of them (unless `exclusive` is enabled).
  var popup_window: bool

  ## If `true`, the `Window` will signal to the window manager that it is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
  var popup_wm_hint: bool

  ## The window's position in pixels.
  var position: Vector2i

  ## If `true`, the `Window` will override the OS window style to display sharp corners.
  var sharp_corners: bool

  ## The window's size in pixels. See also `content_scale_size`, which doesn't set the window's physical size but affects how scaling works relative to the current `content_scale_mode`.
  var size: Vector2i

  ## The `Theme` resource this node and all its `Control` and `Window` children use. If a child node has its own `Theme` resource set, theme items are merged with child's definitions having higher priority.
  var theme: Theme

  ## The name of a theme type variation used by this `Window` to look up its own theme items. See `Control.theme_type_variation` for more details.
  var theme_type_variation: StringName

  ## The window's title. If the `Window` is native, title styles set in `Theme` will have no effect. If empty, some dialogs may use a default title.
  var title: String

  ## If `true`, the `Window` is transient, i.e. it's considered a child of another `Window`. The transient window will be destroyed with its transient parent and will return focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't enter full-screen mode.
  var transient: bool

  ## If `true`, and the `Window` is `transient`, this window will (at the time of becoming visible) become transient to the currently focused window instead of the immediate parent window in the hierarchy. Note that the transient parent is assigned at the time this window becomes visible, so changing it afterwards has no effect until re-shown.
  var transient_to_focused: bool

  ## If `true`, the `Window`'s background can be transparent. This is best used with embedded windows.
  var transparent: bool

  ## If `true`, the `Window` can't be focused nor interacted with. It can still be visible.
  var unfocusable: bool

  ## If `true`, the window can't be resized.
  var unresizable: bool

  ## If `true`, the window is visible.
  var visible: bool

  ## If `true`, the window's size will automatically update when a child node is added or removed, ignoring `min_size` if the new size is bigger.
  var wrap_controls: bool

  ## Emitted when `Window`'s visibility changes, right before `visibility_changed`.
  const NOTIFICATION_VISIBILITY_CHANGED = 30

  ## Sent when the node needs to refresh its theme items. This happens in one of the following cases:
  const NOTIFICATION_THEME_CHANGED = 32

  ## Windowed mode, i.e. `Window` doesn't occupy the whole screen (unless set to the size of the screen).
  const MODE_WINDOWED = 0

  ## Minimized window mode, i.e. `Window` is not visible and available on window manager's window list. Normally happens when the minimize button is pressed.
  const MODE_MINIMIZED = 1

  ## Maximized window mode, i.e. `Window` will occupy whole screen area except task bar and still display its borders. Normally happens when the maximize button is pressed.
  const MODE_MAXIMIZED = 2

  ## Full screen mode with full multi-window support.
  const MODE_FULLSCREEN = 3

  ## A single window full screen mode. This mode has less overhead, but only one window can be open on a given screen at a time (opening a child window or application switching will trigger a full screen transition).
  const MODE_EXCLUSIVE_FULLSCREEN = 4

  ## The window can't be resized by dragging its resize grip. It's still possible to resize the window using `size`. This flag is ignored for full screen windows. Set with `unresizable`.
  const FLAG_RESIZE_DISABLED = 0

  ## The window do not have native title bar and other decorations. This flag is ignored for full-screen windows. Set with `borderless`.
  const FLAG_BORDERLESS = 1

  ## The window is floating on top of all other windows. This flag is ignored for full-screen windows. Set with `always_on_top`.
  const FLAG_ALWAYS_ON_TOP = 2

  ## The window background can be transparent. Set with `transparent`.
  const FLAG_TRANSPARENT = 3

  ## The window can't be focused. No-focus window will ignore all input, except mouse clicks. Set with `unfocusable`.
  const FLAG_NO_FOCUS = 4

  ## Window is part of menu or `OptionButton` dropdown. This flag can't be changed when the window is visible. An active popup window will exclusively receive all input, without stealing focus from its parent. Popup windows are automatically closed when uses click outside it, or when an application is switched. Popup window must have transient parent set (see `transient`).
  const FLAG_POPUP = 5

  ## Window content is expanded to the full size of the window. Unlike borderless window, the frame is left intact and can be used to resize the window, title bar is transparent, but have minimize/maximize/close buttons. Set with `extend_to_title`.
  const FLAG_EXTEND_TO_TITLE = 6

  ## All mouse events are passed to the underlying window of the same application.
  const FLAG_MOUSE_PASSTHROUGH = 7

  ## Window style is overridden, forcing sharp corners.
  const FLAG_SHARP_CORNERS = 8

  ## Windows is excluded from screenshots taken by `DisplayServer.screen_get_image`, `DisplayServer.screen_get_image_rect`, and `DisplayServer.screen_get_pixel`.
  const FLAG_EXCLUDE_FROM_CAPTURE = 9

  ## Signals the window manager that this window is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
  const FLAG_POPUP_WM_HINT = 10

  ## Window minimize button is disabled.
  const FLAG_MINIMIZE_DISABLED = 11

  ## Window maximize button is disabled.
  const FLAG_MAXIMIZE_DISABLED = 12

  ## Max value of the `Flags`.
  const FLAG_MAX = 13

  ## The content will not be scaled to match the `Window`'s size (`content_scale_size` is ignored).
  const CONTENT_SCALE_MODE_DISABLED = 0

  ## The content will be rendered at the target size. This is more performance-expensive than `CONTENT_SCALE_MODE_VIEWPORT`, but provides better results.
  const CONTENT_SCALE_MODE_CANVAS_ITEMS = 1

  ## The content will be rendered at the base size and then scaled to the target size. More performant than `CONTENT_SCALE_MODE_CANVAS_ITEMS`, but results in pixelated image.
  const CONTENT_SCALE_MODE_VIEWPORT = 2

  ## The aspect will be ignored. Scaling will simply stretch the content to fit the target size.
  const CONTENT_SCALE_ASPECT_IGNORE = 0

  ## The content's aspect will be preserved. If the target size has different aspect from the base one, the image will be centered and black bars will appear on left and right sides.
  const CONTENT_SCALE_ASPECT_KEEP = 1

  ## The content can be expanded vertically. Scaling horizontally will result in keeping the width ratio and then black bars on left and right sides.
  const CONTENT_SCALE_ASPECT_KEEP_WIDTH = 2

  ## The content can be expanded horizontally. Scaling vertically will result in keeping the height ratio and then black bars on top and bottom sides.
  const CONTENT_SCALE_ASPECT_KEEP_HEIGHT = 3

  ## The content's aspect will be preserved. If the target size has different aspect from the base one, the content will stay in the top-left corner and add an extra visible area in the stretched space.
  const CONTENT_SCALE_ASPECT_EXPAND = 4

  ## The content will be stretched according to a fractional factor. This fills all the space available in the window, but allows "pixel wobble" to occur due to uneven pixel scaling.
  const CONTENT_SCALE_STRETCH_FRACTIONAL = 0

  ## The content will be stretched only according to an integer factor, preserving sharp pixels. This may leave a black background visible on the window's edges depending on the window size.
  const CONTENT_SCALE_STRETCH_INTEGER = 1

  ## Automatic layout direction, determined from the parent window layout direction.
  const LAYOUT_DIRECTION_INHERITED = 0

  ## Automatic layout direction, determined from the current locale.
  const LAYOUT_DIRECTION_APPLICATION_LOCALE = 1

  ## Left-to-right layout direction.
  const LAYOUT_DIRECTION_LTR = 2

  ## Right-to-left layout direction.
  const LAYOUT_DIRECTION_RTL = 3

  ## Automatic layout direction, determined from the system locale.
  const LAYOUT_DIRECTION_SYSTEM_LOCALE = 4

  ## Represents the size of the `LayoutDirection` enum.
  const LAYOUT_DIRECTION_MAX = 5
  ## Select layout direction locale in `LayoutDirection`. Compare against the named constant when interpreting the returned setting.
  const LAYOUT_DIRECTION_LOCALE = 1

  ## Initial window position is determined by `position`.
  const WINDOW_INITIAL_POSITION_ABSOLUTE = 0

  ## Initial window position is the center of the primary screen.
  const WINDOW_INITIAL_POSITION_CENTER_PRIMARY_SCREEN = 1

  ## Initial window position is the center of the main window screen.
  const WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN = 2

  ## Initial window position is the center of `current_screen` screen.
  const WINDOW_INITIAL_POSITION_CENTER_OTHER_SCREEN = 3

  ## Initial window position is the center of the screen containing the mouse pointer.
  const WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_MOUSE_FOCUS = 4

  ## Initial window position is the center of the screen containing the window with the keyboard focus.
  const WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_KEYBOARD_FOCUS = 5
