## A singleton for handling inputs.
class Input extends Object:

  ## Simulates pressing the specified input action.
  func action_press(action: StringName, strength: float = 1.0) -> void: pass

  ## Releases the specified input action, if the action is currently pressed.
  func action_release(action: StringName) -> void: pass

  ## Adds a new joypad mapping entry (in SDL format) to the mapping database, and optionally updates the already connected devices.
  func add_joy_mapping(mapping: String, update_existing: bool = false) -> void: pass

  ## Clears the calibration information for the specified joypad's motion sensors, if it has any and if they were calibrated.
  func clear_joy_motion_sensors_calibration(device: int) -> void: pass

  ## Sends all buffered input events to the game loop. These events may have been buffered as a result of accumulated input (`use_accumulated_input`) or agile input flushing ([member ProjectSettings.input_devices/buffering/agile_event_flushing]).
  func flush_buffered_events() -> void: pass

  ## Returns the acceleration in m/s² of the device's accelerometer sensor, if the device has one. Otherwise, the method returns `Vector3.ZERO`.
  func get_accelerometer() -> Vector3: pass

  ## Returns a value between `0.0` and `1.0` representing the raw intensity of the given action, ignoring the action's deadzone. In most cases, you should use `get_action_strength` instead.
  func get_action_raw_strength(action: StringName, exact_match: bool = false) -> float: pass

  ## Returns a value between `0.0` and `1.0` representing the intensity of the given action. In a joypad, for example, the further away the axis (analog sticks or L2, R2 triggers) is from the dead zone, the closer the value will be to `1.0`. If the action is mapped to a control that has no axis such as the keyboard, the value returned will be `0.0` or `1.0`.
  func get_action_strength(action: StringName, exact_match: bool = false) -> float: pass

  ## Returns axis input value by specifying two actions, one negative and one positive.
  func get_axis(negative_action: StringName, positive_action: StringName) -> float: pass

  ## Returns an `Array` containing the device IDs of all currently connected joypads.
  func get_connected_joypads() -> int[]: pass

  ## Returns the currently assigned cursor shape.
  func get_current_cursor_shape() -> int: pass

  ## Returns the device's orientation as a `Quaternion`, using hardware-level sensor fusion for stable, drift-free results. If the device does not support orientation sensing, the method returns `Quaternion.IDENTITY`.
  func get_device_orientation() -> Quaternion: pass

  ## Returns the gravity in m/s² of the device's accelerometer sensor, if the device has one. Otherwise, the method returns `Vector3.ZERO`.
  func get_gravity() -> Vector3: pass

  ## Returns the rotation rate in rad/s around a device's X, Y, and Z axes of the gyroscope sensor, if the device has one. Otherwise, the method returns `Vector3.ZERO`.
  func get_gyroscope() -> Vector3: pass

  ## Returns the acceleration, including the force of gravity, in m/s² of the joypad's accelerometer sensor, if the joypad has one and it's currently enabled. Otherwise, the method returns `Vector3.ZERO`. See also `get_joy_gravity` and `set_joy_motion_sensors_enabled`.
  func get_joy_accelerometer(device: int) -> Vector3: pass

  ## Returns the current value of the joypad axis at index `axis`.
  func get_joy_axis(device: int, axis: int) -> float: pass

  ## Returns the gravity in m/s² of the joypad's accelerometer sensor, if the joypad has one and it's currently enabled. Otherwise, the method returns `Vector3.ZERO`. See also `get_joy_accelerometer` and `set_joy_motion_sensors_enabled`.
  func get_joy_gravity(device: int) -> Vector3: pass

  ## Returns an SDL-compatible device GUID on platforms that use gamepad remapping, e.g. `030000004c050000c405000000010000`. Returns an empty string if it cannot be found. Godot uses SDL's internal mappings, supplemented by community-contributed mappings, to determine gamepad names and mappings based on this GUID.
  func get_joy_guid(device: int) -> String: pass

  ## Returns the rotation rate in rad/s around a joypad's X, Y, and Z axes of the gyroscope sensor, if the joypad has one and it's currently enabled. Otherwise, the method returns `Vector3.ZERO`. See also `set_joy_motion_sensors_enabled`.
  func get_joy_gyroscope(device: int) -> Vector3: pass

  ## Returns a dictionary with extra platform-specific information about the device, e.g. the raw gamepad name from the OS or the Steam Input index.
  func get_joy_info(device: int) -> Dictionary: pass

  ## Returns the calibration information about the specified joypad's motion sensors in the form of a `Dictionary`, if it has any and if they have been calibrated, otherwise returns an empty `Dictionary`.
  func get_joy_motion_sensors_calibration(device: int) -> Dictionary: pass

  ## Returns the joypad's motion sensor rate in Hz, if the joypad has motion sensors and they're currently enabled. See also `set_joy_motion_sensors_enabled`.
  func get_joy_motion_sensors_rate(device: int) -> float: pass

  ## Returns the name of the joypad at the specified device index, e.g. `PS4 Controller`. Godot uses the [url=https://github.com/gabomdq/SDL_GameControllerDB]SDL game controller database[/url] to determine gamepad names.
  func get_joy_name(device: int) -> String: pass

  ## Returns the number of touchpads on the specified joypad, if it has any. Otherwise, the method returns `0`.
  func get_joy_num_touchpads(device: int) -> int: pass

  ## Returns the position of the specified finger on the specified touchpad on the joypad. The X and Y values, if the specified finger is touching the specified touchpad, are in the range from `0.0` to `1.0`, with `(0.0, 0.0)` representing the top-left corner of the touchpad and `(1.0, 1.0)` representing the bottom-right corner.
  func get_joy_touchpad_finger_position(device: int, finger: int, touchpad: int = 0) -> Vector2: pass

  ## Returns the pressure of the specified finger on the specified touchpad on the joypad. The return value, if the specified finger is touching the specified touchpad, is in the range from `0.0` to `1.0`.
  func get_joy_touchpad_finger_pressure(device: int, finger: int, touchpad: int = 0) -> float: pass

  ## Returns an array of finger IDs that are currently touching the specified touchpad on the joypad. If the joypad doesn't have the specified touchpad or no fingers are currently touching this touchpad, this method returns an empty array.
  func get_joy_touchpad_fingers(device: int, touchpad: int = 0) -> PackedInt32Array: pass

  ## Returns the duration of the current vibration effect in seconds.
  func get_joy_vibration_duration(device: int) -> float: pass

  ## Returns the remaining duration of the current vibration effect in seconds.
  func get_joy_vibration_remaining_duration(device: int) -> float: pass

  ## Returns the strength of the joypad vibration: x is the strength of the weak motor, and y is the strength of the strong motor.
  func get_joy_vibration_strength(device: int) -> Vector2: pass

  ## Returns the last mouse velocity in screen coordinates. To provide a precise and jitter-free velocity, mouse velocity is only calculated every 0.1s. Therefore, mouse velocity will lag mouse movements.
  func get_last_mouse_screen_velocity() -> Vector2: pass

  ## Returns the last mouse velocity. To provide a precise and jitter-free velocity, mouse velocity is only calculated every 0.1s. Therefore, mouse velocity will lag mouse movements.
  func get_last_mouse_velocity() -> Vector2: pass

  ## Returns the magnetic field strength in micro-Tesla for all axes of the device's magnetometer sensor, if the device has one. Otherwise, the method returns `Vector3.ZERO`.
  func get_magnetometer() -> Vector3: pass

  ## Returns mouse buttons as a bitmask. If multiple mouse buttons are pressed at the same time, the bits are added together. Equivalent to `DisplayServer.mouse_get_button_state`.
  func get_mouse_button_mask() -> int: pass

  ## Returns an input vector by specifying four actions for the positive and negative X and Y axes.
  func get_vector(negative_x: StringName, positive_x: StringName, negative_y: StringName, positive_y: StringName, deadzone: float = -1.0) -> Vector2: pass

  ## Returns `true` if the joypad has an LED light that can change colors and/or brightness. See also `set_joy_light`.
  func has_joy_light(device: int) -> bool: pass

  ## Returns `true` if the joypad has motion sensors (gyroscope and/or accelerometer).
  func has_joy_motion_sensors(device: int) -> bool: pass

  ## Returns `true` if the joypad supports vibration. See also `start_joy_vibration`.
  func has_joy_vibration(device: int) -> bool: pass

  ## Returns `true` when the user has started pressing the action event in the current frame or physics tick. It will only return `true` on the frame or tick that the user pressed down the button.
  func is_action_just_pressed(action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns `true` when the user has started pressing the action event in the current frame or physics tick, and the first event that triggered action press in the current frame/physics tick was `event`. It will only return `true` on the frame or tick that the user pressed down the button.
  func is_action_just_pressed_by_event(action: StringName, event: InputEvent, exact_match: bool = false) -> bool: pass

  ## Returns `true` when the user stops pressing the action event in the current frame or physics tick. It will only return `true` on the frame or tick that the user releases the button.
  func is_action_just_released(action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns `true` when the user stops pressing the action event in the current frame or physics tick, and the first event that triggered action release in the current frame/physics tick was `event`. It will only return `true` on the frame or tick that the user releases the button.
  func is_action_just_released_by_event(action: StringName, event: InputEvent, exact_match: bool = false) -> bool: pass

  ## Returns `true` if you are pressing the action event.
  func is_action_pressed(action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns `true` if any action, key, joypad button, or mouse button is being pressed. This will also return `true` if any action is simulated via code by calling `action_press`.
  func is_anything_pressed() -> bool: pass

  ## Returns `true` if you are pressing the joypad button at index `button`.
  func is_joy_button_pressed(device: int, button: int) -> bool: pass

  ## Returns `true` if the system knows the specified device. This means that it sets all button and axis indices. Unknown joypads are not expected to match these constants, but you can still retrieve events from them.
  func is_joy_known(device: int) -> bool: pass

  ## Returns `true` if automatic calibration is enabled on the joypad's motion sensors. Automatic calibration is enabled by default. See also `set_joy_motion_sensors_auto_calibration_enabled`.
  func is_joy_motion_sensors_auto_calibration_enabled(device: int) -> bool: pass

  ## Returns `true` if the joypad's motion sensors have been calibrated.
  func is_joy_motion_sensors_calibrated(device: int) -> bool: pass

  ## Returns `true` if the joypad's motion sensors are currently being manually calibrated.
  func is_joy_motion_sensors_calibrating(device: int) -> bool: pass

  ## Returns `true` if the requested joypad has motion sensors (gyroscope and/or accelerometer) and they are currently enabled. See also `set_joy_motion_sensors_enabled` and `has_joy_motion_sensors`.
  func is_joy_motion_sensors_enabled(device: int) -> bool: pass

  ## Returns `true` if the joypad is still vibrating after a call to `start_joy_vibration`.
  func is_joy_vibrating(device: int) -> bool: pass

  ## Returns `true` if you are pressing the key with the `keycode` printed on it. You can pass a `Key` constant or any Unicode character code.
  func is_key_label_pressed(keycode: int) -> bool: pass

  ## Returns `true` if you are pressing the Latin key in the current keyboard layout. You can pass a `Key` constant.
  func is_key_pressed(keycode: int) -> bool: pass

  ## Returns `true` if you are pressing the mouse button specified with `MouseButton`.
  func is_mouse_button_pressed(button: int) -> bool: pass

  ## Returns `true` if you are pressing the key in the physical location on the 101/102-key US QWERTY keyboard. You can pass a `Key` constant.
  func is_physical_key_pressed(keycode: int) -> bool: pass

  ## Feeds an `InputEvent` to the game. Can be used to artificially trigger input events from code. Also generates `Node._input` calls.
  func parse_input_event(event: InputEvent) -> void: pass

  ## Removes all mappings from the internal database that match the given GUID. All currently connected joypads that use this GUID will become unmapped.
  func remove_joy_mapping(guid: String) -> void: pass

  ## Sets the acceleration value of the accelerometer sensor. Can be used for debugging on devices without a hardware sensor, for example in an editor on a PC.
  func set_accelerometer(value: Vector3) -> void: pass

  ## Sets a custom mouse cursor image, which is only visible inside the game window, for the given mouse `shape`. The hotspot can also be specified. Passing `null` to the image parameter resets to the system cursor.
  func set_custom_mouse_cursor(image: Resource, shape: int = 0, hotspot: Vector2 = Vector2(0, 0)) -> void: pass

  ## Sets the default cursor shape to be used in the viewport instead of `CURSOR_ARROW`.
  func set_default_cursor_shape(shape: int = 0) -> void: pass

  ## Sets the device orientation quaternion. Can be used for debugging on devices without a hardware sensor, for example in an editor on a PC.
  func set_device_orientation(value: Quaternion) -> void: pass

  ## Sets the gravity value of the accelerometer sensor. Can be used for debugging on devices without a hardware sensor, for example in an editor on a PC.
  func set_gravity(value: Vector3) -> void: pass

  ## Sets the value of the rotation rate of the gyroscope sensor. Can be used for debugging on devices without a hardware sensor, for example in an editor on a PC.
  func set_gyroscope(value: Vector3) -> void: pass

  ## Sets the joypad's LED light, if available, to the specified color. See also `has_joy_light`.
  func set_joy_light(device: int, color: Color) -> void: pass

  ## Enables or disables automatic calibration of the joypad's gyroscope. Automatic calibration is enabled by default, so most games don't need to call this or perform any calibration.
  func set_joy_motion_sensors_auto_calibration_enabled(device: int, enable: bool) -> void: pass

  ## Sets the specified joypad's calibration information. See also `get_joy_motion_sensors_calibration`.
  func set_joy_motion_sensors_calibration(device: int, calibration_info: Dictionary) -> void: pass

  ## Enables or disables the motion sensors (gyroscope and/or accelerometer), if available, on the specified joypad.
  func set_joy_motion_sensors_enabled(device: int, enable: bool) -> void: pass

  ## Sets the value of the magnetic field of the magnetometer sensor. Can be used for debugging on devices without a hardware sensor, for example in an editor on a PC.
  func set_magnetometer(value: Vector3) -> void: pass

  ## Queries whether an input device should be ignored or not. Devices can be ignored by setting the environment variable `SDL_GAMECONTROLLER_IGNORE_DEVICES`. See [url=https://wiki.libsdl.org/SDL3/SDL_HINT_GAMECONTROLLER_IGNORE_DEVICES]SDL documentation[/url] for more information.
  func should_ignore_device(vendor_id: int, product_id: int) -> bool: pass

  ## Starts the process of manually calibrating the specified joypad's gyroscope, if it has one.
  func start_joy_motion_sensors_calibration(device: int) -> void: pass

  ## Starts vibrating the joypad. See also `has_joy_vibration` and `is_joy_vibrating`.
  func start_joy_vibration(device: int, weak_magnitude: float, strong_magnitude: float, duration: float = 0) -> void: pass

  ## Stops the manual calibration process of the specified joypad's motion sensors.
  func stop_joy_motion_sensors_calibration(device: int) -> void: pass

  ## Stops the vibration of the joypad started with `start_joy_vibration`.
  func stop_joy_vibration(device: int) -> void: pass

  ## Starts vibrating the handheld device for the specified duration in milliseconds.
  func vibrate_handheld(duration_ms: int = 500, amplitude: float = -1.0) -> void: pass

  ## Sets the mouse position to the specified vector, provided in pixels and relative to an origin at the upper left corner of the currently focused Window Manager game window.
  func warp_mouse(position: Vector2) -> void: pass

  ## Emitted when a joypad device has been connected or disconnected.
  signal joy_connection_changed(device: int, connected: bool)

  ## If `true`, sends mouse input events when tapping or swiping on the touchscreen. See also [member ProjectSettings.input_devices/pointing/emulate_mouse_from_touch].
  var emulate_mouse_from_touch: bool

  ## If `true`, sends touch input events when clicking or dragging the mouse. See also [member ProjectSettings.input_devices/pointing/emulate_touch_from_mouse].
  var emulate_touch_from_mouse: bool

  ## If `true`, joypad input (including motion sensors) and LED light changes will be ignored and joypad vibration will be stopped when the application is not focused.
  var ignore_joypad_on_unfocused_application: bool

  ## Controls the mouse mode.
  var mouse_mode: int

  ## If `true`, similar input events sent by the operating system are accumulated. When input accumulation is enabled, all input events generated during a frame will be merged and emitted when the frame is done rendering. Therefore, this limits the number of input method calls per second to the rendering FPS.
  var use_accumulated_input: bool

  ## Makes the mouse cursor visible if it is hidden.
  const MOUSE_MODE_VISIBLE = 0

  ## Makes the mouse cursor hidden if it is visible.
  const MOUSE_MODE_HIDDEN = 1

  ## Captures the mouse. The mouse will be hidden and its position locked at the center of the window manager's window.
  const MOUSE_MODE_CAPTURED = 2

  ## Confines the mouse cursor to the game window, and make it visible.
  const MOUSE_MODE_CONFINED = 3

  ## Confines the mouse cursor to the game window, and make it hidden.
  const MOUSE_MODE_CONFINED_HIDDEN = 4

  ## Max value of the `MouseMode`.
  const MOUSE_MODE_MAX = 5

  ## Arrow cursor. Standard, default pointing cursor.
  const CURSOR_ARROW = 0

  ## I-beam cursor. Usually used to show where the text cursor will appear when the mouse is clicked.
  const CURSOR_IBEAM = 1

  ## Pointing hand cursor. Usually used to indicate the pointer is over a link or other interactable item.
  const CURSOR_POINTING_HAND = 2

  ## Cross cursor. Typically appears over regions in which a drawing operation can be performed or for selections.
  const CURSOR_CROSS = 3

  ## Wait cursor. Indicates that the application is busy performing an operation, and that it cannot be used during the operation (e.g. something is blocking its main thread).
  const CURSOR_WAIT = 4

  ## Busy cursor. Indicates that the application is busy performing an operation, and that it is still usable during the operation.
  const CURSOR_BUSY = 5

  ## Drag cursor. Usually displayed when dragging something.
  const CURSOR_DRAG = 6

  ## Can drop cursor. Usually displayed when dragging something to indicate that it can be dropped at the current position.
  const CURSOR_CAN_DROP = 7

  ## Forbidden cursor. Indicates that the current action is forbidden (for example, when dragging something) or that the control at a position is disabled.
  const CURSOR_FORBIDDEN = 8

  ## Vertical resize mouse cursor. A double-headed vertical arrow. It tells the user they can resize the window or the panel vertically.
  const CURSOR_VSIZE = 9

  ## Horizontal resize mouse cursor. A double-headed horizontal arrow. It tells the user they can resize the window or the panel horizontally.
  const CURSOR_HSIZE = 10

  ## Window resize mouse cursor. The cursor is a double-headed arrow that goes from the bottom left to the top right. It tells the user they can resize the window or the panel both horizontally and vertically.
  const CURSOR_BDIAGSIZE = 11

  ## Window resize mouse cursor. The cursor is a double-headed arrow that goes from the top left to the bottom right, the opposite of `CURSOR_BDIAGSIZE`. It tells the user they can resize the window or the panel both horizontally and vertically.
  const CURSOR_FDIAGSIZE = 12

  ## Move cursor. Indicates that something can be moved.
  const CURSOR_MOVE = 13

  ## Vertical split mouse cursor. On Windows, it's the same as `CURSOR_VSIZE`.
  const CURSOR_VSPLIT = 14

  ## Horizontal split mouse cursor. On Windows, it's the same as `CURSOR_HSIZE`.
  const CURSOR_HSPLIT = 15

  ## Help cursor. Usually a question mark.
  const CURSOR_HELP = 16
