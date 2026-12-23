## Stores globally-accessible variables.
class ProjectSettings extends Object:

  ## Adds a custom property info to a property. The dictionary must contain:
  func add_property_info(hint: Dictionary) -> void: pass

  ## Checks if any settings with the prefix `setting_prefix` exist in the set of changed settings. See also `get_changed_settings`.
  func check_changed_settings_in_group(setting_prefix: String) -> bool: pass

  ## Clears the whole configuration (not recommended, may break things).
  func clear(name: String) -> void: pass

  ## Gets an array of the settings which have been changed since the last save. Note that internally `changed_settings` is cleared after a successful save, so generally the most appropriate place to use this method is when processing `settings_changed`.
  func get_changed_settings() -> PackedStringArray: pass

  ## Returns an `Array` of registered global classes. Each global class is represented as a `Dictionary` that contains the following entries:
  func get_global_class_list() -> Dictionary[]: pass

  ## Returns the order of a configuration value (influences when saved to the config file).
  func get_order(name: String) -> int: pass

  ## Returns the value of the setting identified by `name`. If the setting doesn't exist and `default_value` is specified, the value of `default_value` is returned. Otherwise, `null` is returned.
  func get_setting(name: String, default_value: Variant = null) -> Variant: pass

  ## Similar to `get_setting`, but applies feature tag overrides if any exists and is valid.
  func get_setting_with_override(name: StringName) -> Variant: pass

  ## Similar to `get_setting_with_override`, but applies feature tag overrides instead of current OS features.
  func get_setting_with_override_and_custom_features(name: StringName, features: PackedStringArray) -> Variant: pass

  ## Returns the absolute, native OS path corresponding to the localized `path` (starting with `res://` or `user://`). The returned path will vary depending on the operating system and user preferences. See [url=$DOCS_URL/tutorials/io/data_paths.html]File paths in Godot projects[/url] to see what those paths convert to. See also `localize_path`.
  func globalize_path(path: String) -> String: pass

  ## Returns `true` if a configuration value is present.
  func has_setting(name: String) -> bool: pass

  ## Loads the contents of the .pck or .zip file specified by `pack` into the resource filesystem (`res://`). Returns `true` on success.
  func load_resource_pack(pack: String, replace_files: bool = true, offset: int = 0) -> bool: pass

  ## Returns the localized path (starting with `res://`) corresponding to the absolute, native OS `path`. See also `globalize_path`.
  func localize_path(path: String) -> String: pass

  ## Saves the configuration to the `project.godot` file.
  func save() -> int: pass

  ## Saves the configuration to a custom file. The file extension must be `.godot` (to save in text-based `ConfigFile` format) or `.binary` (to save in binary format). You can also save an `override.cfg` file, which is also text, but can be used in exported projects unlike other formats.
  func save_custom(file: String) -> int: pass

  ## Defines if the specified setting is considered basic or advanced. Basic settings will always be shown in the project settings. Advanced settings will only be shown if the user enables the "Advanced Settings" option.
  func set_as_basic(name: String, basic: bool) -> void: pass

  ## Defines if the specified setting is considered internal. An internal setting won't show up in the Project Settings dialog. This is mostly useful for addons that need to store their own internal settings without exposing them directly to the user.
  func set_as_internal(name: String, internal: bool) -> void: pass

  ## Sets the specified setting's initial value. This is the value the setting reverts to. The setting should already exist before calling this method. Note that project settings equal to their default value are not saved, so your code needs to account for that.
  func set_initial_value(name: String, value: Variant) -> void: pass

  ## Sets the order of a configuration value (influences when saved to the config file).
  func set_order(name: String, position: int) -> void: pass

  ## Sets whether a setting requires restarting the editor to properly take effect.
  func set_restart_if_changed(name: String, restart: bool) -> void: pass

  ## Sets the value of a setting.
  func set_setting(name: String, value: Variant) -> void: pass

  ## Emitted when any setting is changed, up to once per process frame.
  signal settings_changed()

  ## Accessibility driver:
  var accessibility/general/accessibility_driver: String

  ## Accessibility support mode:
  var accessibility/general/accessibility_support: int

  ## The number of accessibility information updates per second.
  var accessibility/general/updates_per_second: int

  ## If `true`, `MeshInstance3D.skeleton` will point to the parent node (`..`) by default, which was the behavior before Godot 4.6. It's recommended to keep this setting disabled unless the old behavior is needed for compatibility.
  var animation/compatibility/default_parent_skeleton_in_mesh_instance_3d: bool

  ## If `true`, `AnimationMixer` prints the warning of interpolation being forced to choose the shortest rotation path due to multiple angle interpolation types being mixed in the `AnimationMixer` cache.
  var animation/warnings/check_angle_interpolation_type_conflicting: bool

  ## If `true`, `SkeletonModifier3D` prints a warning if there's no matching object for the track path in the scene when assigning.
  var animation/warnings/check_invalid_skeleton_modifier_node_paths: bool

  ## If `true`, `AnimationMixer` prints the warning of no matching object of the track path in the scene.
  var animation/warnings/check_invalid_track_paths: bool

  ## Background color for the boot splash.
  var application/boot_splash/bg_color: Color

  ## Path to an image used as the boot splash. If left empty, the default Godot Engine splash will be displayed instead.
  var application/boot_splash/image: String

  ## Minimum boot splash display time (in milliseconds). It is not recommended to set too high values for this setting.
  var application/boot_splash/minimum_display_time: int

  ## If `true`, displays the image specified in [member application/boot_splash/image] when the engine starts. If `false`, only displays the plain color specified in [member application/boot_splash/bg_color].
  var application/boot_splash/show_image: bool

  ## Specifies how the splash image will be stretched. For the original size without stretching, set to disabled. See `RenderingServer.SplashStretchMode` constants for more information.
  var application/boot_splash/stretch_mode: int

  ## If `true`, applies linear filtering when scaling the image (recommended for high-resolution artwork). If `false`, uses nearest-neighbor interpolation (recommended for pixel art).
  var application/boot_splash/use_filter: bool

  ## If `true`, the application automatically accepts quitting requests.
  var application/config/auto_accept_quit: bool

  ## This user directory is used for storing persistent data (`user://` filesystem). If a custom directory name is defined, this name will be appended to the system-specific user data directory (same parent folder as the Godot configuration folder documented in `OS.get_user_data_dir`).
  var application/config/custom_user_dir_name: String

  ## The project's description, displayed as a tooltip in the Project Manager when hovering the project.
  var application/config/description: String

  ## If `true`, disables loading of project settings overrides (file defined in [member application/config/project_settings_override] and `res://override.cfg`) and related CLI arguments.
  var application/config/disable_project_settings_override: bool

  ## Icon used for the project, set when project loads. Exporters will also use this icon as a fallback if necessary.
  var application/config/icon: String

  ## Icon set in `.icns` format used on macOS to set the game's icon. This is done automatically on start by calling `DisplayServer.set_native_icon`.
  var application/config/macos_native_icon: String

  ## The project's name. It is used both by the Project Manager and by exporters. The project name can be translated by translating its value in localization files. The window title will be set to match the project name automatically on startup.
  var application/config/name: String

  ## Translations of the project's name. This setting is used by OS tools to translate application name on Android, iOS and macOS.
  var application/config/name_localized: Dictionary

  ## Specifies a file to override project settings. For example: `user://custom_settings.cfg`. See "Overriding" in the `ProjectSettings` class description at the top for more information.
  var application/config/project_settings_override: String

  ## If `true`, the application quits automatically when navigating back (e.g. using the system "Back" button on Android).
  var application/config/quit_on_go_back: bool

  ## If `true`, the project will save user data to its own user directory. If [member application/config/custom_user_dir_name] is empty, `<OS user data directory>/<project name>` directory will be used. If `false`, the project will save user data to `<OS user data directory>/Godot/app_userdata/<project name>`.
  var application/config/use_custom_user_dir: bool

  ## If `true`, the project will use a hidden directory (`.godot`) for storing project-specific data (metadata, shader cache, etc.).
  var application/config/use_hidden_project_data_directory: bool

  ## The project's human-readable version identifier. This is used by exporters if the version identifier isn't overridden there. If [member application/config/version] is an empty string and the version identifier isn't overridden in an exporter, the exporter will use `1.0.0` as a version identifier.
  var application/config/version: String

  ## Icon set in `.ico` format used on Windows to set the game's icon. This is done automatically on start by calling `DisplayServer.set_native_icon`.
  var application/config/windows_native_icon: String

  ## Time samples for frame deltas are subject to random variation introduced by the platform, even when frames are displayed at regular intervals thanks to V-Sync. This can lead to jitter. Delta smoothing can often give a better result by filtering the input deltas to correct for minor fluctuations from the refresh rate.
  var application/run/delta_smoothing: bool

  ## If `true`, disables printing to standard error. If `true`, this also hides error and warning messages printed by [method @GlobalScope.push_error] and [method @GlobalScope.push_warning]. See also [member application/run/disable_stdout].
  var application/run/disable_stderr: bool

  ## If `true`, disables printing to standard output. This is equivalent to starting the editor or project with the `--quiet` [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url]. See also [member application/run/disable_stderr].
  var application/run/disable_stdout: bool

  ## If `true`, allows the `kbd`Alt + Space[/kbd] keys to display the window menu. This menu allows the user to perform various window management operations such as moving, resizing, or minimizing the window.
  var application/run/enable_alt_space_menu: bool

  ## If `true`, flushes the standard output stream every time a line is printed. This affects both terminal logging and file logging.
  var application/run/flush_stdout_on_print: bool

  ## Debug build override for [member application/run/flush_stdout_on_print], as performance is less important during debugging.
  var application/run/flush_stdout_on_print.debug: bool

  ## Forces a constant delay between frames in the main loop (in milliseconds). In most situations, [member application/run/max_fps] should be preferred as an FPS limiter as it's more precise.
  var application/run/frame_delay_msec: int

  ## If `true`, loads the default shell and copies environment variables set by the shell startup scripts to the app environment.
  var application/run/load_shell_environment: bool

  ## If `true`, enables low-processor usage mode. When enabled, the engine takes longer to redraw, but only redraws the screen if necessary. This may lower power consumption, and is intended for editors or mobile applications. For most games, because the screen needs to be redrawn every frame, it is recommended to keep this setting disabled.
  var application/run/low_processor_mode: bool

  ## Amount of sleeping between frames when the low-processor usage mode is enabled (in microseconds). Higher values will result in lower CPU usage.
  var application/run/low_processor_mode_sleep_usec: int

  ## The name of the type implementing the engine's main loop.
  var application/run/main_loop_type: String

  ## Path to the main scene file that will be loaded when the project runs.
  var application/run/main_scene: String

  ## Maximum number of frames per second allowed. A value of `0` means "no limit". The actual number of frames per second may still be below this value if the CPU or GPU cannot keep up with the project logic and rendering.
  var application/run/max_fps: int

  ## If `true`, the engine header is printed in the console on startup. This header describes the current version of the engine, as well as the renderer being used. This behavior can also be disabled on the command line with the `--no-header` option.
  var application/run/print_header: bool

  ## Audio buses will disable automatically when sound goes below a given dB threshold for a given time. This saves CPU as effects assigned to that bus will no longer do any processing.
  var audio/buses/channel_disable_threshold_db: float

  ## Audio buses will disable automatically when sound goes below a given dB threshold for a given time. This saves CPU as effects assigned to that bus will no longer do any processing.
  var audio/buses/channel_disable_time: float

  ## Default `AudioBusLayout` resource file to use in the project, unless overridden by the scene.
  var audio/buses/default_bus_layout: String

  ## The name of the audio bus to play GUI theme audio in (case-sensitive). All sounds played using `Control` theme items will go through the bus specified in [member audio/buses/gui_theme_bus]. This can be used to put UI sounds in a dedicated audio bus, which allows for adjusting UI volume independently from other sounds in the project.
  var audio/buses/gui_theme_bus: StringName

  ## Specifies the audio driver to use. This setting is platform-dependent as each platform supports different audio drivers. If left empty, the default audio driver will be used.
  var audio/driver/driver: String

  ## If `true`, microphone input will be allowed. This requires appropriate permissions to be set when exporting to Android or iOS.
  var audio/driver/enable_input: bool

  ## Target mixing rate used for audio (in Hz). In general, it's better to not touch this and leave it to the host operating system.
  var audio/driver/mix_rate: int

  ## Safer override for [member audio/driver/mix_rate] in the Web platform. Here `0` means "let the browser choose" (since some browsers do not like forcing the mix rate).
  var audio/driver/mix_rate.web: int

  ## Specifies the preferred output latency in milliseconds for audio. Lower values will result in lower audio latency at the cost of increased CPU usage. Low values may result in audible crackling on slower hardware.
  var audio/driver/output_latency: int

  ## Safer override for [member audio/driver/output_latency] in the Web platform, to avoid audio issues especially on mobile devices.
  var audio/driver/output_latency.web: int

  ## The base strength of the panning effect for all `AudioStreamPlayer2D` nodes. The panning strength can be further scaled on each Node using `AudioStreamPlayer2D.panning_strength`. A value of `0.0` disables stereo panning entirely, leaving only volume attenuation in place. A value of `1.0` completely mutes one of the channels if the sound is located exactly to the left (or right) of the listener.
  var audio/general/2d_panning_strength: float

  ## The base strength of the panning effect for all `AudioStreamPlayer3D` nodes. The panning strength can be further scaled on each Node using `AudioStreamPlayer3D.panning_strength`. A value of `0.0` disables stereo panning entirely, leaving only volume attenuation in place. A value of `1.0` completely mutes one of the channels if the sound is located exactly to the left (or right) of the listener.
  var audio/general/3d_panning_strength: float

  ## Specifies the default playback type of the platform.
  var audio/general/default_playback_type: int

  ## Specifies the default playback type of the Web platform.
  var audio/general/default_playback_type.web: int

  ## Sets the [url=https://developer.apple.com/documentation/avfaudio/avaudiosession/categoryoptions/1616611-mixwithothers]mixWithOthers[/url] option for the AVAudioSession on iOS. This will override the mix behavior, if the category is set to `Play and Record`, `Playback`, or `Multi Route`.
  var audio/general/ios/mix_with_others: bool

  ## Sets the [url=https://developer.apple.com/documentation/avfaudio/avaudiosessioncategory]AVAudioSessionCategory[/url] on iOS. Use the `Playback` category to get sound output, even if the phone is in silent mode.
  var audio/general/ios/session_category: int

  ## If `true`, text-to-speech support is enabled on startup, otherwise it is enabled the first time any TTS method is used. See also `DisplayServer.tts_get_voices` and `DisplayServer.tts_speak`.
  var audio/general/text_to_speech: bool

  ## Setting to hardcode audio delay when playing video. Best to leave this unchanged unless you know what you are doing.
  var audio/video/video_delay_compensation_ms: int

  ## If `true`, ambient lights will be imported from COLLADA models as `DirectionalLight3D`. If `false`, ambient lights will be ignored.
  var collada/use_ambient: bool

  ## The default compression level for gzip. Affects compressed scenes and resources. Higher levels result in smaller files at the cost of compression speed. Decompression speed is mostly unaffected by the compression level. `-1` uses the default gzip compression level, which is identical to `6` but could change in the future due to underlying zlib updates.
  var compression/formats/gzip/compression_level: int

  ## The default compression level for Zlib. Affects compressed scenes and resources. Higher levels result in smaller files at the cost of compression speed. Decompression speed is mostly unaffected by the compression level. `-1` uses the default gzip compression level, which is identical to `6` but could change in the future due to underlying zlib updates.
  var compression/formats/zlib/compression_level: int

  ## The default compression level for Zstandard. Affects compressed scenes and resources. Higher levels result in smaller files at the cost of compression speed. Decompression speed is mostly unaffected by the compression level.
  var compression/formats/zstd/compression_level: int

  ## Enables [url=https://github.com/facebook/zstd/releases/tag/v1.3.2]long-distance matching[/url] in Zstandard.
  var compression/formats/zstd/long_distance_matching: bool

  ## Largest size limit (in power of 2) allowed when compressing using long-distance matching with Zstandard. Higher values can result in better compression, but will require more memory when compressing and decompressing.
  var compression/formats/zstd/window_log_size: int

  ## If canvas item redraw debugging is active, this color will be flashed on canvas items when they redraw.
  var debug/canvas_items/debug_redraw_color: Color

  ## If canvas item redraw debugging is active, this will be the time the flash will last each time they redraw.
  var debug/canvas_items/debug_redraw_time: float

  ## If `true`, logs all output and error messages to files. See also [member debug/file_logging/log_path], [member debug/file_logging/max_log_files], and [member application/run/flush_stdout_on_print].
  var debug/file_logging/enable_file_logging: bool

  ## Desktop override for [member debug/file_logging/enable_file_logging], as log files are not readily accessible on mobile/Web platforms.
  var debug/file_logging/enable_file_logging.pc: bool

  ## Path at which to store log files for the project. Using a path under `user://` is recommended.
  var debug/file_logging/log_path: String

  ## Specifies the maximum number of log files allowed (used for rotation). Set to `1` to disable log file rotation.
  var debug/file_logging/max_log_files: int

  ## When set to Warn or Error, produces a warning or an error respectively when an `assert` call always evaluates to `false`.
  var debug/gdscript/warnings/assert_always_false: int

  ## When set to Warn or Error, produces a warning or an error respectively when an `assert` call always evaluates to `true`.
  var debug/gdscript/warnings/assert_always_true: int

  ## When set to Warn or Error, produces a warning or an error respectively when a local variable captured by a lambda is reassigned, since this does not modify the outer local variable.
  var debug/gdscript/warnings/confusable_capture_reassignment: int

  ## When set to Warn or Error, produces a warning or an error respectively when an identifier contains characters that can be confused with something else, like when mixing different alphabets.
  var debug/gdscript/warnings/confusable_identifier: int

  ## When set to Warn or Error, produces a warning or an error respectively when an identifier declared in the nested block has the same name as an identifier declared below in the parent block.
  var debug/gdscript/warnings/confusable_local_declaration: int

  ## When set to Warn or Error, produces a warning or an error respectively when an identifier that will be shadowed below in the block is used.
  var debug/gdscript/warnings/confusable_local_usage: int

  ## When set to Warn or Error, produces a warning or an error respectively when a built-in property of type `Packed*Array` is modified using a complex assignment chain or a non-`const` method call. In this case, you are only modifying a temporary value, and the property's value remains unchanged.
  var debug/gdscript/warnings/confusable_temporary_modification: int

  ## When set to Warn or Error, produces a warning or an error respectively when deprecated keywords are used.
  var debug/gdscript/warnings/deprecated_keyword: int

  ## The rules for including or excluding scripts when generating warnings, as a dictionary. Each rule is an entry consisting of a directory path (key) and a decision (value). When trying to generate a warning, the GDScript parser chooses the most specific rule, i.e. the most nested directory containing the script. If the decision is Exclude, warnings are not generated for this script. If the decision is Include or the script doesn't satisfy any of the rules, the warning configuration specified in the Project Settings is applied.
  var debug/gdscript/warnings/directory_rules: Dictionary

  ## When set to Warn or Error, produces a warning or an error respectively when an empty file is parsed.
  var debug/gdscript/warnings/empty_file: int

  ## If `true`, enables specific GDScript warnings (see `debug/gdscript/warnings/*` settings). If `false`, disables all GDScript warnings.
  var debug/gdscript/warnings/enable: bool

  ## When set to Warn or Error, produces a warning or an error respectively when a variable has an enum type but no explicit default value, but only if the enum does not contain `0` as a valid value.
  var debug/gdscript/warnings/enum_variable_without_default: int

  ## When set to Warn or Error, produces a warning or an error respectively when `Node.get_node` (or the shorthand `$`) is used as default value of a class variable without the `@onready` annotation.
  var debug/gdscript/warnings/get_node_default_without_onready: int

  ## When set to `warn` or `error`, produces a warning or an error respectively when an implicit type conversion causes a copy. This can produce confusing results when pass-by-reference semantics are expected.
  var debug/gdscript/warnings/implicit_conversion_causes_copy: int

  ## When set to Warn or Error, produces a warning or an error respectively when a ternary operator may emit values with incompatible types.
  var debug/gdscript/warnings/incompatible_ternary: int

  ## When set to Warn or Error, produces a warning or an error respectively when a static inferred type uses a `Variant` as initial value, which makes the static type to also be Variant.
  var debug/gdscript/warnings/inference_on_variant: int

  ## When set to Warn or Error, produces a warning or an error respectively when a variable, constant, or parameter has an implicitly inferred static type. In GDScript, type inference is performed by declaring a variable with `:=` instead of `=` and leaving out the type specifier. For example, `var x := 1` will infer the `int` type, while `var x: int = 1` explicitly declares the variable as `int`.
  var debug/gdscript/warnings/inferred_declaration: int

  ## When set to Warn or Error, produces a warning or an error respectively when trying to use an integer as an enum without an explicit cast.
  var debug/gdscript/warnings/int_as_enum_without_cast: int

  ## When set to Warn or Error, produces a warning or an error respectively when trying to use an integer as an enum when there is no matching enum member for that numeric value.
  var debug/gdscript/warnings/int_as_enum_without_match: int

  ## When set to Warn or Error, produces a warning or an error respectively when dividing an integer by another integer (the decimal part will be discarded).
  var debug/gdscript/warnings/integer_division: int

  ## When set to Warn or Error, produces a warning or an error respectively when calling a coroutine without `await`.
  var debug/gdscript/warnings/missing_await: int

  ## When set to Warn or Error, produces a warning or an error respectively when the base class script has the `@tool` annotation, but the current class script does not have it.
  var debug/gdscript/warnings/missing_tool: int

  ## When set to Warn or Error, produces a warning or an error respectively when passing a floating-point value to a function that expects an integer (it will be converted and lose precision).
  var debug/gdscript/warnings/narrowing_conversion: int

  ## When set to Warn or Error, produces a warning or an error respectively when a method in the script overrides a native method, because it may not behave as expected.
  var debug/gdscript/warnings/native_method_override: int

  ## When set to Warn or Error, produces a warning or an error respectively when an `@onready` initializer uses a cast on a `$GetNodeLiteral`, because it may unexpectedly assign `null`.
  var debug/gdscript/warnings/onready_with_cast: int

  ## When set to Warn or Error, produces a warning or an error respectively when the `@onready` annotation is used together with the `@export` annotation, since it may not behave as expected.
  var debug/gdscript/warnings/onready_with_export: int

  ## When set to Warn or Error, produces a warning or an error respectively when a function that is not a coroutine is called with await.
  var debug/gdscript/warnings/redundant_await: int

  ## When set to Warn or Error, produces a warning or an error respectively when the `@static_unload` annotation is used in a script without any static variables.
  var debug/gdscript/warnings/redundant_static_unload: int

  ## When enabled, using a property, enum, or function that was renamed since Godot 3 will produce a hint if an error occurs.
  var debug/gdscript/warnings/renamed_in_godot_4_hint: bool

  ## When set to Warn or Error, produces a warning or an error respectively when calling a function without using its return value (by assigning it to a variable or using it as a function argument). These return values are sometimes used to indicate possible errors using the `Error` enum.
  var debug/gdscript/warnings/return_value_discarded: int

  ## When set to Warn or Error, produces a warning or an error respectively when defining a local or member variable, signal, or enum that would have the same name as a built-in function or global class name, thus shadowing it.
  var debug/gdscript/warnings/shadowed_global_identifier: int

  ## When set to Warn or Error, produces a warning or an error respectively when a local variable or local constant shadows a member declared in the current class.
  var debug/gdscript/warnings/shadowed_variable: int

  ## When set to Warn or Error, produces a warning or an error respectively when a local variable or local constant shadows a member declared in a base class.
  var debug/gdscript/warnings/shadowed_variable_base_class: int

  ## When set to Warn or Error, produces a warning or an error respectively when calling an expression that may have no effect on the surrounding code, such as writing `2 + 2` as a statement.
  var debug/gdscript/warnings/standalone_expression: int

  ## When set to Warn or Error, produces a warning or an error respectively when calling a ternary expression that may have no effect on the surrounding code, such as writing `42 if active else 0` as a statement.
  var debug/gdscript/warnings/standalone_ternary: int

  ## When set to Warn or Error, produces a warning or an error respectively when calling a static method from an instance of a class instead of from the class directly.
  var debug/gdscript/warnings/static_called_on_instance: int

  ## When set to Warn or Error, produces a warning or an error respectively when using a variable that wasn't previously assigned.
  var debug/gdscript/warnings/unassigned_variable: int

  ## When set to Warn or Error, produces a warning or an error respectively when assigning a variable using an assignment operator like `+=` if the variable wasn't previously assigned.
  var debug/gdscript/warnings/unassigned_variable_op_assign: int

  ## When set to Warn or Error, produces a warning or an error respectively when unreachable code is detected (such as after a `return` statement that will always be executed).
  var debug/gdscript/warnings/unreachable_code: int

  ## When set to Warn or Error, produces a warning or an error respectively when an unreachable `match` pattern is detected.
  var debug/gdscript/warnings/unreachable_pattern: int

  ## When set to Warn or Error, produces a warning or an error respectively when using an expression whose type may not be compatible with the function parameter expected.
  var debug/gdscript/warnings/unsafe_call_argument: int

  ## When set to Warn or Error, produces a warning or an error respectively when a `Variant` value is cast to a non-Variant.
  var debug/gdscript/warnings/unsafe_cast: int

  ## When set to Warn or Error, produces a warning or an error respectively when calling a method whose presence is not guaranteed at compile-time in the class.
  var debug/gdscript/warnings/unsafe_method_access: int

  ## When set to Warn or Error, produces a warning or an error respectively when accessing a property whose presence is not guaranteed at compile-time in the class.
  var debug/gdscript/warnings/unsafe_property_access: int

  ## When set to Warn or Error, produces a warning or an error respectively when returning a call from a `void` function when such call cannot be guaranteed to be also `void`.
  var debug/gdscript/warnings/unsafe_void_return: int

  ## When set to Warn or Error, produces a warning or an error respectively when a variable or parameter has no static type, or if a function has no static return type.
  var debug/gdscript/warnings/untyped_declaration: int

  ## When set to Warn or Error, produces a warning or an error respectively when a local constant is never used.
  var debug/gdscript/warnings/unused_local_constant: int

  ## When set to Warn or Error, produces a warning or an error respectively when a function parameter is never used.
  var debug/gdscript/warnings/unused_parameter: int

  ## When set to Warn or Error, produces a warning or an error respectively when a private member variable is never used.
  var debug/gdscript/warnings/unused_private_class_variable: int

  ## When set to Warn or Error, produces a warning or an error respectively when a signal is declared but never explicitly used in the class.
  var debug/gdscript/warnings/unused_signal: int

  ## When set to Warn or Error, produces a warning or an error respectively when a local variable is unused.
  var debug/gdscript/warnings/unused_variable: int

  ## Message to be displayed before the backtrace when the engine crashes. By default, this message is only used in exported projects due to the editor-only override applied to this setting.
  var debug/settings/crash_handler/message: String

  ## Editor-only override for [member debug/settings/crash_handler/message]. Does not affect exported projects in debug or release mode.
  var debug/settings/crash_handler/message.editor: String

  ## Whether GDScript call stacks will be tracked in release builds, thus allowing `Engine.capture_script_backtraces` to function.
  var debug/settings/gdscript/always_track_call_stacks: bool

  ## Whether GDScript local variables will be tracked in all builds, including export builds, thus allowing `Engine.capture_script_backtraces` to capture them when enabling its `include_variables` parameter.
  var debug/settings/gdscript/always_track_local_variables: bool

  ## Maximum call stack allowed for debugging GDScript.
  var debug/settings/gdscript/max_call_stack: int

  ## If `true`, enables warnings which can help pinpoint where nodes are being incorrectly updated, which will result in incorrect interpolation and visual glitches.
  var debug/settings/physics_interpolation/enable_warnings: bool

  ## Maximum number of functions per frame allowed when profiling.
  var debug/settings/profiler/max_functions: int

  ## Maximum number of timestamp query elements allowed per frame for visual profiling.
  var debug/settings/profiler/max_timestamp_query_elements: int

  ## Print frames per second to standard output every second.
  var debug/settings/stdout/print_fps: bool

  ## Print GPU profile information to standard output every second. This includes how long each frame takes the GPU to render on average, broken down into different steps of the render pipeline, such as CanvasItems, shadows, glow, etc.
  var debug/settings/stdout/print_gpu_profile: bool

  ## Print more information to standard output when running. It displays information such as memory leaks, which scenes and resources are being loaded, etc. This can also be enabled using the `--verbose` or `-v` [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url], even on an exported project. See also `OS.is_stdout_verbose` and [method @GlobalScope.print_verbose].
  var debug/settings/stdout/verbose_stdout: bool

  ## When set to `true`, produces a warning when the shader exceeds certain device limits. Currently, the only device limit checked is the limit on uniform buffer size. More device limits will be added in the future.
  var debug/shader_language/warnings/device_limit_exceeded: bool

  ## If `true`, enables specific shader warnings (see `debug/shader_language/warnings/*` settings). If `false`, disables all shader warnings.
  var debug/shader_language/warnings/enable: bool

  ## When set to `true`, produces a warning when two floating-point numbers are compared directly with the `==` operator or the `!=` operator.
  var debug/shader_language/warnings/float_comparison: bool

  ## When set to `true`, produces a warning upon encountering certain formatting errors. Currently this only checks for empty statements. More formatting errors may be added over time.
  var debug/shader_language/warnings/formatting_error: bool

  ## When set to `true`, produces a warning when the shader contains `POSITION = vec4(vertex,` as this was very common code written in Godot 4.2 and earlier that was paired with a QuadMesh to produce a full screen post processes pass. With the switch to reversed z in 4.3, this trick no longer works, as it implicitly relied on the `VERTEX.z` being 0.
  var debug/shader_language/warnings/magic_position_write: bool

  ## When set to `true`, warnings are treated as errors.
  var debug/shader_language/warnings/treat_warnings_as_errors: bool

  ## When set to `true`, produces a warning when a constant is never used.
  var debug/shader_language/warnings/unused_constant: bool

  ## When set to `true`, produces a warning when a function is never used.
  var debug/shader_language/warnings/unused_function: bool

  ## When set to `true`, produces a warning when a local variable is never used.
  var debug/shader_language/warnings/unused_local_variable: bool

  ## When set to `true`, produces a warning when a struct is never used.
  var debug/shader_language/warnings/unused_struct: bool

  ## When set to `true`, produces a warning when a uniform is never used.
  var debug/shader_language/warnings/unused_uniform: bool

  ## When set to `true`, produces a warning when a varying is never used.
  var debug/shader_language/warnings/unused_varying: bool

  ## Color of the avoidance agents' radius, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/agents_radius_color: Color

  ## If enabled, displays avoidance agents' radius when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/enable_agents_radius: bool

  ## If enabled, displays avoidance obstacles radius when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/enable_obstacles_radius: bool

  ## If enabled, displays static avoidance obstacles when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/enable_obstacles_static: bool

  ## Color of the avoidance obstacles radius, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/obstacles_radius_color: Color

  ## Color of the static avoidance obstacles edges when their vertices are winded in order to push agents in, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/obstacles_static_edge_pushin_color: Color

  ## Color of the static avoidance obstacles edges when their vertices are winded in order to push agents out, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/obstacles_static_edge_pushout_color: Color

  ## Color of the static avoidance obstacles faces when their vertices are winded in order to push agents in, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/obstacles_static_face_pushin_color: Color

  ## Color of the static avoidance obstacles faces when their vertices are winded in order to push agents out, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/2d/obstacles_static_face_pushout_color: Color

  ## Color of the avoidance agents' radius, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/agents_radius_color: Color

  ## If enabled, displays avoidance agents' radius when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/enable_agents_radius: bool

  ## If enabled, displays avoidance obstacles radius when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/enable_obstacles_radius: bool

  ## If enabled, displays static avoidance obstacles when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/enable_obstacles_static: bool

  ## Color of the avoidance obstacles radius, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/obstacles_radius_color: Color

  ## Color of the static avoidance obstacles edges when their vertices are winded in order to push agents in, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/obstacles_static_edge_pushin_color: Color

  ## Color of the static avoidance obstacles edges when their vertices are winded in order to push agents out, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/obstacles_static_edge_pushout_color: Color

  ## Color of the static avoidance obstacles faces when their vertices are winded in order to push agents in, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/obstacles_static_face_pushin_color: Color

  ## Color of the static avoidance obstacles faces when their vertices are winded in order to push agents out, visible when "Visible Avoidance" is enabled in the Debug menu.
  var debug/shapes/avoidance/3d/obstacles_static_face_pushout_color: Color

  ## Color of the contact points between collision shapes, visible when "Visible Collision Shapes" is enabled in the Debug menu.
  var debug/shapes/collision/contact_color: Color

  ## Sets whether 2D physics will display collision outlines in game when "Visible Collision Shapes" is enabled in the Debug menu.
  var debug/shapes/collision/draw_2d_outlines: bool

  ## Maximum number of contact points between collision shapes to display when "Visible Collision Shapes" is enabled in the Debug menu.
  var debug/shapes/collision/max_contacts_displayed: int

  ## Color of the collision shapes, visible when "Visible Collision Shapes" is enabled in the Debug menu.
  var debug/shapes/collision/shape_color: Color

  ## Color to display enabled navigation agent paths when an agent has debug enabled.
  var debug/shapes/navigation/2d/agent_path_color: Color

  ## Rasterized size (pixel) used to render navigation agent path points when an agent has debug enabled.
  var debug/shapes/navigation/2d/agent_path_point_size: float

  ## Color to display edge connections between navigation regions, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/edge_connection_color: Color

  ## If enabled, displays navigation agent paths when an agent has debug enabled.
  var debug/shapes/navigation/2d/enable_agent_paths: bool

  ## If enabled, displays edge connections between navigation regions when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/enable_edge_connections: bool

  ## If enabled, displays navigation mesh polygon edges when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/enable_edge_lines: bool

  ## If enabled, colorizes each navigation mesh polygon face with a random color when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/enable_geometry_face_random_color: bool

  ## If enabled, displays navigation link connections when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/enable_link_connections: bool

  ## Color to display enabled navigation mesh polygon edges, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/geometry_edge_color: Color

  ## Color to display disabled navigation mesh polygon edges, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/geometry_edge_disabled_color: Color

  ## Color to display enabled navigation mesh polygon faces, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/geometry_face_color: Color

  ## Color to display disabled navigation mesh polygon faces, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/geometry_face_disabled_color: Color

  ## Color to use to display navigation link connections, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/link_connection_color: Color

  ## Color to use to display disabled navigation link connections, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/2d/link_connection_disabled_color: Color

  ## Color to display enabled navigation agent paths when an agent has debug enabled.
  var debug/shapes/navigation/3d/agent_path_color: Color

  ## Rasterized size (pixel) used to render navigation agent path points when an agent has debug enabled.
  var debug/shapes/navigation/3d/agent_path_point_size: float

  ## Color to display edge connections between navigation regions, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/edge_connection_color: Color

  ## If enabled, displays navigation agent paths when an agent has debug enabled.
  var debug/shapes/navigation/3d/enable_agent_paths: bool

  ## If enabled, displays navigation agent paths through geometry when an agent has debug enabled.
  var debug/shapes/navigation/3d/enable_agent_paths_xray: bool

  ## If enabled, displays edge connections between navigation regions when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_edge_connections: bool

  ## If enabled, displays edge connections between navigation regions through geometry when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_edge_connections_xray: bool

  ## If enabled, displays navigation mesh polygon edges when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_edge_lines: bool

  ## If enabled, displays navigation mesh polygon edges through geometry when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_edge_lines_xray: bool

  ## If enabled, colorizes each navigation mesh polygon face with a random color when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_geometry_face_random_color: bool

  ## If enabled, displays navigation link connections when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_link_connections: bool

  ## If enabled, displays navigation link connections through geometry when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/enable_link_connections_xray: bool

  ## Color to display enabled navigation mesh polygon edges, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/geometry_edge_color: Color

  ## Color to display disabled navigation mesh polygon edges, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/geometry_edge_disabled_color: Color

  ## Color to display enabled navigation mesh polygon faces, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/geometry_face_color: Color

  ## Color to display disabled navigation mesh polygon faces, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/geometry_face_disabled_color: Color

  ## Color to use to display navigation link connections, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/link_connection_color: Color

  ## Color to use to display disabled navigation link connections, visible when "Visible Navigation" is enabled in the Debug menu.
  var debug/shapes/navigation/3d/link_connection_disabled_color: Color

  ## Color of the curve path geometry, visible when "Visible Paths" is enabled in the Debug menu.
  var debug/shapes/paths/geometry_color: Color

  ## Line width of the curve path geometry, visible when "Visible Paths" is enabled in the Debug menu.
  var debug/shapes/paths/geometry_width: float

  ## Sets the driver to be used by the display server. This property can not be edited directly, instead, set the driver using the platform-specific overrides.
  var display/display_server/driver: String

  ## Android override for [member display/display_server/driver].
  var display/display_server/driver.android: String

  ## iOS override for [member display/display_server/driver].
  var display/display_server/driver.ios: String

  ## LinuxBSD override for [member display/display_server/driver].
  var display/display_server/driver.linuxbsd: String

  ## MacOS override for [member display/display_server/driver].
  var display/display_server/driver.macos: String

  ## visionOS override for [member display/display_server/driver].
  var display/display_server/driver.visionos: String

  ## Windows override for [member display/display_server/driver].
  var display/display_server/driver.windows: String

  ## Custom image for the mouse cursor (limited to 256×256).
  var display/mouse_cursor/custom_image: String

  ## Hotspot for the custom mouse cursor image.
  var display/mouse_cursor/custom_image_hotspot: Vector2

  ## Position offset for tooltips, relative to the mouse cursor's hotspot.
  var display/mouse_cursor/tooltip_position_offset: Vector2

  ## If `true`, allows HiDPI display on Windows, macOS, Android, iOS and Web. If `false`, the platform's low-DPI fallback will be used on HiDPI displays, which causes the window to be displayed in a blurry or pixelated manner (and can cause various window management bugs). Therefore, it is recommended to make your project scale to [url=$DOCS_URL/tutorials/rendering/multiple_resolutions.html]multiple resolutions[/url] instead of disabling this setting.
  var display/window/dpi/allow_hidpi: bool

  ## If `true`, keeps the screen on (even in case of inactivity), so the screensaver does not take over. Works on desktop and mobile platforms.
  var display/window/energy_saving/keep_screen_on: bool

  ## Enable Swappy for stable frame pacing on Android. Highly recommended.
  var display/window/frame_pacing/android/enable_frame_pacing: bool

  ## Swappy mode to use. The options are:
  var display/window/frame_pacing/android/swappy_mode: int

  ## The default screen orientation to use on mobile devices. See `DisplayServer.ScreenOrientation` for possible values.
  var display/window/handheld/orientation: int

  ## If `true`, HDR output is requested for the main window and the editor. The main window and editor will automatically switch between HDR and SDR if it is moved between screens, screen capabilities change, or system settings are modified. This will internally force `Viewport.use_hdr_2d` to be enabled on the main `Viewport`. All other `SubViewport` of the `Window` must have their `Viewport.use_hdr_2d` property enabled to produce HDR output.
  var display/window/hdr/request_hdr_output: bool

  ## If `true`, iOS devices that support high refresh rate/"ProMotion" will be allowed to render at up to 120 frames per second.
  var display/window/ios/allow_high_refresh_rate: bool

  ## If `true`, the home indicator is hidden automatically. This only affects iOS devices without a physical home button.
  var display/window/ios/hide_home_indicator: bool

  ## If `true`, the status bar is hidden while the app is running.
  var display/window/ios/hide_status_bar: bool

  ## If `true`, it will require two swipes to access iOS UI that uses gestures.
  var display/window/ios/suppress_ui_gesture: bool

  ## If `true`, allows per-pixel transparency for the window background. This affects performance, so leave it on `false` unless you need it. See also [member display/window/size/transparent] and [member rendering/viewport/transparent_background].
  var display/window/per_pixel_transparency/allowed: bool

  ## Forces the main window to be always on top.
  var display/window/size/always_on_top: bool

  ## Forces the main window to be borderless.
  var display/window/size/borderless: bool

  ## If `true`, allows the user to toggle fullscreen mode by pressing the shortcut defined in [member input/ui_toggle_fullscreen] (`kbd`Alt + Enter[/kbd] by default).
  var display/window/size/enable_toggle_fullscreen_shortcut: bool

  ## Main window content is expanded to the full size of the window. Unlike a borderless window, the frame is left intact and can be used to resize the window, and the title bar is transparent, but has minimize/maximize/close buttons.
  var display/window/size/extend_to_title: bool

  ## Main window initial position (in virtual desktop coordinates), this setting is used only if [member display/window/size/initial_position_type] is set to "Absolute" (`0`).
  var display/window/size/initial_position: Vector2i

  ## Main window initial position.
  var display/window/size/initial_position_type: int

  ## Main window initial screen, this setting is used only if [member display/window/size/initial_position_type] is set to "Other Screen Center" (`2`).
  var display/window/size/initial_screen: int

  ## If `true`, the main window's maximize button is disabled.
  var display/window/size/maximize_disabled: bool

  ## If `true`, the main window's minimize button is disabled.
  var display/window/size/minimize_disabled: bool

  ## Main window mode. See `DisplayServer.WindowMode` for possible values and how each mode behaves.
  var display/window/size/mode: int

  ## Main window can't be focused. No-focus window will ignore all input, except mouse clicks.
  var display/window/size/no_focus: bool

  ## If `true`, allows the window to be resizable by default.
  var display/window/size/resizable: bool

  ## If `true`, the main window uses sharp corners by default.
  var display/window/size/sharp_corners: bool

  ## If `true`, enables a window manager hint that the main window background can be transparent. This does not make the background actually transparent. For the background to be transparent, the root viewport must also be made transparent by enabling [member rendering/viewport/transparent_background].
  var display/window/size/transparent: bool

  ## Sets the game's main viewport height. On desktop platforms, this is also the initial window height, represented by an indigo-colored rectangle in the 2D editor. Stretch mode settings also use this as a reference when using the `canvas_items` or `viewport` stretch modes. See also [member display/window/size/viewport_width], [member display/window/size/window_width_override] and [member display/window/size/window_height_override].
  var display/window/size/viewport_height: int

  ## Sets the game's main viewport width. On desktop platforms, this is also the initial window width, represented by an indigo-colored rectangle in the 2D editor. Stretch mode settings also use this as a reference when using the `canvas_items` or `viewport` stretch modes. See also [member display/window/size/viewport_height], [member display/window/size/window_width_override] and [member display/window/size/window_height_override].
  var display/window/size/viewport_width: int

  ## On desktop platforms, overrides the game's initial window height. See also [member display/window/size/window_width_override], [member display/window/size/viewport_width] and [member display/window/size/viewport_height].
  var display/window/size/window_height_override: int

  ## On desktop platforms, overrides the game's initial window width. See also [member display/window/size/window_height_override], [member display/window/size/viewport_width] and [member display/window/size/viewport_height].
  var display/window/size/window_width_override: int

  ## Defines how the aspect ratio of the base size is preserved when stretching to fit the resolution of the window or screen.
  var display/window/stretch/aspect: String

  ## Defines how the base size is stretched to fit the resolution of the window or screen.
  var display/window/stretch/mode: String

  ## The scale factor multiplier to use for 2D elements. This multiplies the final scale factor determined by [member display/window/stretch/mode]. If using the Disabled stretch mode, this scale factor is applied as-is. This can be adjusted to make the UI easier to read on certain displays.
  var display/window/stretch/scale: float

  ## The policy to use to determine the final scale factor for 2D elements. This affects how [member display/window/stretch/scale] is applied, in addition to the automatic scale factor determined by [member display/window/stretch/mode].
  var display/window/stretch/scale_mode: String

  ## If `true`, subwindows are embedded in the main window (this is also called single-window mode). Single-window mode can be faster as it does not need to create a separate window for every popup and tooltip, which can be a slow operation depending on the operating system and rendering method in use.
  var display/window/subwindows/embed_subwindows: bool

  ## Sets the V-Sync mode for the main game window. The editor's own V-Sync mode can be set using [member EditorSettings.interface/editor/display/vsync_mode].
  var display/window/vsync/vsync_mode: int

  ## Name of the .NET assembly. This name is used as the name of the `.csproj` and `.sln` files. By default, it's set to the name of the project ([member application/config/name]) allowing to change it in the future without affecting the .NET assembly.
  var dotnet/project/assembly_name: String

  ## Number of times to attempt assembly reloading after rebuilding .NET assemblies. Effectively also the timeout in seconds to wait for unloading of script assemblies to finish.
  var dotnet/project/assembly_reload_attempts: int

  ## Directory that contains the `.sln` file. By default, the `.sln` files is in the root of the project directory, next to the `project.godot` and `.csproj` files.
  var dotnet/project/solution_directory: String

  ## If `true`, text resource (`tres`) and text scene (`tscn`) files are converted to their corresponding binary format on export. This decreases file sizes and speeds up loading slightly.
  var editor/export/convert_text_resources_to_binary: bool

  ## The maximum width to use when importing textures as an atlas. The value will be rounded to the nearest power of two when used. Use this to prevent imported textures from growing too large in the other direction.
  var editor/import/atlas_max_width: int
  ## Editor import reimport missing imported files for `ProjectSettings`. Defaults to `true`.
  var editor/import/reimport_missing_imported_files: bool

  ## If `true` importing of resources is run on multiple threads.
  var editor/import/use_multiple_threads: bool

  ## Number of bits per audio sample written to the `.avi` file. Only 16 and 32-bit are supported.
  var editor/movie_writer/audio_bit_depth: int

  ## If `true`, requests V-Sync to be disabled when writing a movie (similar to setting [member display/window/vsync/vsync_mode] to Disabled). This can speed up video writing if the hardware is fast enough to render, encode and save the video at a framerate higher than the monitor's refresh rate.
  var editor/movie_writer/disable_vsync: bool

  ## The number of frames per second to record in the video when writing a movie. Simulation speed will adjust to always match the specified framerate, which means the engine will appear to run slower at higher [member editor/movie_writer/fps] values. Certain FPS values will require you to adjust [member editor/movie_writer/mix_rate] to prevent audio from desynchronizing over time.
  var editor/movie_writer/fps: int

  ## The audio mix rate to use in the recorded audio when writing a movie (in Hz). This can be different from [member audio/driver/mix_rate], but this value must be divisible by [member editor/movie_writer/fps] to prevent audio from desynchronizing over time.
  var editor/movie_writer/mix_rate: int

  ## The output path for the movie. The file extension determines the `MovieWriter` that will be used.
  var editor/movie_writer/movie_file: String

  ## The audio encoding quality to use when writing Vorbis audio to a file, between `-0.1` and `1.0` (inclusive). Higher `quality` values result in better-sounding output at the cost of larger file sizes. Even at quality `1.0`, compression remains lossy.
  var editor/movie_writer/ogv/audio_quality: float

  ## The tradeoff between encoding speed and compression efficiency. Speed `1` is the slowest but provides the best compression. Speed `4` is the fastest but provides the worst compression. Video quality is generally not affected significantly by this setting.
  var editor/movie_writer/ogv/encoding_speed: int

  ## Forces keyframes at the specified interval (in frame count). Higher values can improve compression up to a certain level at the expense of higher latency when seeking.
  var editor/movie_writer/ogv/keyframe_interval: int

  ## The speaker mode to use in the recorded audio when writing a movie. See `AudioServer.SpeakerMode` for possible values.
  var editor/movie_writer/speaker_mode: int

  ## The video encoding quality to use when writing a Theora or AVI (MJPEG) video to a file, between `0.0` and `1.0` (inclusive). Higher `quality` values result in better-looking output at the cost of larger file sizes. Recommended `quality` values are between `0.75` and `0.9`. Even at quality `1.0`, compression remains lossy.
  var editor/movie_writer/video_quality: float

  ## The format of the default signal callback name (in the Signal Connection Dialog). The following substitutions are available: `{NodeName}`, `{nodeName}`, `{node_name}`, `{SignalName}`, `{signalName}`, and `{signal_name}`.
  var editor/naming/default_signal_callback_name: String

  ## The format of the default signal callback name when a signal connects to the same node that emits it (in the Signal Connection Dialog). The following substitutions are available: `{NodeName}`, `{nodeName}`, `{node_name}`, `{SignalName}`, `{signalName}`, and `{signal_name}`.
  var editor/naming/default_signal_callback_to_self_name: String

  ## When creating node names automatically, set the type of casing to use in this project. This is mostly an editor setting.
  var editor/naming/node_name_casing: int

  ## What to use to separate node name from number. This is mostly an editor setting.
  var editor/naming/node_name_num_separator: int

  ## When generating scene file names from scene root node, set the type of casing to use in this project. This is mostly an editor setting. Uses the same options as `ScriptLanguage.ScriptNameCasing`.
  var editor/naming/scene_name_casing: int

  ## When generating script file names from the selected node, set the type of casing to use in this project. This is mostly an editor setting. See `ScriptLanguage.ScriptNameCasing` for possible values.
  var editor/naming/script_name_casing: int

  ## The command-line arguments to append to Godot's own command line when running the project. This doesn't affect the editor itself.
  var editor/run/main_run_args: String

  ## Search path for project-specific script templates. Godot will search for script templates both in the editor-specific path and in this project-specific path.
  var editor/script/templates_search_path: String
  ## Editor version control autoload on startup for `ProjectSettings`. Defaults to `false`.
  var editor/version_control/autoload_on_startup: bool
  ## Editor version control plugin name for `ProjectSettings`. Defaults to `""`.
  var editor/version_control/plugin_name: String

  ## If `true`, Blender 3D scene files with the `.blend` extension will be imported by converting them to glTF 2.0.
  var filesystem/import/blender/enabled: bool

  ## Override for [member filesystem/import/blender/enabled] on Android where Blender can't easily be accessed from Godot.
  var filesystem/import/blender/enabled.android: bool

  ## Override for [member filesystem/import/blender/enabled] on the Web where Blender can't easily be accessed from Godot.
  var filesystem/import/blender/enabled.web: bool

  ## If `true`, Autodesk FBX 3D scene files with the `.fbx` extension will be imported by converting them to glTF 2.0.
  var filesystem/import/fbx2gltf/enabled: bool

  ## Override for [member filesystem/import/fbx2gltf/enabled] on Android where FBX2glTF can't easily be accessed from Godot.
  var filesystem/import/fbx2gltf/enabled.android: bool

  ## Override for [member filesystem/import/fbx2gltf/enabled] on the Web where FBX2glTF can't easily be accessed from Godot.
  var filesystem/import/fbx2gltf/enabled.web: bool

  ## Determines what strategy to use when inferring the top/left/right/bottom `Control` to focus if no neighbor is defined.
  var gui/common/auto_focus_strategy: int

  ## Default value for `ScrollContainer.scroll_deadzone`, which will be used for all `ScrollContainer`s unless overridden.
  var gui/common/default_scroll_deadzone: int

  ## The minimum distance the mouse cursor must move while pressed before a drag operation begins in the default viewport. For custom viewports see `Viewport.gui_drag_threshold`.
  var gui/common/drag_threshold: int

  ## Determines whether a `Control` should visually indicate focus when that focus is gained using a mouse or touch input.
  var gui/common/show_focus_state_on_pointer_event: int

  ## If `true`, snaps `Control` node vertices to the nearest pixel to ensure they remain crisp even when the camera moves or zooms.
  var gui/common/snap_controls_to_pixels: bool

  ## How to position the Cancel and OK buttons in the project's `AcceptDialog` windows. Different platforms have different conventions for this, which can be overridden through this setting.
  var gui/common/swap_cancel_ok: int

  ## Maximum undo/redo history size for `TextEdit` fields.
  var gui/common/text_edit_undo_stack_max_size: int

  ## If set to `true`, multichannel signed distance field (MSDF) glyph shapes are scaled using the divisor used before Godot 4.8, which was incorrect and made MSDF text render about 6.67% larger than intended.
  var gui/fonts/compatibility/msdf_legacy_scaling: bool

  ## If set to `true` and [member display/window/stretch/mode] is set to `"canvas_items"`, font and `DPITexture` oversampling is enabled in the main window. Use `Viewport.oversampling` to control oversampling in other viewports and windows.
  var gui/fonts/dynamic_fonts/use_oversampling: bool

  ## Path to a custom `Theme` resource file to use for the project (`.theme` or generic `.tres`/`.res` extension).
  var gui/theme/custom: String

  ## Path to a custom `Font` resource to use as default for all GUI elements of the project.
  var gui/theme/custom_font: String

  ## Font anti-aliasing mode for the default project font. See `FontFile.antialiasing`.
  var gui/theme/default_font_antialiasing: int

  ## If set to `true`, the default font will have mipmaps generated. This prevents text from looking grainy when a `Control` is scaled down, or when a `Label3D` is viewed from a long distance (if `Label3D.texture_filter` is set to a mode that displays mipmaps).
  var gui/theme/default_font_generate_mipmaps: bool

  ## Font hinting mode for the default project font. See `FontFile.hinting`.
  var gui/theme/default_font_hinting: int

  ## If set to `true`, the default font will use multichannel signed distance field (MSDF) for crisp rendering at any size. Since this approach does not rely on rasterizing the font every time its size changes, this allows for resizing the font in real-time without any performance penalty. Text will also not look grainy for `Control`s that are scaled down (or for `Label3D`s viewed from a long distance).
  var gui/theme/default_font_multichannel_signed_distance_field: bool

  ## Font glyph subpixel positioning mode for the default project font. See `FontFile.subpixel_positioning`.
  var gui/theme/default_font_subpixel_positioning: int

  ## The default scale factor for `Control`s, when not overridden by a `Theme`.
  var gui/theme/default_theme_scale: float

  ## LCD subpixel layout used for font anti-aliasing. See `TextServer.FontLCDSubpixelLayout`.
  var gui/theme/lcd_subpixel_layout: int

  ## When `BaseButton.shortcut_feedback` is enabled, this is the time the `BaseButton` will remain highlighted after a shortcut. This duration is not affected by `Engine.time_scale`.
  var gui/timers/button_shortcut_feedback_highlight_time: float

  ## Timer setting for incremental search in `Tree`, `ItemList`, etc. controls (in milliseconds).
  var gui/timers/incremental_search_max_interval_msec: int

  ## Timer for detecting idle in `TextEdit` (in seconds).
  var gui/timers/text_edit_idle_detect_sec: float

  ## Default delay for tooltips (in seconds).
  var gui/timers/tooltip_delay_sec: float

  ## Delay for tooltips in the editor.
  var gui/timers/tooltip_delay_sec.editor_hint: float

  ## Default `InputEventAction` to confirm a focused button, menu or list item, or validate input.
  var input/ui_accept: Dictionary

  ## Default `InputEventAction` to start or end a drag-and-drop operation without using mouse.
  var input/ui_accessibility_drag_and_drop: Dictionary

  ## Default `InputEventAction` to discard a modal or pending input.
  var input/ui_cancel: Dictionary

  ## Default `InputEventAction` to close a dialog window.
  var input/ui_close_dialog: Dictionary

  ## macOS specific override for the shortcut to close a dialog window.
  var input/ui_close_dialog.macos: Dictionary

  ## Default `InputEventAction` to delete a color preset in a `ColorPicker`.
  var input/ui_colorpicker_delete_preset: Dictionary

  ## Default `InputEventAction` to copy a selection to the clipboard.
  var input/ui_copy: Dictionary

  ## Default `InputEventAction` to cut a selection to the clipboard.
  var input/ui_cut: Dictionary

  ## Default `InputEventAction` to move down in the UI.
  var input/ui_down: Dictionary

  ## Default `InputEventAction` to go to the end position of a `Control` (e.g. last item in an `ItemList` or a `Tree`), matching the behavior of `KEY_END` on typical desktop UI systems.
  var input/ui_end: Dictionary

  ## Default `InputEventAction` to delete the selected file in a `FileDialog`.
  var input/ui_filedialog_delete: Dictionary

  ## Default `InputEventAction` to open file filter in a `FileDialog`.
  var input/ui_filedialog_find: Dictionary

  ## Default `InputEventAction` to focus path edit field in a `FileDialog`.
  var input/ui_filedialog_focus_path: Dictionary

  ## macOS specific override for the shortcut to focus path edit field in `FileDialog`.
  var input/ui_filedialog_focus_path.macos: Dictionary

  ## Default `InputEventAction` to refresh the contents of the current directory of a `FileDialog`.
  var input/ui_filedialog_refresh: Dictionary

  ## Default `InputEventAction` to toggle showing hidden files and directories in a `FileDialog`.
  var input/ui_filedialog_show_hidden: Dictionary

  ## Default `InputEventAction` to go up one directory in a `FileDialog`.
  var input/ui_filedialog_up_one_level: Dictionary

  ## Default `InputEventAction` to switch `TextEdit` [member input/ui_text_indent] between moving keyboard focus to the next `Control` in the scene and inputting a `Tab` character.
  var input/ui_focus_mode: Dictionary

  ## Default `InputEventAction` to focus the next `Control` in the scene. The focus behavior can be configured via `Control.focus_next`.
  var input/ui_focus_next: Dictionary

  ## Default `InputEventAction` to focus the previous `Control` in the scene. The focus behavior can be configured via `Control.focus_previous`.
  var input/ui_focus_prev: Dictionary

  ## Default `InputEventAction` to delete a `GraphNode` in a `GraphEdit`.
  var input/ui_graph_delete: Dictionary

  ## macOS specific override for the shortcut to delete a `GraphNode` in a `GraphEdit`.
  var input/ui_graph_delete.macos: Dictionary

  ## Default `InputEventAction` to duplicate a `GraphNode` in a `GraphEdit`.
  var input/ui_graph_duplicate: Dictionary

  ## Default `InputEventAction` to follow a `GraphNode` input port connection.
  var input/ui_graph_follow_left: Dictionary

  ## macOS specific override for the shortcut to follow a `GraphNode` input port connection.
  var input/ui_graph_follow_left.macos: Dictionary

  ## Default `InputEventAction` to follow a `GraphNode` output port connection.
  var input/ui_graph_follow_right: Dictionary

  ## macOS specific override for the shortcut to follow a `GraphNode` output port connection.
  var input/ui_graph_follow_right.macos: Dictionary

  ## Default `InputEventAction` to go to the start position of a `Control` (e.g. first item in an `ItemList` or a `Tree`), matching the behavior of `KEY_HOME` on typical desktop UI systems.
  var input/ui_home: Dictionary

  ## Default `InputEventAction` to move left in the UI.
  var input/ui_left: Dictionary

  ## Default `InputEventAction` to open a context menu in a text field.
  var input/ui_menu: Dictionary

  ## Default `InputEventAction` to go down a page in a `Control` (e.g. in an `ItemList` or a `Tree`), matching the behavior of `KEY_PAGEDOWN` on typical desktop UI systems.
  var input/ui_page_down: Dictionary

  ## Default `InputEventAction` to go up a page in a `Control` (e.g. in an `ItemList` or a `Tree`), matching the behavior of `KEY_PAGEUP` on typical desktop UI systems.
  var input/ui_page_up: Dictionary

  ## Default `InputEventAction` to paste from the clipboard.
  var input/ui_paste: Dictionary

  ## Default `InputEventAction` to redo an undone action.
  var input/ui_redo: Dictionary

  ## Default `InputEventAction` to move right in the UI.
  var input/ui_right: Dictionary

  ## Default `InputEventAction` to select an item in a `Control` (e.g. in an `ItemList` or a `Tree`).
  var input/ui_select: Dictionary

  ## Default `InputEventAction` to swap input direction, i.e. change between left-to-right to right-to-left modes. Affects text-editing controls (`LineEdit`, `TextEdit`).
  var input/ui_swap_input_direction: Dictionary

  ## If a selection is currently active with the last caret in text fields, searches for the next occurrence of the selection, adds a caret and selects the next occurrence.
  var input/ui_text_add_selection_for_next_occurrence: Dictionary

  ## Default `InputEventAction` to delete the character before the text cursor.
  var input/ui_text_backspace: Dictionary

  ## Default `InputEventAction` to delete all text before the text cursor.
  var input/ui_text_backspace_all_to_left: Dictionary

  ## macOS specific override for the shortcut to delete all text before the text cursor.
  var input/ui_text_backspace_all_to_left.macos: Dictionary

  ## Default `InputEventAction` to delete all characters before the cursor up until a whitespace or punctuation character.
  var input/ui_text_backspace_word: Dictionary

  ## macOS specific override for the shortcut to delete a word.
  var input/ui_text_backspace_word.macos: Dictionary

  ## Default `InputEventAction` to add an additional caret above every caret of a text.
  var input/ui_text_caret_add_above: Dictionary

  ## macOS specific override for the shortcut to add a caret above every caret.
  var input/ui_text_caret_add_above.macos: Dictionary

  ## Default `InputEventAction` to add an additional caret below every caret of a text.
  var input/ui_text_caret_add_below: Dictionary

  ## macOS specific override for the shortcut to add a caret below every caret.
  var input/ui_text_caret_add_below.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor to the end of the text.
  var input/ui_text_caret_document_end: Dictionary

  ## macOS specific override for the shortcut to move the text cursor to the end of the text.
  var input/ui_text_caret_document_end.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor to the start of the text.
  var input/ui_text_caret_document_start: Dictionary

  ## macOS specific override for the shortcut to move the text cursor to the start of the text.
  var input/ui_text_caret_document_start.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor down.
  var input/ui_text_caret_down: Dictionary

  ## Default `InputEventAction` to move the text cursor left.
  var input/ui_text_caret_left: Dictionary

  ## Default `InputEventAction` to move the text cursor to the end of the line.
  var input/ui_text_caret_line_end: Dictionary

  ## macOS specific override for the shortcut to move the text cursor to the end of the line.
  var input/ui_text_caret_line_end.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor to the start of the line.
  var input/ui_text_caret_line_start: Dictionary

  ## macOS specific override for the shortcut to move the text cursor to the start of the line.
  var input/ui_text_caret_line_start.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor down one page.
  var input/ui_text_caret_page_down: Dictionary

  ## Default `InputEventAction` to move the text cursor up one page.
  var input/ui_text_caret_page_up: Dictionary

  ## Default `InputEventAction` to move the text cursor right.
  var input/ui_text_caret_right: Dictionary

  ## Default `InputEventAction` to move the text cursor up.
  var input/ui_text_caret_up: Dictionary

  ## Default `InputEventAction` to move the text cursor left to the next whitespace or punctuation.
  var input/ui_text_caret_word_left: Dictionary

  ## macOS specific override for the shortcut to move the text cursor back one word.
  var input/ui_text_caret_word_left.macos: Dictionary

  ## Default `InputEventAction` to move the text cursor right to the next whitespace or punctuation.
  var input/ui_text_caret_word_right: Dictionary

  ## macOS specific override for the shortcut to move the text cursor forward one word.
  var input/ui_text_caret_word_right.macos: Dictionary

  ## If there's only one caret active and with a selection, clears the selection.
  var input/ui_text_clear_carets_and_selection: Dictionary

  ## Default `InputEventAction` to accept an autocompletion hint.
  var input/ui_text_completion_accept: Dictionary

  ## Default `InputEventAction` to request autocompletion.
  var input/ui_text_completion_query: Dictionary

  ## Default `InputEventAction` to accept an autocompletion hint, replacing existing text.
  var input/ui_text_completion_replace: Dictionary

  ## Default `InputEventAction` to unindent text.
  var input/ui_text_dedent: Dictionary

  ## Default `InputEventAction` to delete the character after the text cursor.
  var input/ui_text_delete: Dictionary

  ## Default `InputEventAction` to delete all text after the text cursor.
  var input/ui_text_delete_all_to_right: Dictionary

  ## macOS specific override for the shortcut to delete all text after the text cursor.
  var input/ui_text_delete_all_to_right.macos: Dictionary

  ## Default `InputEventAction` to delete all characters after the cursor up until a whitespace or punctuation character.
  var input/ui_text_delete_word: Dictionary

  ## macOS specific override for the shortcut to delete a word after the text cursor.
  var input/ui_text_delete_word.macos: Dictionary

  ## Default `InputEventAction` to indent the current line.
  var input/ui_text_indent: Dictionary

  ## Default `InputEventAction` to insert a new line at the position of the text cursor.
  var input/ui_text_newline: Dictionary

  ## Default `InputEventAction` to insert a new line before the current one.
  var input/ui_text_newline_above: Dictionary

  ## Default `InputEventAction` to insert a new line after the current one.
  var input/ui_text_newline_blank: Dictionary

  ## Default `InputEventAction` to scroll down one line of text.
  var input/ui_text_scroll_down: Dictionary

  ## macOS specific override for the shortcut to scroll down one line.
  var input/ui_text_scroll_down.macos: Dictionary

  ## Default `InputEventAction` to scroll up one line of text.
  var input/ui_text_scroll_up: Dictionary

  ## macOS specific override for the shortcut to scroll up one line.
  var input/ui_text_scroll_up.macos: Dictionary

  ## Default `InputEventAction` to select all text.
  var input/ui_text_select_all: Dictionary

  ## If no selection is currently active, selects the word currently under the caret in text fields. If a selection is currently active, deselects the current selection.
  var input/ui_text_select_word_under_caret: Dictionary

  ## macOS specific override for the shortcut to select the word currently under the caret.
  var input/ui_text_select_word_under_caret.macos: Dictionary

  ## If no selection is currently active with the last caret in text fields, searches for the next occurrence of the word currently under the caret and moves the caret to the next occurrence. The action can be performed sequentially for other occurrences of the word under the last caret.
  var input/ui_text_skip_selection_for_next_occurrence: Dictionary

  ## Default `InputEventAction` to submit a text field.
  var input/ui_text_submit: Dictionary

  ## Default `InputEventAction` to toggle insert mode in a text field. While in insert mode, inserting new text overrides the character after the cursor, unless the next character is a new line.
  var input/ui_text_toggle_insert_mode: Dictionary

  ## Default `InputEventAction` to toggle fullscreen mode on the main window. This input action is only effective if [member display/window/size/enable_toggle_fullscreen_shortcut] is `true`. Game embedding currently does not make use of this shortcut, as it does not support fullscreen mode.
  var input/ui_toggle_fullscreen: Dictionary

  ## macOS specific override for the shortcut to toggle fullscreen mode on the main window.
  var input/ui_toggle_fullscreen.macos: Dictionary

  ## Default `InputEventAction` to undo the most recent action.
  var input/ui_undo: Dictionary

  ## Default `InputEventAction` to start Unicode character hexadecimal code input in a text field.
  var input/ui_unicode_start: Dictionary

  ## Default `InputEventAction` to move up in the UI.
  var input/ui_up: Dictionary

  ## If `true`, key/touch/joystick events will be flushed just before every idle and physics frame.
  var input_devices/buffering/agile_event_flushing: bool

  ## If `true`, `Input.is_action_just_pressed` and `Input.is_action_just_released` will only return `true` if the action is still in the respective state, i.e. an action that is pressed and released on the same frame will be missed.
  var input_devices/compatibility/legacy_just_pressed_behavior: bool

  ## If `true`, disables bulk processing of raw input, enable it if you want to process `WM_INPUT` messages directly. Enabling this setting will significantly decrease performance with high polling rate devices.
  var input_devices/compatibility/windows/disable_raw_event_bulk_processing: bool

  ## If `true`, joypad input (including motion sensors) and LED light changes will be ignored and joypad vibration will be stopped when the application is not focused.
  var input_devices/joypads/ignore_joypad_on_unfocused_application: bool

  ## Specifies the tablet driver to use. If left empty, the default driver will be used.
  var input_devices/pen_tablet/driver: String

  ## Override for [member input_devices/pen_tablet/driver] on Windows. Supported values are:
  var input_devices/pen_tablet/driver.windows: String

  ## If `true`, disables the scroll deadzone on Android, allowing even very small scroll movements to be registered. This may increase scroll sensitivity but can also lead to unintended scrolling from slight finger movements.
  var input_devices/pointing/android/disable_scroll_deadzone: bool

  ## If `true`, long press events on an Android touchscreen are transformed into right click events.
  var input_devices/pointing/android/enable_long_press_as_right_click: bool

  ## If `true`, multi-touch pan and scale gestures are enabled on Android devices.
  var input_devices/pointing/android/enable_pan_and_scale_gestures: bool

  ## If `true`, system volume changes are disabled when the buttons are used within the app.
  var input_devices/pointing/android/override_volume_buttons: bool

  ## On Wear OS devices, defines which axis of the mouse wheel rotary input is mapped to. This rotary input is usually performed by rotating the physical or virtual (touch-based) bezel on a smartwatch.
  var input_devices/pointing/android/rotary_input_scroll_axis: int

  ## If `true`, sends mouse input events when tapping or swiping on the touchscreen.
  var input_devices/pointing/emulate_mouse_from_touch: bool

  ## If `true`, sends touch input events when clicking or dragging the mouse.
  var input_devices/pointing/emulate_touch_from_mouse: bool

  ## If `true`, the accelerometer sensor is enabled and `Input.get_accelerometer` returns valid data.
  var input_devices/sensors/enable_accelerometer: bool

  ## If `true`, the device orientation sensor is enabled and `Input.get_device_orientation` returns valid data. This uses hardware-level sensor fusion (rotation vector on Android, `CMDeviceMotion.attitude` on iOS) to provide a stable device orientation quaternion without drift.
  var input_devices/sensors/enable_device_orientation: bool

  ## If `true`, the gravity sensor is enabled and `Input.get_gravity` returns valid data.
  var input_devices/sensors/enable_gravity: bool

  ## If `true`, the gyroscope sensor is enabled and `Input.get_gyroscope` returns valid data.
  var input_devices/sensors/enable_gyroscope: bool

  ## If `true`, the magnetometer sensor is enabled and `Input.get_magnetometer` returns valid data.
  var input_devices/sensors/enable_magnetometer: bool

  ## The locale to fall back to if a translation isn't available in a given language. If left empty, `en` (English) will be used.
  var internationalization/locale/fallback: String

  ## If `true`, text server break iteration rule sets, dictionaries and other optional data are included in the exported project.
  var internationalization/locale/include_text_server_data: bool

  ## Default strictness of line-breaking rules. Can be overridden by adding `@lb={auto,loose,normal,strict}` to the language code.
  var internationalization/locale/line_breaking_strictness: int

  ## If non-empty, this locale will be used instead of the automatically detected system locale.
  var internationalization/locale/test: String

  ## Double vowels in strings during pseudolocalization to simulate the lengthening of text due to localization.
  var internationalization/pseudolocalization/double_vowels: bool

  ## The expansion ratio to use during pseudolocalization. A value of `0.3` is sufficient for most practical purposes, and will increase the length of each string by 30%.
  var internationalization/pseudolocalization/expansion_ratio: float

  ## If `true`, emulate bidirectional (right-to-left) text when pseudolocalization is enabled. This can be used to spot issues with RTL layout and UI mirroring that will crop up if the project is localized to RTL languages such as Arabic or Hebrew. See also [member internationalization/rendering/force_right_to_left_layout_direction].
  var internationalization/pseudolocalization/fake_bidi: bool

  ## Replace all characters in the string with `*`. Useful for finding non-localizable strings.
  var internationalization/pseudolocalization/override: bool

  ## Prefix that will be prepended to the pseudolocalized string.
  var internationalization/pseudolocalization/prefix: String

  ## Replace all characters with their accented variants during pseudolocalization.
  var internationalization/pseudolocalization/replace_with_accents: bool

  ## Skip placeholders for string formatting like `%s` or `%f` during pseudolocalization. Useful to identify strings which need additional control characters to display correctly.
  var internationalization/pseudolocalization/skip_placeholders: bool

  ## Suffix that will be appended to the pseudolocalized string.
  var internationalization/pseudolocalization/suffix: String

  ## If `true`, enables pseudolocalization for the project. This can be used to spot untranslatable strings or layout issues that may occur once the project is localized to languages that have longer strings than the source language.
  var internationalization/pseudolocalization/use_pseudolocalization: bool

  ## Force layout direction and text writing direction to RTL for all controls, even if the current locale is intended to use a left-to-right layout and text writing direction. This should be enabled for testing purposes only. See also [member internationalization/pseudolocalization/fake_bidi].
  var internationalization/rendering/force_right_to_left_layout_direction: bool

  ## If `true`, root node will use `Node.AUTO_TRANSLATE_MODE_ALWAYS`, otherwise `Node.AUTO_TRANSLATE_MODE_DISABLED` will be used.
  var internationalization/rendering/root_node_auto_translate: bool

  ## Root node default layout direction.
  var internationalization/rendering/root_node_layout_direction: int

  ## Specifies the `TextServer` to use. If left empty, the default will be used.
  var internationalization/rendering/text_driver: String

  ## Optional name for the 2D navigation layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/2d_navigation/layer_1: String

  ## Optional name for the 2D navigation layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/2d_navigation/layer_2: String

  ## Optional name for the 2D navigation layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/2d_navigation/layer_3: String

  ## Optional name for the 2D navigation layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/2d_navigation/layer_4: String

  ## Optional name for the 2D navigation layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/2d_navigation/layer_5: String

  ## Optional name for the 2D navigation layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/2d_navigation/layer_6: String

  ## Optional name for the 2D navigation layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/2d_navigation/layer_7: String

  ## Optional name for the 2D navigation layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/2d_navigation/layer_8: String

  ## Optional name for the 2D navigation layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/2d_navigation/layer_9: String

  ## Optional name for the 2D navigation layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/2d_navigation/layer_10: String

  ## Optional name for the 2D navigation layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/2d_navigation/layer_11: String

  ## Optional name for the 2D navigation layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/2d_navigation/layer_12: String

  ## Optional name for the 2D navigation layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/2d_navigation/layer_13: String

  ## Optional name for the 2D navigation layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/2d_navigation/layer_14: String

  ## Optional name for the 2D navigation layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/2d_navigation/layer_15: String

  ## Optional name for the 2D navigation layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/2d_navigation/layer_16: String

  ## Optional name for the 2D navigation layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/2d_navigation/layer_17: String

  ## Optional name for the 2D navigation layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/2d_navigation/layer_18: String

  ## Optional name for the 2D navigation layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/2d_navigation/layer_19: String

  ## Optional name for the 2D navigation layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/2d_navigation/layer_20: String

  ## Optional name for the 2D navigation layer 21. If left empty, the layer will display as "Layer 21".
  var layer_names/2d_navigation/layer_21: String

  ## Optional name for the 2D navigation layer 22. If left empty, the layer will display as "Layer 22".
  var layer_names/2d_navigation/layer_22: String

  ## Optional name for the 2D navigation layer 23. If left empty, the layer will display as "Layer 23".
  var layer_names/2d_navigation/layer_23: String

  ## Optional name for the 2D navigation layer 24. If left empty, the layer will display as "Layer 24".
  var layer_names/2d_navigation/layer_24: String

  ## Optional name for the 2D navigation layer 25. If left empty, the layer will display as "Layer 25".
  var layer_names/2d_navigation/layer_25: String

  ## Optional name for the 2D navigation layer 26. If left empty, the layer will display as "Layer 26".
  var layer_names/2d_navigation/layer_26: String

  ## Optional name for the 2D navigation layer 27. If left empty, the layer will display as "Layer 27".
  var layer_names/2d_navigation/layer_27: String

  ## Optional name for the 2D navigation layer 28. If left empty, the layer will display as "Layer 28".
  var layer_names/2d_navigation/layer_28: String

  ## Optional name for the 2D navigation layer 29. If left empty, the layer will display as "Layer 29".
  var layer_names/2d_navigation/layer_29: String

  ## Optional name for the 2D navigation layer 30. If left empty, the layer will display as "Layer 30".
  var layer_names/2d_navigation/layer_30: String

  ## Optional name for the 2D navigation layer 31. If left empty, the layer will display as "Layer 31".
  var layer_names/2d_navigation/layer_31: String

  ## Optional name for the 2D navigation layer 32. If left empty, the layer will display as "Layer 32".
  var layer_names/2d_navigation/layer_32: String

  ## Optional name for the 2D physics layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/2d_physics/layer_1: String

  ## Optional name for the 2D physics layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/2d_physics/layer_2: String

  ## Optional name for the 2D physics layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/2d_physics/layer_3: String

  ## Optional name for the 2D physics layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/2d_physics/layer_4: String

  ## Optional name for the 2D physics layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/2d_physics/layer_5: String

  ## Optional name for the 2D physics layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/2d_physics/layer_6: String

  ## Optional name for the 2D physics layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/2d_physics/layer_7: String

  ## Optional name for the 2D physics layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/2d_physics/layer_8: String

  ## Optional name for the 2D physics layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/2d_physics/layer_9: String

  ## Optional name for the 2D physics layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/2d_physics/layer_10: String

  ## Optional name for the 2D physics layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/2d_physics/layer_11: String

  ## Optional name for the 2D physics layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/2d_physics/layer_12: String

  ## Optional name for the 2D physics layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/2d_physics/layer_13: String

  ## Optional name for the 2D physics layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/2d_physics/layer_14: String

  ## Optional name for the 2D physics layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/2d_physics/layer_15: String

  ## Optional name for the 2D physics layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/2d_physics/layer_16: String

  ## Optional name for the 2D physics layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/2d_physics/layer_17: String

  ## Optional name for the 2D physics layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/2d_physics/layer_18: String

  ## Optional name for the 2D physics layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/2d_physics/layer_19: String

  ## Optional name for the 2D physics layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/2d_physics/layer_20: String

  ## Optional name for the 2D physics layer 21. If left empty, the layer will display as "Layer 21".
  var layer_names/2d_physics/layer_21: String

  ## Optional name for the 2D physics layer 22. If left empty, the layer will display as "Layer 22".
  var layer_names/2d_physics/layer_22: String

  ## Optional name for the 2D physics layer 23. If left empty, the layer will display as "Layer 23".
  var layer_names/2d_physics/layer_23: String

  ## Optional name for the 2D physics layer 24. If left empty, the layer will display as "Layer 24".
  var layer_names/2d_physics/layer_24: String

  ## Optional name for the 2D physics layer 25. If left empty, the layer will display as "Layer 25".
  var layer_names/2d_physics/layer_25: String

  ## Optional name for the 2D physics layer 26. If left empty, the layer will display as "Layer 26".
  var layer_names/2d_physics/layer_26: String

  ## Optional name for the 2D physics layer 27. If left empty, the layer will display as "Layer 27".
  var layer_names/2d_physics/layer_27: String

  ## Optional name for the 2D physics layer 28. If left empty, the layer will display as "Layer 28".
  var layer_names/2d_physics/layer_28: String

  ## Optional name for the 2D physics layer 29. If left empty, the layer will display as "Layer 29".
  var layer_names/2d_physics/layer_29: String

  ## Optional name for the 2D physics layer 30. If left empty, the layer will display as "Layer 30".
  var layer_names/2d_physics/layer_30: String

  ## Optional name for the 2D physics layer 31. If left empty, the layer will display as "Layer 31".
  var layer_names/2d_physics/layer_31: String

  ## Optional name for the 2D physics layer 32. If left empty, the layer will display as "Layer 32".
  var layer_names/2d_physics/layer_32: String

  ## Optional name for the 2D render layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/2d_render/layer_1: String

  ## Optional name for the 2D render layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/2d_render/layer_2: String

  ## Optional name for the 2D render layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/2d_render/layer_3: String

  ## Optional name for the 2D render layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/2d_render/layer_4: String

  ## Optional name for the 2D render layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/2d_render/layer_5: String

  ## Optional name for the 2D render layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/2d_render/layer_6: String

  ## Optional name for the 2D render layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/2d_render/layer_7: String

  ## Optional name for the 2D render layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/2d_render/layer_8: String

  ## Optional name for the 2D render layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/2d_render/layer_9: String

  ## Optional name for the 2D render layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/2d_render/layer_10: String

  ## Optional name for the 2D render layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/2d_render/layer_11: String

  ## Optional name for the 2D render layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/2d_render/layer_12: String

  ## Optional name for the 2D render layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/2d_render/layer_13: String

  ## Optional name for the 2D render layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/2d_render/layer_14: String

  ## Optional name for the 2D render layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/2d_render/layer_15: String

  ## Optional name for the 2D render layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/2d_render/layer_16: String

  ## Optional name for the 2D render layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/2d_render/layer_17: String

  ## Optional name for the 2D render layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/2d_render/layer_18: String

  ## Optional name for the 2D render layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/2d_render/layer_19: String

  ## Optional name for the 2D render layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/2d_render/layer_20: String

  ## Optional name for the 3D navigation layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/3d_navigation/layer_1: String

  ## Optional name for the 3D navigation layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/3d_navigation/layer_2: String

  ## Optional name for the 3D navigation layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/3d_navigation/layer_3: String

  ## Optional name for the 3D navigation layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/3d_navigation/layer_4: String

  ## Optional name for the 3D navigation layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/3d_navigation/layer_5: String

  ## Optional name for the 3D navigation layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/3d_navigation/layer_6: String

  ## Optional name for the 3D navigation layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/3d_navigation/layer_7: String

  ## Optional name for the 3D navigation layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/3d_navigation/layer_8: String

  ## Optional name for the 3D navigation layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/3d_navigation/layer_9: String

  ## Optional name for the 3D navigation layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/3d_navigation/layer_10: String

  ## Optional name for the 3D navigation layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/3d_navigation/layer_11: String

  ## Optional name for the 3D navigation layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/3d_navigation/layer_12: String

  ## Optional name for the 3D navigation layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/3d_navigation/layer_13: String

  ## Optional name for the 3D navigation layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/3d_navigation/layer_14: String

  ## Optional name for the 3D navigation layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/3d_navigation/layer_15: String

  ## Optional name for the 3D navigation layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/3d_navigation/layer_16: String

  ## Optional name for the 3D navigation layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/3d_navigation/layer_17: String

  ## Optional name for the 3D navigation layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/3d_navigation/layer_18: String

  ## Optional name for the 3D navigation layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/3d_navigation/layer_19: String

  ## Optional name for the 3D navigation layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/3d_navigation/layer_20: String

  ## Optional name for the 3D navigation layer 21. If left empty, the layer will display as "Layer 21".
  var layer_names/3d_navigation/layer_21: String

  ## Optional name for the 3D navigation layer 22. If left empty, the layer will display as "Layer 22".
  var layer_names/3d_navigation/layer_22: String

  ## Optional name for the 3D navigation layer 23. If left empty, the layer will display as "Layer 23".
  var layer_names/3d_navigation/layer_23: String

  ## Optional name for the 3D navigation layer 24. If left empty, the layer will display as "Layer 24".
  var layer_names/3d_navigation/layer_24: String

  ## Optional name for the 3D navigation layer 25. If left empty, the layer will display as "Layer 25".
  var layer_names/3d_navigation/layer_25: String

  ## Optional name for the 3D navigation layer 26. If left empty, the layer will display as "Layer 26".
  var layer_names/3d_navigation/layer_26: String

  ## Optional name for the 3D navigation layer 27. If left empty, the layer will display as "Layer 27".
  var layer_names/3d_navigation/layer_27: String

  ## Optional name for the 3D navigation layer 28. If left empty, the layer will display as "Layer 28".
  var layer_names/3d_navigation/layer_28: String

  ## Optional name for the 3D navigation layer 29. If left empty, the layer will display as "Layer 29".
  var layer_names/3d_navigation/layer_29: String

  ## Optional name for the 3D navigation layer 30. If left empty, the layer will display as "Layer 30".
  var layer_names/3d_navigation/layer_30: String

  ## Optional name for the 3D navigation layer 31. If left empty, the layer will display as "Layer 31".
  var layer_names/3d_navigation/layer_31: String

  ## Optional name for the 3D navigation layer 32. If left empty, the layer will display as "Layer 32".
  var layer_names/3d_navigation/layer_32: String

  ## Optional name for the 3D physics layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/3d_physics/layer_1: String

  ## Optional name for the 3D physics layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/3d_physics/layer_2: String

  ## Optional name for the 3D physics layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/3d_physics/layer_3: String

  ## Optional name for the 3D physics layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/3d_physics/layer_4: String

  ## Optional name for the 3D physics layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/3d_physics/layer_5: String

  ## Optional name for the 3D physics layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/3d_physics/layer_6: String

  ## Optional name for the 3D physics layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/3d_physics/layer_7: String

  ## Optional name for the 3D physics layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/3d_physics/layer_8: String

  ## Optional name for the 3D physics layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/3d_physics/layer_9: String

  ## Optional name for the 3D physics layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/3d_physics/layer_10: String

  ## Optional name for the 3D physics layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/3d_physics/layer_11: String

  ## Optional name for the 3D physics layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/3d_physics/layer_12: String

  ## Optional name for the 3D physics layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/3d_physics/layer_13: String

  ## Optional name for the 3D physics layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/3d_physics/layer_14: String

  ## Optional name for the 3D physics layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/3d_physics/layer_15: String

  ## Optional name for the 3D physics layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/3d_physics/layer_16: String

  ## Optional name for the 3D physics layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/3d_physics/layer_17: String

  ## Optional name for the 3D physics layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/3d_physics/layer_18: String

  ## Optional name for the 3D physics layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/3d_physics/layer_19: String

  ## Optional name for the 3D physics layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/3d_physics/layer_20: String

  ## Optional name for the 3D physics layer 21. If left empty, the layer will display as "Layer 21".
  var layer_names/3d_physics/layer_21: String

  ## Optional name for the 3D physics layer 22. If left empty, the layer will display as "Layer 22".
  var layer_names/3d_physics/layer_22: String

  ## Optional name for the 3D physics layer 23. If left empty, the layer will display as "Layer 23".
  var layer_names/3d_physics/layer_23: String

  ## Optional name for the 3D physics layer 24. If left empty, the layer will display as "Layer 24".
  var layer_names/3d_physics/layer_24: String

  ## Optional name for the 3D physics layer 25. If left empty, the layer will display as "Layer 25".
  var layer_names/3d_physics/layer_25: String

  ## Optional name for the 3D physics layer 26. If left empty, the layer will display as "Layer 26".
  var layer_names/3d_physics/layer_26: String

  ## Optional name for the 3D physics layer 27. If left empty, the layer will display as "Layer 27".
  var layer_names/3d_physics/layer_27: String

  ## Optional name for the 3D physics layer 28. If left empty, the layer will display as "Layer 28".
  var layer_names/3d_physics/layer_28: String

  ## Optional name for the 3D physics layer 29. If left empty, the layer will display as "Layer 29".
  var layer_names/3d_physics/layer_29: String

  ## Optional name for the 3D physics layer 30. If left empty, the layer will display as "Layer 30".
  var layer_names/3d_physics/layer_30: String

  ## Optional name for the 3D physics layer 31. If left empty, the layer will display as "Layer 31".
  var layer_names/3d_physics/layer_31: String

  ## Optional name for the 3D physics layer 32. If left empty, the layer will display as "Layer 32".
  var layer_names/3d_physics/layer_32: String

  ## Optional name for the 3D render layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/3d_render/layer_1: String

  ## Optional name for the 3D render layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/3d_render/layer_2: String

  ## Optional name for the 3D render layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/3d_render/layer_3: String

  ## Optional name for the 3D render layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/3d_render/layer_4: String

  ## Optional name for the 3D render layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/3d_render/layer_5: String

  ## Optional name for the 3D render layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/3d_render/layer_6: String

  ## Optional name for the 3D render layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/3d_render/layer_7: String

  ## Optional name for the 3D render layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/3d_render/layer_8: String

  ## Optional name for the 3D render layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/3d_render/layer_9: String

  ## Optional name for the 3D render layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/3d_render/layer_10: String

  ## Optional name for the 3D render layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/3d_render/layer_11: String

  ## Optional name for the 3D render layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/3d_render/layer_12: String

  ## Optional name for the 3D render layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/3d_render/layer_13: String

  ## Optional name for the 3D render layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/3d_render/layer_14: String

  ## Optional name for the 3D render layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/3d_render/layer_15: String

  ## Optional name for the 3D render layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/3d_render/layer_16: String

  ## Optional name for the 3D render layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/3d_render/layer_17: String

  ## Optional name for the 3D render layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/3d_render/layer_18: String

  ## Optional name for the 3D render layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/3d_render/layer_19: String

  ## Optional name for the 3D render layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/3d_render/layer_20: String

  ## Optional name for the navigation avoidance layer 1. If left empty, the layer will display as "Layer 1".
  var layer_names/avoidance/layer_1: String

  ## Optional name for the navigation avoidance layer 2. If left empty, the layer will display as "Layer 2".
  var layer_names/avoidance/layer_2: String

  ## Optional name for the navigation avoidance layer 3. If left empty, the layer will display as "Layer 3".
  var layer_names/avoidance/layer_3: String

  ## Optional name for the navigation avoidance layer 4. If left empty, the layer will display as "Layer 4".
  var layer_names/avoidance/layer_4: String

  ## Optional name for the navigation avoidance layer 5. If left empty, the layer will display as "Layer 5".
  var layer_names/avoidance/layer_5: String

  ## Optional name for the navigation avoidance layer 6. If left empty, the layer will display as "Layer 6".
  var layer_names/avoidance/layer_6: String

  ## Optional name for the navigation avoidance layer 7. If left empty, the layer will display as "Layer 7".
  var layer_names/avoidance/layer_7: String

  ## Optional name for the navigation avoidance layer 8. If left empty, the layer will display as "Layer 8".
  var layer_names/avoidance/layer_8: String

  ## Optional name for the navigation avoidance layer 9. If left empty, the layer will display as "Layer 9".
  var layer_names/avoidance/layer_9: String

  ## Optional name for the navigation avoidance layer 10. If left empty, the layer will display as "Layer 10".
  var layer_names/avoidance/layer_10: String

  ## Optional name for the navigation avoidance layer 11. If left empty, the layer will display as "Layer 11".
  var layer_names/avoidance/layer_11: String

  ## Optional name for the navigation avoidance layer 12. If left empty, the layer will display as "Layer 12".
  var layer_names/avoidance/layer_12: String

  ## Optional name for the navigation avoidance layer 13. If left empty, the layer will display as "Layer 13".
  var layer_names/avoidance/layer_13: String

  ## Optional name for the navigation avoidance layer 14. If left empty, the layer will display as "Layer 14".
  var layer_names/avoidance/layer_14: String

  ## Optional name for the navigation avoidance layer 15. If left empty, the layer will display as "Layer 15".
  var layer_names/avoidance/layer_15: String

  ## Optional name for the navigation avoidance layer 16. If left empty, the layer will display as "Layer 16".
  var layer_names/avoidance/layer_16: String

  ## Optional name for the navigation avoidance layer 17. If left empty, the layer will display as "Layer 17".
  var layer_names/avoidance/layer_17: String

  ## Optional name for the navigation avoidance layer 18. If left empty, the layer will display as "Layer 18".
  var layer_names/avoidance/layer_18: String

  ## Optional name for the navigation avoidance layer 19. If left empty, the layer will display as "Layer 19".
  var layer_names/avoidance/layer_19: String

  ## Optional name for the navigation avoidance layer 20. If left empty, the layer will display as "Layer 20".
  var layer_names/avoidance/layer_20: String

  ## Optional name for the navigation avoidance layer 21. If left empty, the layer will display as "Layer 21".
  var layer_names/avoidance/layer_21: String

  ## Optional name for the navigation avoidance layer 22. If left empty, the layer will display as "Layer 22".
  var layer_names/avoidance/layer_22: String

  ## Optional name for the navigation avoidance layer 23. If left empty, the layer will display as "Layer 23".
  var layer_names/avoidance/layer_23: String

  ## Optional name for the navigation avoidance layer 24. If left empty, the layer will display as "Layer 24".
  var layer_names/avoidance/layer_24: String

  ## Optional name for the navigation avoidance layer 25. If left empty, the layer will display as "Layer 25".
  var layer_names/avoidance/layer_25: String

  ## Optional name for the navigation avoidance layer 26. If left empty, the layer will display as "Layer 26".
  var layer_names/avoidance/layer_26: String

  ## Optional name for the navigation avoidance layer 27. If left empty, the layer will display as "Layer 27".
  var layer_names/avoidance/layer_27: String

  ## Optional name for the navigation avoidance layer 28. If left empty, the layer will display as "Layer 28".
  var layer_names/avoidance/layer_28: String

  ## Optional name for the navigation avoidance layer 29. If left empty, the layer will display as "Layer 29".
  var layer_names/avoidance/layer_29: String

  ## Optional name for the navigation avoidance layer 30. If left empty, the layer will display as "Layer 30".
  var layer_names/avoidance/layer_30: String

  ## Optional name for the navigation avoidance layer 31. If left empty, the layer will display as "Layer 31".
  var layer_names/avoidance/layer_31: String

  ## Optional name for the navigation avoidance layer 32. If left empty, the layer will display as "Layer 32".
  var layer_names/avoidance/layer_32: String

  ## Godot uses a message queue to defer some function calls. If you run out of space on it (you will see an error), you can increase the size here.
  var memory/limits/message_queue/max_size_mb: int

  ## Default cell size for 2D navigation maps. See `NavigationServer2D.map_set_cell_size`.
  var navigation/2d/default_cell_size: float

  ## Default edge connection margin for 2D navigation maps. See `NavigationServer2D.map_set_edge_connection_margin`.
  var navigation/2d/default_edge_connection_margin: float

  ## Default link connection radius for 2D navigation maps. See `NavigationServer2D.map_set_link_connection_radius`.
  var navigation/2d/default_link_connection_radius: float

  ## Default merge rasterizer cell scale for 2D navigation maps. See `NavigationServer2D.map_set_merge_rasterizer_cell_scale`.
  var navigation/2d/merge_rasterizer_cell_scale: float

  ## Sets which navigation engine to use for 2D navigation.
  var navigation/2d/navigation_engine: String

  ## If enabled 2D navigation regions will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin. This setting only affects World2D default navigation maps.
  var navigation/2d/use_edge_connections: bool

  ## If `true`, the navigation system will print warnings when a navigation mesh with a small cell size is used on a navigation map with a larger size as this commonly causes rasterization errors.
  var navigation/2d/warnings/navmesh_cell_size_mismatch: bool

  ## If `true`, the navigation system will print warnings about navigation mesh edge merge errors occurring in navigation regions or maps.
  var navigation/2d/warnings/navmesh_edge_merge_errors: bool

  ## Default cell height for 3D navigation maps. See `NavigationServer3D.map_set_cell_height`.
  var navigation/3d/default_cell_height: float

  ## Default cell size for 3D navigation maps. See `NavigationServer3D.map_set_cell_size`.
  var navigation/3d/default_cell_size: float

  ## Default edge connection margin for 3D navigation maps. See `NavigationServer3D.map_set_edge_connection_margin`.
  var navigation/3d/default_edge_connection_margin: float

  ## Default link connection radius for 3D navigation maps. See `NavigationServer3D.map_set_link_connection_radius`.
  var navigation/3d/default_link_connection_radius: float

  ## Default up orientation for 3D navigation maps. See `NavigationServer3D.map_set_up`.
  var navigation/3d/default_up: Vector3

  ## Default merge rasterizer cell scale for 3D navigation maps. See `NavigationServer3D.map_set_merge_rasterizer_cell_scale`.
  var navigation/3d/merge_rasterizer_cell_scale: float

  ## Sets which navigation engine to use for 3D navigation.
  var navigation/3d/navigation_engine: String

  ## If enabled 3D navigation regions will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin. This setting only affects World3D default navigation maps.
  var navigation/3d/use_edge_connections: bool

  ## If `true`, the navigation system will print warnings when a navigation mesh with a small cell size (or in 3D height) is used on a navigation map with a larger size as this commonly causes rasterization errors.
  var navigation/3d/warnings/navmesh_cell_size_mismatch: bool

  ## If `true`, the navigation system will print warnings about navigation mesh edge merge errors occurring in navigation regions or maps.
  var navigation/3d/warnings/navmesh_edge_merge_errors: bool

  ## If enabled and avoidance calculations use multiple threads the threads run with high priority.
  var navigation/avoidance/thread_model/avoidance_use_high_priority_threads: bool

  ## If enabled the avoidance calculations use multiple threads.
  var navigation/avoidance/thread_model/avoidance_use_multiple_threads: bool

  ## If enabled and async navmesh baking uses multiple threads the threads run with high priority.
  var navigation/baking/thread_model/baking_use_high_priority_threads: bool

  ## If enabled the async navmesh baking uses multiple threads.
  var navigation/baking/thread_model/baking_use_multiple_threads: bool

  ## If enabled, and baking would potentially lead to an engine crash, the baking will be interrupted and an error message with explanation will be raised.
  var navigation/baking/use_crash_prevention_checks: bool

  ## Maximum number of threads that can run pathfinding queries simultaneously on the same pathfinding graph, for example the same navigation map. Additional threads increase memory consumption and synchronization time due to the need for extra data copies prepared for each thread. A value of `-1` means unlimited and the maximum available OS processor count is used. Defaults to `1` when the OS does not support threads.
  var navigation/pathfinding/max_threads: int

  ## If enabled, navigation map synchronization uses an async process that runs on a background thread. This avoids stalling the main thread but adds an additional delay to any navigation map change.
  var navigation/world/map_use_async_iterations: bool

  ## If enabled, navigation region synchronization uses an async process that runs on a background thread. This avoids stalling the main thread but adds an additional delay to any navigation region change.
  var navigation/world/region_use_async_iterations: bool

  ## Maximum number of characters allowed to send as output from the debugger. Over this value, content is dropped. This helps not to stall the debugger connection.
  var network/limits/debugger/max_chars_per_second: int

  ## Maximum number of errors allowed to be sent from the debugger. Over this value, content is dropped. This helps not to stall the debugger connection.
  var network/limits/debugger/max_errors_per_second: int

  ## Maximum number of messages in the debugger queue. Over this value, content is dropped. This helps to limit the debugger memory usage.
  var network/limits/debugger/max_queued_messages: int

  ## Maximum number of warnings allowed to be sent from the debugger. Over this value, content is dropped. This helps not to stall the debugger connection.
  var network/limits/debugger/max_warnings_per_second: int

  ## Default size of packet peer stream for deserializing Godot data (in bytes, specified as a power of two). The default value `16` is equal to 65,536 bytes. Over this size, data is dropped.
  var network/limits/packet_peer_stream/max_buffer_po2: int

  ## Timeout (in seconds) for connection attempts using TCP.
  var network/limits/tcp/connect_timeout_seconds: int

  ## Timeout (in seconds) for connection attempts using UNIX domain socket.
  var network/limits/unix/connect_timeout_seconds: int

  ## Maximum size (in kiB) for the `WebRTCDataChannel` input buffer.
  var network/limits/webrtc/max_channel_in_buffer_kb: int

  ## The CA certificates bundle to use for TLS connections. If this is set to a non-empty value, this will override Godot's default [url=https://github.com/godotengine/godot/blob/master/thirdparty/certs/ca-bundle.crt]Mozilla certificate bundle[/url]. If left empty, the default certificate bundle will be used.
  var network/tls/certificate_bundle_override: String

  ## If `true`, enable TLSv1.3 negotiation.
  var network/tls/enable_tls_v1.3: bool

  ## The default rotational motion damping in 2D. Damping is used to gradually slow down physical objects over time. RigidBodies will fall back to this value when combining their own damping values and no area damping value is present.
  var physics/2d/default_angular_damp: float

  ## The default gravity strength in 2D (in pixels per second squared).
  var physics/2d/default_gravity: float

  ## The default gravity direction in 2D.
  var physics/2d/default_gravity_vector: Vector2

  ## The default linear motion damping in 2D. Damping is used to gradually slow down physical objects over time. RigidBodies will fall back to this value when combining their own damping values and no area damping value is present.
  var physics/2d/default_linear_damp: float

  ## Sets which physics engine to use for 2D physics.
  var physics/2d/physics_engine: String

  ## If `true`, the 2D physics server runs on a separate thread, making better use of multi-core CPUs. If `false`, the 2D physics server runs on the main thread. Running the physics server on a separate thread can increase performance, but restricts API access to only physics process.
  var physics/2d/run_on_separate_thread: bool

  ## Threshold angular velocity under which a 2D physics body will be considered inactive. See `PhysicsServer2D.SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD`.
  var physics/2d/sleep_threshold_angular: float

  ## Threshold linear velocity under which a 2D physics body will be considered inactive. See `PhysicsServer2D.SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD`.
  var physics/2d/sleep_threshold_linear: float

  ## Maximum distance a shape can penetrate another shape before it is considered a collision. See `PhysicsServer2D.SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION`.
  var physics/2d/solver/contact_max_allowed_penetration: float

  ## Maximum distance a shape can be from another before they are considered separated and the contact is discarded. See `PhysicsServer2D.SPACE_PARAM_CONTACT_MAX_SEPARATION`.
  var physics/2d/solver/contact_max_separation: float

  ## Maximum distance a pair of bodies has to move before their collision status has to be recalculated. See `PhysicsServer2D.SPACE_PARAM_CONTACT_RECYCLE_RADIUS`.
  var physics/2d/solver/contact_recycle_radius: float

  ## Default solver bias for all physics constraints. Defines how much bodies react to enforce constraints. See `PhysicsServer2D.SPACE_PARAM_CONSTRAINT_DEFAULT_BIAS`.
  var physics/2d/solver/default_constraint_bias: float

  ## Default solver bias for all physics contacts. Defines how much bodies react to enforce contact separation. See `PhysicsServer2D.SPACE_PARAM_CONTACT_DEFAULT_BIAS`.
  var physics/2d/solver/default_contact_bias: float

  ## Number of solver iterations for all contacts and constraints. The greater the number of iterations, the more accurate the collisions will be. However, a greater number of iterations requires more CPU power, which can decrease performance. See `PhysicsServer2D.SPACE_PARAM_SOLVER_ITERATIONS`.
  var physics/2d/solver/solver_iterations: int

  ## Time (in seconds) of inactivity before which a 2D physics body will put to sleep. See `PhysicsServer2D.SPACE_PARAM_BODY_TIME_TO_SLEEP`.
  var physics/2d/time_before_sleep: float

  ## The default rotational motion damping in 3D. Damping is used to gradually slow down physical objects over time. RigidBodies will fall back to this value when combining their own damping values and no area damping value is present.
  var physics/3d/default_angular_damp: float

  ## The default gravity strength in 3D (in meters per second squared).
  var physics/3d/default_gravity: float

  ## The default gravity direction in 3D.
  var physics/3d/default_gravity_vector: Vector3

  ## The default linear motion damping in 3D. Damping is used to gradually slow down physical objects over time. RigidBodies will fall back to this value when combining their own damping values and no area damping value is present.
  var physics/3d/default_linear_damp: float

  ## Sets which physics engine to use for 3D physics.
  var physics/3d/physics_engine: String

  ## The approach used for 3D scene traversal when physics interpolation is enabled.
  var physics/3d/physics_interpolation/scene_traversal: String

  ## If `true`, the 3D physics server runs on a separate thread, making better use of multi-core CPUs. If `false`, the 3D physics server runs on the main thread. Running the physics server on a separate thread can increase performance, but restricts API access to only physics process.
  var physics/3d/run_on_separate_thread: bool

  ## Threshold angular velocity under which a 3D physics body will be considered inactive. See `PhysicsServer3D.SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD`.
  var physics/3d/sleep_threshold_angular: float

  ## Threshold linear velocity under which a 3D physics body will be considered inactive. See `PhysicsServer3D.SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD`.
  var physics/3d/sleep_threshold_linear: float

  ## Maximum distance a shape can penetrate another shape before it is considered a collision. See `PhysicsServer3D.SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION`.
  var physics/3d/solver/contact_max_allowed_penetration: float

  ## Maximum distance a shape can be from another before they are considered separated and the contact is discarded. See `PhysicsServer3D.SPACE_PARAM_CONTACT_MAX_SEPARATION`.
  var physics/3d/solver/contact_max_separation: float

  ## Maximum distance a pair of bodies has to move before their collision status has to be recalculated. See `PhysicsServer3D.SPACE_PARAM_CONTACT_RECYCLE_RADIUS`.
  var physics/3d/solver/contact_recycle_radius: float

  ## Default solver bias for all physics contacts. Defines how much bodies react to enforce contact separation. See `PhysicsServer3D.SPACE_PARAM_CONTACT_DEFAULT_BIAS`.
  var physics/3d/solver/default_contact_bias: float

  ## Number of solver iterations for all contacts and constraints. The greater the number of iterations, the more accurate the collisions will be. However, a greater number of iterations requires more CPU power, which can decrease performance. See `PhysicsServer3D.SPACE_PARAM_SOLVER_ITERATIONS`.
  var physics/3d/solver/solver_iterations: int

  ## Time (in seconds) of inactivity before which a 3D physics body will put to sleep. See `PhysicsServer3D.SPACE_PARAM_BODY_TIME_TO_SLEEP`.
  var physics/3d/time_before_sleep: float

  ## Enables `Viewport.physics_object_picking` on the root viewport.
  var physics/common/enable_object_picking: bool

  ## Controls the maximum number of physics steps that can be simulated each rendered frame. The default value is tuned to avoid situations where the framerate suddenly drops to a very low value beyond a certain amount of physics simulation. This occurs because the physics engine can't keep up with the expected simulation rate. In this case, the framerate will start dropping, but the engine is only allowed to simulate a certain number of physics steps per rendered frame. This snowballs into a situation where framerate keeps dropping until it reaches a very low framerate (typically 1-2 FPS) and is called the physics spiral of death.
  var physics/common/max_physics_steps_per_frame: int

  ## If `true`, the renderer will interpolate the transforms of objects (both physics and non-physics) between the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with rendered frames. See also `Node.reset_physics_interpolation`.
  var physics/common/physics_interpolation: bool

  ## Controls how much physics ticks are synchronized with real time. For 0 or less, the ticks are synchronized. Such values are recommended for network games, where clock synchronization matters. Higher values cause higher deviation of in-game clock and real clock, but allows smoothing out framerate jitters. The default value of 0.5 should be good enough for most; values above 2 could cause the game to react to dropped frames with a noticeable delay and are not recommended.
  var physics/common/physics_jitter_fix: float

  ## The number of fixed iterations per second. This controls how often physics simulation and the `Node._physics_process` method are run.
  var physics/common/physics_ticks_per_second: int

  ## The maximum angle, in radians, between two adjacent triangles in a `ConcavePolygonShape3D` or `HeightMapShape3D` for which the edge between those triangles is considered inactive.
  var physics/jolt_physics_3d/collisions/active_edge_threshold: float

  ## The amount of collision margin to use for certain convex collision shapes, such as `BoxShape3D`, `CylinderShape3D` and `ConvexPolygonShape3D`, as a fraction of the shape's shortest axis, with `Shape3D.margin` as the upper bound. This is mainly used to speed up collision detection with convex shapes.
  var physics/jolt_physics_3d/collisions/collision_margin_fraction: float

  ## Which of the two nodes bound by a joint should represent the world when one of the two is omitted, as either `Joint3D.node_a` or `Joint3D.node_b`. This can be thought of as having the omitted node be a `StaticBody3D` at the joint's position. Joint limits are more easily expressed when `Joint3D.node_a` represents the world.
  var physics/jolt_physics_3d/joints/world_node: int

  ## The maximum angular velocity that a `RigidBody3D` can reach, in radians per second.
  var physics/jolt_physics_3d/limits/max_angular_velocity: float

  ## The maximum number of `PhysicsBody3D` to support at the same time, awake or sleeping. When this limit is exceeded, an error is reported and anything past that point is undefined behavior.
  var physics/jolt_physics_3d/limits/max_bodies: int

  ## The maximum number of body pairs to allow processing of. When this limit is exceeded, a warning is reported and collisions will randomly be ignored while bodies pass through each other.
  var physics/jolt_physics_3d/limits/max_body_pairs: int

  ## The maximum number of contact constraints to allow processing of. When this limit is exceeded, a warning is reported and collisions will randomly be ignored while bodies pass through each other.
  var physics/jolt_physics_3d/limits/max_contact_constraints: int

  ## The maximum linear velocity that a `RigidBody3D` can reach, in meters per second.
  var physics/jolt_physics_3d/limits/max_linear_velocity: float

  ## The amount of memory to pre-allocate for the stack allocator used within Jolt, in MiB. This allocator is used within the physics step to store things that are only needed during it, like which bodies are in contact, how they form islands and the data needed to solve the contacts.
  var physics/jolt_physics_3d/limits/temporary_memory_buffer_size: int

  ## The size of `WorldBoundaryShape3D` boundaries, for all three dimensions. The plane is effectively centered within a box of this size, and anything outside of the box will not collide with it. This is necessary as `WorldBoundaryShape3D` is not unbounded when using Jolt, in order to prevent precision issues.
  var physics/jolt_physics_3d/limits/world_boundary_shape_size: float

  ## Fraction of the total penetration to depenetrate per iteration during motion queries.
  var physics/jolt_physics_3d/motion_queries/recovery_amount: float

  ## The number of iterations to run when depenetrating during motion queries.
  var physics/jolt_physics_3d/motion_queries/recovery_iterations: int

  ## If `true`, enables Jolt's enhanced internal edge removal during motion queries. This can help alleviate ghost collisions, but only with edges within a single body, meaning edges between separate bodies can still cause ghost collisions.
  var physics/jolt_physics_3d/motion_queries/use_enhanced_internal_edge_removal: bool

  ## If `true`, populates the `face_index` field in the results of `PhysicsDirectSpaceState3D.intersect_ray`, also accessed through `RayCast3D.get_collision_face_index`. If `false`, the `face_index` field will be left at its default value of `-1`.
  var physics/jolt_physics_3d/queries/enable_ray_cast_face_index: bool

  ## If `true`, enables Jolt's enhanced internal edge removal during shape queries. This can help alleviate ghost collisions when using shape queries for things like character movement, but only with edges within a single body, meaning edges between separate bodies can still cause ghost collisions.
  var physics/jolt_physics_3d/queries/use_enhanced_internal_edge_removal: bool

  ## If `true`, `RigidBody3D` nodes are allowed to go to sleep if their velocity is below the threshold defined in [member physics/jolt_physics_3d/simulation/sleep_velocity_threshold] for the duration set in [member physics/jolt_physics_3d/simulation/sleep_time_threshold]. This can improve physics simulation performance when there are non-moving `RigidBody3D` nodes, at the cost of some nodes possibly failing to wake up in certain scenarios. Consider disabling this temporarily to troubleshoot `RigidBody3D` nodes not moving when they should.
  var physics/jolt_physics_3d/simulation/allow_sleep: bool

  ## How much of the position error of a `RigidBody3D` to fix during a physics step, where `0.0` is none and `1.0` is the full amount. This affects things like how quickly bodies depenetrate.
  var physics/jolt_physics_3d/simulation/baumgarte_stabilization_factor: float

  ## The maximum relative angle by which a body pair can move and still reuse the collision results from the previous physics step, in radians.
  var physics/jolt_physics_3d/simulation/body_pair_contact_cache_angle_threshold: float

  ## The maximum relative distance by which a body pair can move and still reuse the collision results from the previous physics step, in meters.
  var physics/jolt_physics_3d/simulation/body_pair_contact_cache_distance_threshold: float

  ## If `true`, enables the body pair contact cache, which removes the need for potentially expensive collision detection when the relative orientation between two bodies hasn't changed much.
  var physics/jolt_physics_3d/simulation/body_pair_contact_cache_enabled: bool

  ## The minimum velocity needed before a collision can be bouncy, in meters per second.
  var physics/jolt_physics_3d/simulation/bounce_velocity_threshold: float

  ## Fraction of a body's inner radius that may penetrate another body while using continuous collision detection.
  var physics/jolt_physics_3d/simulation/continuous_cd_max_penetration: float

  ## Fraction of a body's inner radius that the body must move per step to make use of continuous collision detection.
  var physics/jolt_physics_3d/simulation/continuous_cd_movement_threshold: float

  ## If `true`, a `RigidBody3D` frozen with `RigidBody3D.FREEZE_MODE_KINEMATIC` is able to collide with other kinematic and static bodies, and therefore generate contacts for them.
  var physics/jolt_physics_3d/simulation/generate_all_kinematic_contacts: bool

  ## How much bodies are allowed to penetrate each other, in meters.
  var physics/jolt_physics_3d/simulation/penetration_slop: float

  ## Number of solver position iterations. The greater the number of iterations, the more accurate the simulation will be, at the cost of CPU performance.
  var physics/jolt_physics_3d/simulation/position_steps: int

  ## Time in seconds a `RigidBody3D` will spend below the sleep velocity threshold before going to sleep.
  var physics/jolt_physics_3d/simulation/sleep_time_threshold: float

  ## The linear velocity of specific points on the bounding box of a `RigidBody3D`, below which it can be put to sleep, in meters per second. These points help capture both the linear and angular motion of a `RigidBody3D`.
  var physics/jolt_physics_3d/simulation/sleep_velocity_threshold: float

  ## How big the points of a `SoftBody3D` are, in meters. A higher value can prevent behavior such as cloth laying perfectly flush against other surfaces and causing Z-fighting.
  var physics/jolt_physics_3d/simulation/soft_body_point_radius: float

  ## Radius around physics bodies, inside which speculative contact points will be detected, in meters. This is mainly used to prevent tunneling/penetration for `RigidBody3D` nodes during simulation.
  var physics/jolt_physics_3d/simulation/speculative_contact_distance: float

  ## If `true`, enables Jolt's enhanced internal edge removal for `RigidBody3D`. This can help alleviate ghost collisions when, for example, a `RigidBody3D` collides with the edges of two perfectly joined `BoxShape3D`. The removal only applies to edges internal to a single body, meaning edges between separate bodies can still cause ghost collisions.
  var physics/jolt_physics_3d/simulation/use_enhanced_internal_edge_removal: bool

  ## Number of solver velocity iterations. The greater the number of iterations, the more accurate the simulation will be, at the cost of CPU performance.
  var physics/jolt_physics_3d/simulation/velocity_steps: int

  ## Maximum number of canvas item commands that can be batched into a single draw call.
  var rendering/2d/batching/item_buffer_size: int

  ## Maximum number of uniform sets that will be cached by the 2D renderer when batching draw calls.
  var rendering/2d/batching/uniform_set_cache_size: int

  ## Controls how much of the original viewport size should be covered by the 2D signed distance field. This SDF can be sampled in `CanvasItem` shaders and is used for `GPUParticles2D` collision. Higher values allow portions of occluders located outside the viewport to still be taken into account in the generated signed distance field, at the cost of performance. If you notice particles falling through `LightOccluder2D`s as the occluders leave the viewport, increase this setting.
  var rendering/2d/sdf/oversize: int

  ## The resolution scale to use for the 2D signed distance field. Higher values lead to a more precise and more stable signed distance field as the camera moves, at the cost of performance. The default value (50%) renders at half the resolution of the viewport size on each axis, which means the SDF is generated with 25% of the viewport's pixel count.
  var rendering/2d/sdf/scale: int

  ## The size of the 2D shadow atlas in pixels. Higher values result in more precise `Light2D` shadows, at the cost of performance and video memory usage. The specified value is rounded up to the nearest power of 2.
  var rendering/2d/shadow_atlas/size: int

  ## If `true`, `CanvasItem` nodes will internally snap to full pixels. Useful for low-resolution pixel art games. Their position can still be sub-pixel, but the decimals will not have effect as the position is rounded. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled.
  var rendering/2d/snap/snap_2d_transforms_to_pixel: bool

  ## If `true`, vertices of `CanvasItem` nodes will snap to full pixels. Useful for low-resolution pixel art games. Only affects the final vertex positions, not the transforms. This can lead to a crisper appearance at the cost of less smooth movement, especially when `Camera2D` smoothing is enabled.
  var rendering/2d/snap/snap_2d_vertices_to_pixel: bool

  ## Sets the number of multisample antialiasing (MSAA) samples to use for 2D/Canvas rendering (as a power of two). MSAA is used to reduce aliasing around the edges of polygons. A higher MSAA value results in smoother edges but can be significantly slower on some hardware, especially integrated graphics due to their limited memory bandwidth. This has no effect on shader-induced aliasing or texture aliasing.
  var rendering/anti_aliasing/quality/msaa_2d: int

  ## Sets the number of multisample antialiasing (MSAA) samples to use for 3D rendering (as a power of two). MSAA is used to reduce aliasing around the edges of polygons. A higher MSAA value results in smoother edges but can be significantly slower on some hardware, especially integrated graphics due to their limited memory bandwidth. See also [member rendering/scaling_3d/mode] for supersampling, which provides higher quality but is much more expensive. This has no effect on shader-induced aliasing or texture aliasing.
  var rendering/anti_aliasing/quality/msaa_3d: int

  ## Sets the screen-space antialiasing mode for the default screen `Viewport`. Screen-space antialiasing works by selectively blurring edges in a post-process shader. It differs from MSAA which takes multiple coverage samples while rendering objects. Screen-space AA methods are typically faster than MSAA and will smooth out specular aliasing, but tend to make scenes appear blurry. The blurriness is partially counteracted by automatically using a negative mipmap LOD bias (see [member rendering/textures/default_filters/texture_mipmap_bias]).
  var rendering/anti_aliasing/quality/screen_space_aa: int

  ## Sets the sensitivity to edges when using SMAA for antialiasing. Lower values will catch more edges, at a potentially higher performance cost.
  var rendering/anti_aliasing/quality/smaa_edge_detection_threshold: float

  ## If `true`, uses a fast dithering filter just before transforming floating point color values to integer color values to make banding significantly less visible. Debanding is applied at different steps of the rendering process depending on the rendering method and [member rendering/viewport/hdr_2d] setting.
  var rendering/anti_aliasing/quality/use_debanding: bool

  ## Enables temporal antialiasing for the default screen `Viewport`. TAA works by jittering the camera and accumulating the images of the last rendered frames, motion vector rendering is used to account for camera and object motion. Enabling TAA can make the image blurrier, which is partially counteracted by automatically using a negative mipmap LOD bias (see [member rendering/textures/default_filters/texture_mipmap_bias]).
  var rendering/anti_aliasing/quality/use_taa: bool

  ## Note: This property is only read when the project starts. To control the screen-space roughness limiter at runtime, call `RenderingServer.screen_space_roughness_limiter_set_active` instead.
  var rendering/anti_aliasing/screen_space_roughness_limiter/amount: float

  ## If `true`, enables a spatial filter to limit roughness in areas with high-frequency detail. This can help reduce specular aliasing to an extent, though not as much as enabling [member rendering/anti_aliasing/quality/use_taa]. This filter has a small performance cost, so consider disabling it if it doesn't benefit your scene noticeably.
  var rendering/anti_aliasing/screen_space_roughness_limiter/enabled: bool

  ## Note: This property is only read when the project starts. To control the screen-space roughness limiter at runtime, call `RenderingServer.screen_space_roughness_limiter_set_active` instead.
  var rendering/anti_aliasing/screen_space_roughness_limiter/limit: float

  ## Sets the quality of the depth of field effect. Higher quality takes more samples, which is slower but looks smoother.
  var rendering/camera/depth_of_field/depth_of_field_bokeh_quality: int

  ## Sets the depth of field shape. Can be Box, Hexagon, or Circle. Box is the fastest. Circle is the most realistic, but also the most expensive to compute.
  var rendering/camera/depth_of_field/depth_of_field_bokeh_shape: int

  ## If `true`, jitters DOF samples to make effect slightly blurrier and hide lines created from low sample rates. This can result in a slightly grainy appearance when used with a low number of samples.
  var rendering/camera/depth_of_field/depth_of_field_use_jitter: bool

  ## Disables [member rendering/driver/depth_prepass/enable] conditionally for certain vendors. By default, disables the depth prepass for mobile devices as mobile devices do not benefit from the depth prepass due to their unique architecture.
  var rendering/driver/depth_prepass/disable_for_vendors: String

  ## If `true`, performs a previous depth pass before rendering 3D materials. This increases performance significantly in scenes with high overdraw, when complex materials and lighting are used. However, in scenes with few occluded surfaces, the depth prepass may reduce performance. If your game is viewed from a fixed angle that makes it easy to avoid overdraw (such as top-down or side-scrolling perspective), consider disabling the depth prepass to improve performance. This setting can be changed at run-time to optimize performance depending on the scene currently being viewed.
  var rendering/driver/depth_prepass/enable: bool

  ## The thread model to use for rendering. Rendering on a thread may improve performance, but synchronizing to the main thread can cause a bit more jitter.
  var rendering/driver/threads/thread_model: int

  ## Default background clear color. Overridable per `Viewport` using its `Environment`. See `Environment.background_mode` and `Environment.background_color` in particular. To change this default color programmatically, use `RenderingServer.set_default_clear_color`.
  var rendering/environment/defaults/default_clear_color: Color

  ## `Environment` that will be used as a fallback environment in case a scene does not specify its own environment. The default environment is loaded in at scene load time regardless of whether you have set an environment or not. If you do not rely on the fallback environment, you do not need to set this property.
  var rendering/environment/defaults/default_environment: String

  ## Enables legacy fog blending behavior from version 4.5 and earlier. This is intended for users who are developing on pre-4.6 versions and want to upgrade to 4.6 with the smallest possible change to their visuals.
  var rendering/environment/fog/use_legacy_blending: bool

  ## Sets how the glow effect is upscaled before being copied onto the screen. Linear is faster, but looks blocky. Bicubic is slower but looks smooth.
  var rendering/environment/glow/upscale_mode: int

  ## Lower-end override for [member rendering/environment/glow/upscale_mode] on mobile devices, due to performance concerns or driver support.
  var rendering/environment/glow/upscale_mode.mobile: int

  ## If `true`, screen-space reflections will be rendered at half size and then upscaled before being added to the scene. This is faster but may look pixelated or cause flickering. If `false`, screen-space reflections will be rendered at full size.
  var rendering/environment/screen_space_reflection/half_size: bool

  ## Quality target to use when [member rendering/environment/ssao/quality] is set to `Ultra`. A value of `0.0` provides a quality and speed similar to `Medium` while a value of `1.0` provides much higher quality than any of the other settings at the cost of performance.
  var rendering/environment/ssao/adaptive_target: float

  ## Number of blur passes to use when computing screen-space ambient occlusion. A higher number will result in a smoother look, but will be slower to compute and will have less high-frequency detail.
  var rendering/environment/ssao/blur_passes: int

  ## Distance at which the screen-space ambient occlusion effect starts to fade out. Use this hide ambient occlusion from far away.
  var rendering/environment/ssao/fadeout_from: float

  ## Distance at which the screen-space ambient occlusion is fully faded out. Use this hide ambient occlusion from far away.
  var rendering/environment/ssao/fadeout_to: float

  ## If `true`, screen-space ambient occlusion will be rendered at half size and then upscaled before being added to the scene. This is significantly faster but may miss small details. If `false`, screen-space ambient occlusion will be rendered at full size.
  var rendering/environment/ssao/half_size: bool

  ## Sets the quality of the screen-space ambient occlusion effect. Higher values take more samples and so will result in better quality, at the cost of performance. Setting to `Ultra` will use the [member rendering/environment/ssao/adaptive_target] setting.
  var rendering/environment/ssao/quality: int

  ## Quality target to use when [member rendering/environment/ssil/quality] is set to `Ultra`. A value of `0.0` provides a quality and speed similar to `Medium` while a value of `1.0` provides much higher quality than any of the other settings at the cost of performance. When using the adaptive target, the performance cost scales with the complexity of the scene.
  var rendering/environment/ssil/adaptive_target: float

  ## Number of blur passes to use when computing screen-space indirect lighting. A higher number will result in a smoother look, but will be slower to compute and will have less high-frequency detail.
  var rendering/environment/ssil/blur_passes: int

  ## Distance at which the screen-space indirect lighting effect starts to fade out. Use this to hide screen-space indirect lighting from far away.
  var rendering/environment/ssil/fadeout_from: float

  ## Distance at which the screen-space indirect lighting is fully faded out. Use this to hide screen-space indirect lighting from far away.
  var rendering/environment/ssil/fadeout_to: float

  ## If `true`, screen-space indirect lighting will be rendered at half size and then upscaled before being added to the scene. This is significantly faster but may miss small details and may result in some objects appearing to glow at their edges.
  var rendering/environment/ssil/half_size: bool

  ## Sets the quality of the screen-space indirect lighting effect. Higher values take more samples and so will result in better quality, at the cost of performance. Setting to `Ultra` will use the [member rendering/environment/ssil/adaptive_target] setting.
  var rendering/environment/ssil/quality: int

  ## Scales the depth over which the subsurface scattering effect is applied. A high value may allow light to scatter into a part of the mesh or another mesh that is close in screen space but far in depth. See also [member rendering/environment/subsurface_scattering/subsurface_scattering_scale].
  var rendering/environment/subsurface_scattering/subsurface_scattering_depth_scale: float

  ## Sets the quality of the subsurface scattering effect. Higher values are slower but look nicer. This affects the rendering of materials that have `BaseMaterial3D.subsurf_scatter_enabled` set to `true`, along with `ShaderMaterial`s that set `SSS_STRENGTH`.
  var rendering/environment/subsurface_scattering/subsurface_scattering_quality: int

  ## Scales the distance over which samples are taken for subsurface scattering effect. Changing this does not impact performance, but higher values will result in significant artifacts as the samples will become obviously spread out. A lower value results in a smaller spread of scattered light. See also [member rendering/environment/subsurface_scattering/subsurface_scattering_depth_scale].
  var rendering/environment/subsurface_scattering/subsurface_scattering_scale: float

  ## Enables filtering of the volumetric fog effect prior to integration. This substantially blurs the fog which reduces fine details but also smooths out harsh edges and aliasing artifacts. Disable when more detail is required.
  var rendering/environment/volumetric_fog/use_filter: int

  ## Number of slices to use along the depth of the froxel buffer for volumetric fog. A lower number will be more efficient but may result in artifacts appearing during camera movement. See also `Environment.volumetric_fog_length`.
  var rendering/environment/volumetric_fog/volume_depth: int

  ## Base size used to determine size of froxel buffer in the camera X-axis and Y-axis. The final size is scaled by the aspect ratio of the screen, so actual values may differ from what is set. Set a larger size for more detailed fog, set a smaller size for better performance.
  var rendering/environment/volumetric_fog/volume_size: int

  ## Sets the driver to be used by the renderer when using the Compatibility renderer. Editing this property has no effect in the default configuration, as first-party platforms each have platform-specific overrides. Use those overrides to configure the driver for each platform.
  var rendering/gl_compatibility/driver: String

  ## Android override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.android: String

  ## iOS override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.ios: String

  ## LinuxBSD override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.linuxbsd: String

  ## macOS override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.macos: String

  ## Web override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.web: String

  ## Windows override for [member rendering/gl_compatibility/driver].
  var rendering/gl_compatibility/driver.windows: String

  ## If `true`, the Compatibility renderer will fall back to ANGLE if native OpenGL is not supported or the device is listed in [member rendering/gl_compatibility/force_angle_on_devices].
  var rendering/gl_compatibility/fallback_to_angle: bool

  ## If `true`, the Compatibility renderer will fall back to OpenGLES if desktop OpenGL is not supported.
  var rendering/gl_compatibility/fallback_to_gles: bool

  ## If `true`, the Compatibility renderer will fall back to native OpenGL if ANGLE is not supported, or ANGLE dynamic libraries aren't found.
  var rendering/gl_compatibility/fallback_to_native: bool

  ## An `Array` of devices which should always use the ANGLE renderer.
  var rendering/gl_compatibility/force_angle_on_devices: Array

  ## Maximum number of canvas items commands that can be drawn in a single viewport update. If more render commands are issued they will be ignored. Decreasing this limit may improve performance on bandwidth limited devices. Increase this limit if you find that not all objects are being drawn in a frame.
  var rendering/gl_compatibility/item_buffer_size: int

  ## If `true`, disables the threaded optimization feature from the NVIDIA drivers, which are known to cause stuttering in most OpenGL applications.
  var rendering/gl_compatibility/nvidia_disable_threaded_optimization: bool

  ## If `true`, renders `VoxelGI` and SDFGI (`Environment.sdfgi_enabled`) buffers at halved resolution (e.g. 960×540 when the viewport size is 1920×1080). This improves performance significantly when VoxelGI or SDFGI is enabled, at the cost of artifacts that may be visible on polygon edges. The loss in quality becomes less noticeable as the viewport resolution increases. `LightmapGI` rendering is not affected by this setting.
  var rendering/global_illumination/gi/use_half_resolution: bool

  ## The number of frames to use for converging signed distance field global illumination. Higher values lead to a less noisy result, at the cost of taking a longer time to fully converge. This means the scene's global illumination will be too dark for a longer period of time, especially when the camera moves fast. The actual convergence speed depends on rendered framerate. For example, with the default setting of 30 frames, rendering at 60 FPS will make SDFGI fully converge after 0.5 seconds. See also [member rendering/global_illumination/sdfgi/frames_to_update_lights] and [member rendering/global_illumination/sdfgi/probe_ray_count].
  var rendering/global_illumination/sdfgi/frames_to_converge: int

  ## The number of frames over which dynamic lights should be updated in signed distance field global illumination. Higher values take more time to update indirect lighting coming from dynamic lights, but result in better performance when many dynamic lights are present. See also [member rendering/global_illumination/sdfgi/frames_to_converge] and [member rendering/global_illumination/sdfgi/probe_ray_count].
  var rendering/global_illumination/sdfgi/frames_to_update_lights: int

  ## The number of rays to throw per frame when computing signed distance field global illumination. Higher values lead to a less noisy result, at the cost of performance. See also [member rendering/global_illumination/sdfgi/frames_to_converge] and [member rendering/global_illumination/sdfgi/frames_to_update_lights].
  var rendering/global_illumination/sdfgi/probe_ray_count: int

  ## The VoxelGI quality to use. High quality leads to more precise lighting and better reflections, but is slower to render. This setting does not affect the baked data and doesn't require baking the `VoxelGI` again to apply.
  var rendering/global_illumination/voxel_gi/quality: int

  ## The maximum number of rays that can be thrown per pass when baking lightmaps with `LightmapGI`. Depending on the scene, adjusting this value may result in higher GPU utilization when baking lightmaps, leading to faster bake times.
  var rendering/lightmapping/bake_performance/max_rays_per_pass: int

  ## The maximum number of rays that can be thrown per pass when baking dynamic object lighting in `LightmapProbe`s with `LightmapGI`. Depending on the scene, adjusting this value may result in higher GPU utilization when baking lightmaps, leading to faster bake times.
  var rendering/lightmapping/bake_performance/max_rays_per_probe_pass: int

  ## The maximum number of retry rays that can be thrown per pass when hitting a transparent surface when baking lightmaps with `LightmapGI`. Depending on the scene, reducing this value may lead to faster bake times.
  var rendering/lightmapping/bake_performance/max_transparency_rays: int

  ## The region size to use when baking lightmaps with `LightmapGI`. The specified value is rounded up to the nearest power of 2.
  var rendering/lightmapping/bake_performance/region_size: int

  ## The number of rays to use for baking dynamic object lighting in `LightmapProbe`s when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_HIGH`.
  var rendering/lightmapping/bake_quality/high_quality_probe_ray_count: int

  ## The number of rays to use for baking lightmaps with `LightmapGI` when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_HIGH`.
  var rendering/lightmapping/bake_quality/high_quality_ray_count: int

  ## The number of rays to use for baking dynamic object lighting in `LightmapProbe`s when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_LOW`.
  var rendering/lightmapping/bake_quality/low_quality_probe_ray_count: int

  ## The number of rays to use for baking lightmaps with `LightmapGI` when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_LOW`.
  var rendering/lightmapping/bake_quality/low_quality_ray_count: int

  ## The number of rays to use for baking dynamic object lighting in `LightmapProbe`s when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_MEDIUM`.
  var rendering/lightmapping/bake_quality/medium_quality_probe_ray_count: int

  ## The number of rays to use for baking lightmaps with `LightmapGI` when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_MEDIUM`.
  var rendering/lightmapping/bake_quality/medium_quality_ray_count: int

  ## The number of rays to use for baking dynamic object lighting in `LightmapProbe`s when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_ULTRA`.
  var rendering/lightmapping/bake_quality/ultra_quality_probe_ray_count: int

  ## The number of rays to use for baking lightmaps with `LightmapGI` when `LightmapGI.quality` is `LightmapGI.BAKE_QUALITY_ULTRA`.
  var rendering/lightmapping/bake_quality/ultra_quality_ray_count: int

  ## Denoiser tool used for denoising lightmaps.
  var rendering/lightmapping/denoising/denoiser: int

  ## If `true`, applies a bicubic filter during lightmap sampling. This makes lightmaps look much smoother, at a moderate performance cost.
  var rendering/lightmapping/lightmap_gi/use_bicubic_filter: bool

  ## The texel_size that is used to calculate the `Mesh.lightmap_size_hint` on `PrimitiveMesh` resources if `PrimitiveMesh.add_uv2` is enabled.
  var rendering/lightmapping/primitive_meshes/texel_size: float

  ## The framerate-independent update speed when representing dynamic object lighting from `LightmapProbe`s. Higher values make dynamic object lighting update faster. Higher values can prevent fast-moving objects from having "outdated" indirect lighting displayed on them, at the cost of possible flickering when an object moves from a bright area to a shaded area.
  var rendering/lightmapping/probe_capture/update_speed: float

  ## If `true`, screen-space contact shadows are enabled. These catch small-scale shadows that shadow maps miss, such as foliage, crevices, and the contact points where objects meet surfaces. Contact shadows are also cast by objects that have their `GeometryInstance3D.cast_shadow` property set to `GeometryInstance3D.SHADOW_CASTING_SETTING_OFF`, which can be useful for performance reasons.
  var rendering/lights_and_shadows/contact_shadow/enabled: bool

  ## Controls the maximum distance contact shadows can be cast from their caster. Higher settings sample further along the shadow ray, at a moderate performance cost. Note that the effective maximum distance depends on the distance between the camera and object, as well as the 3D rendering resolution (determined by the viewport resolution multiplied by [member rendering/scaling_3d/scale]).
  var rendering/lights_and_shadows/contact_shadow/shadow_length: int

  ## The assumed depth thickness of surfaces, as a fraction of the depth range. A larger value widens the depth interval in which an occluder is considered to block light, which can fill in gaps in thin geometry but may also cause shadows to bleed through surfaces if set too high.
  var rendering/lights_and_shadows/contact_shadow/surface_thickness: float

  ## Use 16 bits for the directional shadow depth map. Enabling this results in shadows having less precision and may result in shadow acne, but can lead to performance improvements on some devices.
  var rendering/lights_and_shadows/directional_shadow/16_bits: bool

  ## The directional shadow's size in pixels. Higher values will result in sharper shadows, at the cost of performance. The value is rounded up to the nearest power of 2.
  var rendering/lights_and_shadows/directional_shadow/size: int

  ## Lower-end override for [member rendering/lights_and_shadows/directional_shadow/size] on mobile devices, due to performance concerns or driver support.
  var rendering/lights_and_shadows/directional_shadow/size.mobile: int

  ## Quality setting for shadows cast by `DirectionalLight3D`s. Higher quality settings use more samples when reading from shadow maps and are thus slower. Low quality settings may result in shadows looking grainy.
  var rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality: int

  ## Lower-end override for [member rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality] on mobile devices, due to performance concerns or driver support.
  var rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality.mobile: int

  ## If `true`, approximates local multi-bounce global illumination in ambient occlusion by integrating albedo information.
  var rendering/lights_and_shadows/multi_bounce_occlusion/enabled: bool

  ## Use 16 bits for the omni/spot shadow depth map. Enabling this results in shadows having less precision and may result in shadow acne, but can lead to performance improvements on some devices.
  var rendering/lights_and_shadows/positional_shadow/atlas_16_bits: bool

  ## The subdivision amount of the first quadrant on the shadow atlas. See the [url=$DOCS_URL/tutorials/3d/lights_and_shadows.html#shadow-atlas]documentation[/url] for more information.
  var rendering/lights_and_shadows/positional_shadow/atlas_quadrant_0_subdiv: int

  ## The subdivision amount of the second quadrant on the shadow atlas. See the [url=$DOCS_URL/tutorials/3d/lights_and_shadows.html#shadow-atlas]documentation[/url] for more information.
  var rendering/lights_and_shadows/positional_shadow/atlas_quadrant_1_subdiv: int

  ## The subdivision amount of the third quadrant on the shadow atlas. See the [url=$DOCS_URL/tutorials/3d/lights_and_shadows.html#shadow-atlas]documentation[/url] for more information.
  var rendering/lights_and_shadows/positional_shadow/atlas_quadrant_2_subdiv: int

  ## The subdivision amount of the fourth quadrant on the shadow atlas. See the [url=$DOCS_URL/tutorials/3d/lights_and_shadows.html#shadow-atlas]documentation[/url] for more information.
  var rendering/lights_and_shadows/positional_shadow/atlas_quadrant_3_subdiv: int

  ## The size of the shadow atlas used for `OmniLight3D` and `SpotLight3D` nodes. See the [url=$DOCS_URL/tutorials/3d/lights_and_shadows.html#shadow-atlas]documentation[/url] for more information.
  var rendering/lights_and_shadows/positional_shadow/atlas_size: int

  ## Lower-end override for [member rendering/lights_and_shadows/positional_shadow/atlas_size] on mobile devices, due to performance concerns or driver support.
  var rendering/lights_and_shadows/positional_shadow/atlas_size.mobile: int

  ## Quality setting for shadows cast by `OmniLight3D`s and `SpotLight3D`s. Higher quality settings use more samples when reading from shadow maps and are thus slower. Low quality settings may result in shadows looking grainy.
  var rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality: int

  ## Lower-end override for [member rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality] on mobile devices, due to performance concerns or driver support.
  var rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality.mobile: int

  ## If `true`, items that cannot cast shadows into the view frustum will not be rendered into shadow maps.
  var rendering/lights_and_shadows/tighter_shadow_caster_culling: bool

  ## Enables the use of physically based units for light sources. Physically based units tend to be much larger than the arbitrary units used by Godot, but they can be used to match lighting within Godot to real-world lighting. Due to the large dynamic range of lighting conditions present in nature, Godot bakes exposure into the various lighting quantities before rendering. Most light sources bake exposure automatically at run time based on the active `CameraAttributes` resource, but `LightmapGI` and `VoxelGI` require a `CameraAttributes` resource to be set at bake time to reduce the dynamic range. At run time, Godot will automatically reconcile the baked exposure with the active exposure to ensure lighting remains consistent.
  var rendering/lights_and_shadows/use_physical_light_units: bool

  ## The maximum number of clustered elements (`OmniLight3D` + `SpotLight3D` + `Decal` + `ReflectionProbe`) that can be rendered at once in the camera view. If there are more clustered elements present in the camera view, some of them will not be rendered (leading to pop-in during camera movement). Enabling distance fade on lights and decals (`Light3D.distance_fade_enabled`, `Decal.distance_fade_enabled`) can help avoid reaching this limit.
  var rendering/limits/cluster_builder/max_clustered_elements: float

  ## The maximum number of uniforms that can be used by the global shader uniform buffer. Each item takes up one slot. In other words, a single uniform float and a uniform vec4 will take the same amount of space in the buffer.
  var rendering/limits/global_shader_variables/buffer_size: int

  ## Max number of decals that can be rendered in a frame. This is further limited by hardware support. Setting this low will reduce memory usage, may decrease shader compile times, and may result in faster rendering on low-end, mobile, or web devices.
  var rendering/limits/opengl/max_decals: int

  ## Max number of omnilights and spotlights renderable per object. At the default value of 8, this means that each surface can be affected by up to 8 omnilights and 8 spotlights. This is further limited by hardware support and [member rendering/limits/opengl/max_renderable_lights]. Setting this low will slightly reduce memory usage, may decrease shader compile times, and may result in faster rendering on low-end, mobile, or web devices.
  var rendering/limits/opengl/max_lights_per_object: int

  ## Max number of elements renderable in a frame. If more elements than this are visible per frame, they will not be drawn. Keep in mind elements refer to mesh surfaces and not meshes themselves. Setting this low will slightly reduce memory usage and may decrease shader compile times, particularly on web. For most uses, the default value is suitable, but consider lowering as much as possible on web export.
  var rendering/limits/opengl/max_renderable_elements: int

  ## Max number of positional lights renderable in a frame. If more lights than this number are used, they will be ignored. Setting this low will slightly reduce memory usage and may decrease shader compile times, particularly on web. For most uses, the default value is suitable, but consider lowering as much as possible on web export.
  var rendering/limits/opengl/max_renderable_lights: int

  ## The minimum number of instances that must be present in a scene to enable culling computations on multiple threads. If a scene has fewer instances than this number, culling is done on a single thread.
  var rendering/limits/spatial_indexer/threaded_cull_minimum_instances: int
  ## Rendering limits spatial indexer update iterations per frame for `ProjectSettings`. Defaults to `10`.
  var rendering/limits/spatial_indexer/update_iterations_per_frame: int

  ## Maximum time (in seconds) before the `TIME` shader built-in variable rolls over. The `TIME` variable increments by `delta` each frame, and when it exceeds this value, it rolls over to `0.0`. Since large floating-point values are less precise than small floating-point values, this should be set as low as possible to maximize the precision of the `TIME` built-in variable in shaders. This is especially important on mobile platforms where precision in shaders is significantly reduced. However, if this is set too low, shader animations may appear to restart from the beginning while the project is running.
  var rendering/limits/time/time_rollover_secs: float

  ## The automatic LOD bias to use for meshes rendered within the `ReflectionProbe`. Higher values will use less detailed versions of meshes that have LOD variations generated. If set to `0.0`, automatic LOD is disabled. Increase [member rendering/mesh_lod/lod_change/threshold_pixels] to improve performance at the cost of geometry detail.
  var rendering/mesh_lod/lod_change/threshold_pixels: float

  ## The [url=https://en.wikipedia.org/wiki/Bounding_volume_hierarchy]Bounding Volume Hierarchy[/url] quality to use when updating the acceleration structures on occluder changes. See also [member rendering/occlusion_culling/occlusion_rays_per_thread].
  var rendering/occlusion_culling/bvh_build_quality: int

  ## If `true`, the projection used for rendering the occlusion buffer will be jittered. This can help prevent objects being incorrectly culled when visible through small gaps.
  var rendering/occlusion_culling/jitter_projection: bool

  ## The number of occlusion rays traced per CPU thread. Higher values will result in more accurate occlusion culling, at the cost of higher CPU usage. The occlusion culling buffer's pixel count is roughly equal to `occlusion_rays_per_thread * number_of_logical_cpu_cores`, so it will depend on the system's CPU. Therefore, CPUs with fewer cores will use a lower resolution to attempt keeping performance costs even across devices. See also [member rendering/occlusion_culling/bvh_build_quality].
  var rendering/occlusion_culling/occlusion_rays_per_thread: int

  ## If `true`, `OccluderInstance3D` nodes will be usable for occlusion culling in 3D in the root viewport. In custom viewports, `Viewport.use_occlusion_culling` must be set to `true` instead.
  var rendering/occlusion_culling/use_occlusion_culling: bool

  ## Number of cubemaps to store in the reflection atlas. The number of `ReflectionProbe`s in a scene will be limited by this amount. A higher number requires more VRAM.
  var rendering/reflections/reflection_atlas/reflection_count: int

  ## Size of cubemap faces for `ReflectionProbe`s. A higher number requires more VRAM and may make reflection probe updating slower.
  var rendering/reflections/reflection_atlas/reflection_size: int

  ## Lower-end override for [member rendering/reflections/reflection_atlas/reflection_size] on mobile devices, due to performance concerns or driver support.
  var rendering/reflections/reflection_atlas/reflection_size.mobile: int

  ## Use a higher quality variant of the fast filtering algorithm. Significantly slower than using default quality, but results in smoother reflections. Should only be used when the scene is especially detailed.
  var rendering/reflections/sky_reflections/fast_filter_high_quality: bool

  ## Sets the number of samples to take when using importance sampling for `Sky`s and `ReflectionProbe`s. A higher value will result in smoother, higher quality reflections, but increases time to calculate radiance maps. In general, fewer samples are needed for simpler, low dynamic range environments while more samples are needed for HDR environments and environments with a high level of detail.
  var rendering/reflections/sky_reflections/ggx_samples: int

  ## Lower-end override for [member rendering/reflections/sky_reflections/ggx_samples] on mobile devices, due to performance concerns or driver support.
  var rendering/reflections/sky_reflections/ggx_samples.mobile: int

  ## Limits the number of layers to use in radiance maps when using importance sampling. A lower number will be slightly faster and take up less VRAM.
  var rendering/reflections/sky_reflections/roughness_layers: int

  ## If `true`, uses texture arrays instead of mipmaps for reflection probes and panorama backgrounds (sky). This reduces jitter noise and upscaling artifacts on reflections, but is significantly slower to compute and uses [member rendering/reflections/sky_reflections/roughness_layers] times more memory.
  var rendering/reflections/sky_reflections/texture_array_reflections: bool

  ## Lower-end override for [member rendering/reflections/sky_reflections/texture_array_reflections] on mobile devices, due to performance concerns or driver support.
  var rendering/reflections/sky_reflections/texture_array_reflections.mobile: bool

  ## If `true`, reduces reflections based on ambient light.
  var rendering/reflections/specular_occlusion/enabled: bool

  ## Sets the renderer that will be used by the project. Options are:
  var rendering/renderer/rendering_method: String

  ## Override for [member rendering/renderer/rendering_method] on mobile devices.
  var rendering/renderer/rendering_method.mobile: String

  ## Override for [member rendering/renderer/rendering_method] on web.
  var rendering/renderer/rendering_method.web: String

  ## Version code of the [url=https://devblogs.microsoft.com/directx/directx12agility/]Direct3D 12 Agility SDK[/url] to use (`D3D12SDKVersion`). This must match the minor version that is installed next to the editor binary and in the export templates directory for the current editor version. For example, if you have `1.618.5` installed, you need to input `618` here.
  var rendering/rendering_device/d3d12/agility_sdk_version: int

  ## The number of entries in the resource descriptor heap the Direct3D 12 rendering driver uses for most rendering operations.
  var rendering/rendering_device/d3d12/max_resource_descriptors: int

  ## The number of entries in the sampler descriptor heap the Direct3D 12 rendering driver uses for most rendering operations.
  var rendering/rendering_device/d3d12/max_sampler_descriptors: int

  ## Sets the driver to be used by the renderer when using a RenderingDevice-based renderer like the Forward+ or Mobile renderers. Editing this property has no effect in the default configuration, as first-party platforms each have platform-specific overrides. Use those overrides to configure the driver for each platform.
  var rendering/rendering_device/driver: String

  ## Android override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.android: String

  ## iOS override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.ios: String

  ## LinuxBSD override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.linuxbsd: String

  ## macOS override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.macos: String

  ## visionOS override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.visionos: String

  ## Windows override for [member rendering/rendering_device/driver].
  var rendering/rendering_device/driver.windows: String

  ## If `true`, the Forward+ renderer will fall back to Direct3D 12 if Vulkan is not supported. The fallback is always attempted regardless of this setting if Vulkan driver support was disabled at compile time.
  var rendering/rendering_device/fallback_to_d3d12: bool

  ## If `true`, the Forward+ renderer will fall back to OpenGL 3 if Direct3D 12, Metal, and Vulkan are not supported.
  var rendering/rendering_device/fallback_to_opengl3: bool

  ## If `true`, the Forward+ renderer will fall back to Vulkan if Direct3D 12 (on Windows) or Metal (on macOS x86_64) are not supported. The fallback is always attempted regardless of this setting if Direct3D 12 (Windows) or Metal (macOS) driver support was disabled at compile time.
  var rendering/rendering_device/fallback_to_vulkan: bool

  ## Enable the pipeline cache that is saved to disk if the graphics API supports it.
  var rendering/rendering_device/pipeline_cache/enable: bool

  ## Determines at which interval pipeline cache is saved to disk. The lower the value, the more often it is saved.
  var rendering/rendering_device/pipeline_cache/save_chunk_size_mb: float

  ## The size of a block allocated in the staging buffers. Staging buffers are the intermediate resources the engine uses to upload or download data to the GPU. This setting determines the max amount of data that can be transferred in a copy operation. Increasing this will result in faster data transfers at the cost of extra memory.
  var rendering/rendering_device/staging_buffer/block_size_kb: int

  ## The maximum amount of memory allowed to be used by staging buffers. If the amount of data being uploaded or downloaded exceeds this amount, the GPU will stall and wait for previous frames to finish.
  var rendering/rendering_device/staging_buffer/max_size_mb: int

  ## The region size in pixels used to download texture data from the GPU when using methods like `RenderingDevice.texture_get_data_async`.
  var rendering/rendering_device/staging_buffer/texture_download_region_size_px: int

  ## The region size in pixels used to upload texture data from the GPU when using methods like `RenderingDevice.texture_update`.
  var rendering/rendering_device/staging_buffer/texture_upload_region_size_px: int

  ## The number of frames to track on the CPU side before stalling to wait for the GPU.
  var rendering/rendering_device/vsync/frame_queue_size: int

  ## The number of images the swapchain will consist of (back buffers + front buffer).
  var rendering/rendering_device/vsync/swapchain_image_count: int

  ## The number of descriptors per pool. Godot's Vulkan backend uses linear pools for descriptors that will be created and destroyed within a single frame. Instead of destroying every single descriptor every frame, they all can be destroyed at once by resetting the pool they belong to.
  var rendering/rendering_device/vulkan/max_descriptors_per_pool: int

  ## Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible difference.
  var rendering/scaling_3d/fsr_sharpness: float

  ## Sets the scaling 3D mode. Bilinear scaling renders at different resolution to either undersample or supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an upscaling technology that produces high quality images at fast framerates by using a spatially-aware upscaling algorithm. FSR is slightly more expensive than bilinear, but it produces significantly higher image quality. On particularly low-end GPUs, the added cost of FSR may not be worth it (compared to using bilinear scaling with a slightly higher resolution scale to match performance).
  var rendering/scaling_3d/mode: int

  ## iOS override for [member rendering/scaling_3d/mode]. This allows selecting the MetalFX spatial and MetalFX temporal scaling modes, which are exclusive to platforms where the Metal rendering driver is used.
  var rendering/scaling_3d/mode.ios: int

  ## macOS override for [member rendering/scaling_3d/mode]. This allows selecting the MetalFX spatial and MetalFX temporal scaling modes, which are exclusive to platforms where the Metal rendering driver is used.
  var rendering/scaling_3d/mode.macos: int

  ## Scales the 3D render buffer based on the viewport size uses an image filter specified in [member rendering/scaling_3d/mode] to scale the output image to the full viewport size. Values lower than `1.0` can be used to speed up 3D rendering at the cost of quality (undersampling). Values greater than `1.0` are only valid for bilinear mode and can be used to improve 3D rendering quality at a high performance cost (supersampling). See also [member rendering/anti_aliasing/quality/msaa_3d] for multi-sample antialiasing, which is significantly cheaper but only smooths the edges of polygons.
  var rendering/scaling_3d/scale: float
  ## Rendering shader compiler shader cache compress for `ProjectSettings`. Defaults to `true`.
  var rendering/shader_compiler/shader_cache/compress: bool

  ## Enable the shader cache, which stores compiled shaders to disk to prevent stuttering from shader compilation the next time the shader is needed.
  var rendering/shader_compiler/shader_cache/enabled: bool
  ## Rendering shader compiler shader cache strip debug for `ProjectSettings`. Defaults to `false`.
  var rendering/shader_compiler/shader_cache/strip_debug: bool
  ## Rendering shader compiler shader cache strip debug.release for `ProjectSettings`. Defaults to `true`.
  var rendering/shader_compiler/shader_cache/strip_debug.release: bool
  ## Rendering shader compiler shader cache use zstd compression for `ProjectSettings`. Defaults to `true`.
  var rendering/shader_compiler/shader_cache/use_zstd_compression: bool

  ## If `true`, uses faster but lower-quality Lambert material lighting model instead of Burley.
  var rendering/shading/overrides/force_lambert_over_burley: bool

  ## Lower-end override for [member rendering/shading/overrides/force_lambert_over_burley] on mobile devices, due to performance concerns or driver support.
  var rendering/shading/overrides/force_lambert_over_burley.mobile: bool

  ## If `true`, forces vertex shading for all rendering. This can increase performance a lot, but also reduces quality immensely. Can be used to optimize performance on low-end mobile devices.
  var rendering/shading/overrides/force_vertex_shading: bool

  ## The dictionary size for Rate-Distortion Optimization (RDO) when importing textures as Basis Universal and when RDO is enabled, ranging from `64` to `65536`. Higher values reduce the file sizes further, but make encoding times significantly longer.
  var rendering/textures/basis_universal/rdo_dict_size: int

  ## If `true`, enables Zstandard supercompression to reduce file size when importing textures as Basis Universal.
  var rendering/textures/basis_universal/zstd_supercompression: bool

  ## Specify the compression level for Basis Universal Zstandard supercompression, ranging from `1` to `22`.
  var rendering/textures/basis_universal/zstd_supercompression_level: int

  ## The default texture filtering mode to use for `CanvasItem`'s built-in texture. In shaders, this texture is accessed as `TEXTURE`.
  var rendering/textures/canvas_textures/default_texture_filter: int

  ## The default texture repeating mode to use for `CanvasItem`'s built-in texture. In shaders, this texture is accessed as `TEXTURE`.
  var rendering/textures/canvas_textures/default_texture_repeat: int

  ## The filtering quality to use for `Decal` nodes. When using one of the anisotropic filtering modes, the anisotropic filtering level is controlled by [member rendering/textures/default_filters/anisotropic_filtering_level].
  var rendering/textures/decals/filter: int

  ## Sets the maximum number of samples to take when using anisotropic filtering on textures (as a power of two). A higher sample count will result in sharper textures at oblique angles, but is more expensive to compute. A value of `0` forcibly disables anisotropic filtering, even on materials where it is enabled.
  var rendering/textures/default_filters/anisotropic_filtering_level: int

  ## Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while positive values make mipmapped textures blurrier (even when up close).
  var rendering/textures/default_filters/texture_mipmap_bias: float

  ## If `true`, uses nearest-neighbor mipmap filtering when using mipmaps (also called "bilinear filtering"), which will result in visible seams appearing between mipmap stages. This may increase performance in mobile as less memory bandwidth is used. If `false`, linear mipmap filtering (also called "trilinear filtering") is used.
  var rendering/textures/default_filters/use_nearest_mipmap_filter: bool

  ## The filtering quality to use for `OmniLight3D` and `SpotLight3D` projectors. When using one of the anisotropic filtering modes, the anisotropic filtering level is controlled by [member rendering/textures/default_filters/anisotropic_filtering_level].
  var rendering/textures/light_projectors/filter: int

  ## If `true`, the texture importer will import lossless textures using the PNG format. Otherwise, it will default to using WebP.
  var rendering/textures/lossless_compression/force_png: bool

  ## If `true`, enables texture streaming. This system dynamically loads and unloads texture mipmaps based on visibility, reducing VRAM usage. Useful for projects with many large textures.
  var rendering/textures/streaming/enabled: bool

  ## The time (in milliseconds) per mipmap level of quality decay for textures that are no longer visible. When a streamed texture is not requested by the feedback system (e.g., it's off-screen or occluded), its resolution will gradually decrease by one mipmap level for each interval of this duration.
  var rendering/textures/streaming/inactivity_decay_rate_ms: int

  ## The maximum LOD (mipmap level) that streamed textures can load. Lower values allow higher resolution textures but use more VRAM. Valid values are `0` (full resolution) to `13` (lowest resolution).
  var rendering/textures/streaming/max_lod: int

  ## The maximum number of texture streaming operations (loading/unloading mipmaps) per second. Higher values allow faster adaptation to scene changes but may impact performance.
  var rendering/textures/streaming/max_ops_per_second: int

  ## If `true`, limits the maximum VRAM allocated for streamed textures to the value specified in [member rendering/textures/streaming/memory_budget_mb]. If exceeded, the system reduces the resolution of textures to stay within budget.
  var rendering/textures/streaming/memory_budget_enabled: bool

  ## The maximum VRAM (in megabytes) allocated for streamed textures. If exceeded, the system reduces the resolution of less important textures to stay within budget.
  var rendering/textures/streaming/memory_budget_mb: int

  ## The minimum LOD (mipmap level) that streamed textures start at when loaded. Higher values result in lower initial resolution and faster loading. Valid values are `0` (full resolution) to `13` (lowest resolution).
  var rendering/textures/streaming/min_lod: int

  ## If `true`, the GPU texture compressor will cache the local RenderingDevice and its resources (shaders and pipelines), making subsequent imports faster at the cost of increased memory usage.
  var rendering/textures/vram_compression/cache_gpu_compressor: bool

  ## If `true`, the texture importer will utilize the GPU for compressing textures, improving the import time of large images.
  var rendering/textures/vram_compression/compress_with_gpu: bool

  ## If `true`, the texture importer will import VRAM-compressed textures using the Ericsson Texture Compression 2 algorithm for lower quality textures and normal maps and Adaptable Scalable Texture Compression algorithm for high quality textures (in 4×4 block size).
  var rendering/textures/vram_compression/import_etc2_astc: bool

  ## If `true`, the texture importer will import VRAM-compressed textures using the S3 Texture Compression algorithm (DXT1-5) for lower quality textures and the BPTC algorithm (BC6H and BC7) for high quality textures. This algorithm is only supported on PC desktop platforms and consoles.
  var rendering/textures/vram_compression/import_s3tc_bptc: bool

  ## The default compression method for WebP. Affects both lossy and lossless WebP. A higher value results in smaller files at the cost of compression speed. Decompression speed is mostly unaffected by the compression method. Supported values are 0 to 6. Note that compression methods above 4 are very slow and offer very little savings.
  var rendering/textures/webp_compression/compression_method: int

  ## The default compression factor for lossless WebP. Decompression speed is mostly unaffected by the compression factor. Supported values are 0 to 100.
  var rendering/textures/webp_compression/lossless_compression_factor: float

  ## If `true`, enables `Viewport.use_hdr_2d` on the root Viewport. 2D rendering will use a high dynamic range (HDR) `RGBA16` format framebuffer. Additionally, 2D rendering will be performed on linear values and will be converted using the appropriate transfer function immediately before blitting to the screen.
  var rendering/viewport/hdr_2d: bool

  ## If `true`, enables `Viewport.transparent_bg` on the root viewport. This allows per-pixel transparency to be effective after also enabling [member display/window/size/transparent] and [member display/window/per_pixel_transparency/allowed].
  var rendering/viewport/transparent_background: bool

  ## Set the default Variable Rate Shading (VRS) mode for the main viewport. See `Viewport.vrs_mode` to change this at runtime, and `Viewport.VRSMode` for possible values.
  var rendering/vrs/mode: int

  ## If [member rendering/vrs/mode] is set to Texture, this is the path to default texture loaded as the VRS image.
  var rendering/vrs/texture: String

  ## The ratio of `WorkerThreadPool`'s threads that will be reserved for low-priority tasks. For example, if 10 threads are available and this value is set to `0.3`, 3 of the worker threads will be reserved for low-priority tasks. The actual value won't exceed the number of CPU cores minus one, and if possible, at least one worker thread will be dedicated to low-priority tasks.
  var threading/worker_pool/low_priority_thread_ratio: float

  ## Maximum number of threads to be used by `WorkerThreadPool`. On Web, a value of `-1` means `1`. On other platforms, it means all logical CPU cores available (see `OS.get_processor_count`).
  var threading/worker_pool/max_threads: int

  ## If `true`, enables the analog threshold binding modifier if supported by the XR runtime.
  var xr/openxr/binding_modifiers/analog_threshold: bool

  ## If `true`, enables the D-pad binding modifier if supported by the XR runtime.
  var xr/openxr/binding_modifiers/dpad_binding: bool

  ## If `true`, and [member xr/openxr/view_configuration] is set to `Stereo with Foveated Inset`, and foveated inset is supported, Godot will add and configure an `OpenXRFoveatedInsetViewport` node for rendering the foveated inset.
  var xr/openxr/create_default_foveated_inset_viewport: bool

  ## Action map configuration to load by default.
  var xr/openxr/default_action_map: String

  ## If `true`, Godot will setup and initialize OpenXR on startup.
  var xr/openxr/enabled: bool

  ## Specify how OpenXR should blend in the environment. This is specific to certain AR and passthrough devices where camera images are blended in by the XR compositor.
  var xr/openxr/environment_blend_mode: int

  ## Specifies the message types for which we request debug messages. Requires [member xr/openxr/extensions/debug_utils] to be set and the extension to be supported by the XR runtime.
  var xr/openxr/extensions/debug_message_types: int

  ## Enables debug utilities on XR runtimes that supports the debug utils extension. Sets the maximum severity being reported (0 = disabled, 1 = error, 2 = warning, 3 = info, 4 = verbose).
  var xr/openxr/extensions/debug_utils: int

  ## Specify whether to enable eye tracking for this project. Depending on the platform, additional export configuration may be needed.
  var xr/openxr/extensions/eye_gaze_interaction: bool

  ## If `true` the frame synthesis extension will be activated if supported by the platform.
  var xr/openxr/extensions/frame_synthesis: bool

  ## If `true` the Y value of the motion vectors submitted to the frame synthesis extension will be flipped.
  var xr/openxr/extensions/frame_synthesis/flip_y: bool

  ## If `true` the hand interaction profile extension will be activated if supported by the platform.
  var xr/openxr/extensions/hand_interaction_profile: bool

  ## If `true`, the hand tracking extension is enabled if available.
  var xr/openxr/extensions/hand_tracking: bool

  ## If `true`, support for the controller inferred data source is requested. If supported, you will receive hand tracking data even if the user has a controller in hand, with finger positions automatically inferred from controller input and/or sensors.
  var xr/openxr/extensions/hand_tracking_controller_data_source: bool

  ## If `true`, support for the unobstructed data source is requested. If supported, you will receive hand tracking data based on the actual finger positions of the user often determined by optical tracking.
  var xr/openxr/extensions/hand_tracking_unobstructed_data_source: bool

  ## If `true` we enable the render model extension if available.
  var xr/openxr/extensions/render_model: bool

  ## Specifies the starting bounds for the main spatial container, in meters.
  var xr/openxr/extensions/spatial_container/bounds: Vector3

  ## Specifies the bounds mode, `bounded` or `immersive`, for the main spatial container.
  var xr/openxr/extensions/spatial_container/bounds_mode: int

  ## Enables the spatial container extension.
  var xr/openxr/extensions/spatial_container/enabled: bool

  ## If `true`, we enable the built-in logic for handling anchors. Godot will query (persistent) anchors and manage `OpenXRAnchorTracker` instances for you. If disabled you'll need to create your own spatial and persistence context and perform your own discovery queries.
  var xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection: bool

  ## If `true`, we enable the built-in logic for handling plane detection. Godot will query detected planes (walls, floors, ceilings, etc.) and manage `OpenXRPlaneTracker` instances for you. If disabled you'll need to create your own spatial context and perform your own discovery queries.
  var xr/openxr/extensions/spatial_entity/enable_builtin_plane_detection: bool

  ## If `true`, support for the persistent anchors extension is requested. If supported, you will be able to store spatial anchors and they will be restored on application startup.
  var xr/openxr/extensions/spatial_entity/enable_persistent_anchors: bool

  ## If `true`, support for the plane tracking extension is requested. If supported, you will be able to query information about planes detected by the XR runtime, e.g. walls, floors, etc.
  var xr/openxr/extensions/spatial_entity/enable_plane_tracking: bool

  ## If `true`, support for the spatial anchors extension is requested. If supported, you will be able to register anchor locations in the real world that the XR runtime will adjust as needed and/or potentially share with other headsets.
  var xr/openxr/extensions/spatial_entity/enable_spatial_anchors: bool

  ## If `true`, support for the spatial entity extension is requested. If supported, you will be able to access spatial information about the real environment around you. What information is available is dependent on additional extensions.
  var xr/openxr/extensions/spatial_entity/enabled: bool

  ## The April Tag marker type the built-in marker tracking is set to recognize (if April Tag marker tracking is available and enabled).
  var xr/openxr/extensions/spatial_entity/marker_tracking/april_tag_dict: int

  ## The ArUco marker type the built-in marker tracking is set to recognize (if ArUco marker tracking is available and enabled).
  var xr/openxr/extensions/spatial_entity/marker_tracking/aruco_dict: int

  ## If `true`, support for the marker tracking extension is requested. If supported, you will be able to query information about markers detected by the XR runtime, e.g., QR codes, ArUco markers, and April tags.
  var xr/openxr/extensions/spatial_entity/marker_tracking/enable: bool

  ## Enables the built-in logic for handling marker tracking for each selected marker type. Godot will query markers and manage `OpenXRMarkerTracker` instances for you. If disabled you'll need to create your own spatial context and perform your own discovery queries.
  var xr/openxr/extensions/spatial_entity/marker_tracking/enable_builtin_for_types: int

  ## If `true`, the user presence extension is enabled if available.
  var xr/openxr/extensions/user_presence: bool

  ## Specify whether OpenXR should be configured for an HMD or a hand held device.
  var xr/openxr/form_factor: int

  ## If `true` and foveation is supported, will automatically adjust foveation level based on framerate up to the level set on [member xr/openxr/foveation_level].
  var xr/openxr/foveation_dynamic: bool

  ## If `true` and foveation level is set to anything other than "Disabled", eye-tracked foveation will be used, so long as it's supported by the headset.
  var xr/openxr/foveation_eye_tracked: bool

  ## Applied foveation level if supported.
  var xr/openxr/foveation_level: int

  ## If `true` and foveation is also enabled, subsampled images will be used on Vulkan. This can improve the performance gain from foveated rendering, especially when using high foveation levels.
  var xr/openxr/foveation_with_subsampled_images: bool

  ## Specify the default reference space.
  var xr/openxr/reference_space: int

  ## If `true`, Godot will display an alert modal when OpenXR initialization fails on startup.
  var xr/openxr/startup_alert: bool

  ## If `true`, OpenXR will manage the depth buffer and use the depth buffer for advanced reprojection provided this is supported by the XR runtime. Note that some rendering features in Godot can't be used with this feature.
  var xr/openxr/submit_depth_buffer: bool

  ## Optionally sets a specific API version of OpenXR to initialize in `major.minor.patch` notation. Some XR runtimes gate old behavior behind version checks. This is non-standard OpenXR behavior.
  var xr/openxr/target_api_version: String

  ## Specify the view configuration with which to configure OpenXR setting up either Mono or Stereo rendering.
  var xr/openxr/view_configuration: int

  ## If `true`, Godot will compile shaders required for XR.
  var xr/shaders/enabled: bool

  ## If `true`, enables Dynamic Render Quality for the visionOS XR module. If enabled, you can dynamically set the render quality according to the complexity of your rendered scene. Higher render qualities increase the resolution of the textures provided by the visionOS XR module.
  var xr/visionos/dynamic_render_quality/enable: bool

  ## Set this value to the minimum value that makes sense for your app. The supported range is from `0.0` (exclusive) to `1.0` (inclusive). Setting a maximum render quality that you never use at runtime will use more memory than necessary.
  var xr/visionos/dynamic_render_quality/maximum_quality: float

  ## Enables and initializes visionOS controller tracking.
  var xr/visionos/enable_controller_tracking: bool

  ## Enables and initializes visionOS hand tracking.
  var xr/visionos/enable_hand_tracking: bool

  ## Initial visibility of the system overlays, such as the Home indicator, for the visionOS XR module's immersive scene. Change it at runtime with `VisionOSXRInterface.persistent_system_overlays`. See [url=https://developer.apple.com/documentation/swiftui/view/persistentsystemoverlays(_:)]persistentSystemOverlays(_:)[/url].
  var xr/visionos/persistent_system_overlays: int

  ## Initial visibility of the user's upper limbs for the visionOS XR module's immersive scene. Change it at runtime with `VisionOSXRInterface.upper_limb_visibility`. See [url=https://developer.apple.com/documentation/swiftui/scene/upperlimbvisibility(_:)]upperLimbVisibility(_:)[/url].
  var xr/visionos/upper_limb_visibility: int
