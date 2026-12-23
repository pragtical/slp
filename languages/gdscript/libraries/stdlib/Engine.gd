## Provides access to engine properties.
class Engine extends Object:

  ## Captures and returns backtraces from all registered script languages.
  func capture_script_backtraces(include_variables: bool = false) -> ScriptBacktrace[]: pass

  ## Returns the name of the CPU architecture the Godot binary was built for. Possible return values include `"x86_64"`, `"x86_32"`, `"arm64"`, `"arm32"`, `"rv64"`, `"ppc64"`, `"loongarch64"`, `"wasm64"`, and `"wasm32"`.
  func get_architecture_name() -> String: pass

  ## Returns the engine author information as a `Dictionary`, where each entry is an `Array` of strings with the names of notable contributors to the Godot Engine: `lead_developers`, `founders`, `project_managers`, and `developers`.
  func get_author_info() -> Dictionary: pass

  ## Returns an `Array` of dictionaries with copyright information for every component of Godot's source code.
  func get_copyright_info() -> Dictionary[]: pass

  ## Returns a `Dictionary` of categorized donor names. Each entry is an `Array` of strings:
  func get_donor_info() -> Dictionary: pass

  ## Returns the total number of frames drawn since the engine started.
  func get_frames_drawn() -> int: pass

  ## Returns the average frames rendered every second (FPS), also known as the framerate.
  func get_frames_per_second() -> float: pass

  ## Returns a `Dictionary` of licenses used by Godot and included third party components. Each entry is a license name (such as "[url=https://en.wikipedia.org/wiki/MIT_License#Ambiguity_and_variants]Expat[/url]") and its associated text.
  func get_license_info() -> Dictionary: pass

  ## Returns the full Godot license text.
  func get_license_text() -> String: pass

  ## Returns the instance of the `MainLoop`. This is usually the main `SceneTree` and is the same as `Node.get_tree`.
  func get_main_loop() -> MainLoop: pass

  ## Returns the total number of frames passed since the engine started. This number is increased every physics frame. See also `get_process_frames`.
  func get_physics_frames() -> int: pass

  ## Returns the fraction through the current physics tick we are at the time of rendering the frame. This can be used to implement fixed timestep interpolation.
  func get_physics_interpolation_fraction() -> float: pass

  ## Returns the total number of frames passed since the engine started. This number is increased every process frame, regardless of whether the render loop is enabled. See also `get_frames_drawn` and `get_physics_frames`.
  func get_process_frames() -> int: pass

  ## Returns an instance of a `ScriptLanguage` with the given `index`.
  func get_script_language(index: int) -> ScriptLanguage: pass

  ## Returns the number of available script languages. Use with `get_script_language`.
  func get_script_language_count() -> int: pass

  ## Returns the global singleton with the given `name`, or `null` if it does not exist. Often used for plugins. See also `has_singleton` and `get_singleton_list`.
  func get_singleton(name: StringName) -> Object: pass

  ## Returns a list of names of all available global singletons. See also `get_singleton`.
  func get_singleton_list() -> PackedStringArray: pass

  ## Returns the current engine version information as a `Dictionary` containing the following entries:
  func get_version_info() -> Dictionary: pass

  ## Returns the path to the `MovieWriter`'s output file, or an empty string if the engine wasn't started in Movie Maker mode. The default path can be changed in [member ProjectSettings.editor/movie_writer/movie_file].
  func get_write_movie_path() -> String: pass

  ## Returns `true` if a singleton with the given `name` exists in the global scope. See also `get_singleton`.
  func has_singleton(name: StringName) -> bool: pass

  ## Returns `true` if the script is currently running inside the editor, otherwise returns `false`. This is useful for `@tool` scripts to conditionally draw editor helpers, or prevent accidentally running "game" code that would affect the scene state while in the editor:
  func is_editor_hint() -> bool: pass

  ## Returns `true` if the engine is running embedded in the editor. This is useful to prevent attempting to update window mode or window flags that are not supported when running the project embedded in the editor.
  func is_embedded_in_editor() -> bool: pass

  ## Returns `true` if the engine is inside the fixed physics process step of the main loop.
  func is_in_physics_frame() -> bool: pass

  ## Registers a `ScriptLanguage` instance to be available with `ScriptServer`.
  func register_script_language(language: ScriptLanguage) -> int: pass

  ## Registers the given `Object` `instance` as a singleton, available globally under `name`. Useful for plugins.
  func register_singleton(name: StringName, instance: Object) -> void: pass

  ## Unregisters the `ScriptLanguage` instance from `ScriptServer`.
  func unregister_script_language(language: ScriptLanguage) -> int: pass

  ## Removes the singleton registered under `name`. The singleton object is not freed. Only works with user-defined singletons registered with `register_singleton`.
  func unregister_singleton(name: StringName) -> void: pass

  ## The maximum number of frames that can be rendered every second (FPS). A value of `0` means the framerate is uncapped.
  var max_fps: int

  ## The maximum number of physics steps that can be simulated each rendered frame.
  var max_physics_steps_per_frame: int

  ## How much physics ticks are synchronized with real time. If `0` or less, the ticks are fully synchronized. Higher values cause the in-game clock to deviate more from the real clock, but they smooth out framerate jitters.
  var physics_jitter_fix: float

  ## The number of fixed iterations per second. This controls how often physics simulation and the `Node._physics_process` method are run.
  var physics_ticks_per_second: int

  ## If `false`, stops printing error and warning messages to the console and editor Output log. This can be used to hide error and warning messages during unit test suite runs. This property is equivalent to the [member ProjectSettings.application/run/disable_stderr] project setting.
  var print_error_messages: bool

  ## If `false`, stops printing messages (for example using [method @GlobalScope.print]) to the console, log files, and editor Output log. This property is equivalent to the [member ProjectSettings.application/run/disable_stdout] project setting.
  var print_to_stdout: bool

  ## The speed multiplier at which the in-game clock updates, compared to real time. For example, if set to `2.0` the game runs twice as fast, and if set to `0.5` the game runs half as fast.
  var time_scale: float
