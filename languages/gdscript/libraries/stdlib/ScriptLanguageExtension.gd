## Implement these hooks to register a scripting language with Godot. The editor uses them for code completion, validation, navigation and debugging.
class ScriptLanguageExtension extends ScriptLanguage:
  ## Expose a named constant to scripts running in this language. Register the supplied value in the language’s global scope.
  func _add_global_constant(name: StringName, value: Variant) -> void: pass
  ## Expose a named constant to scripts running in this language. Register the supplied value in the language’s global scope.
  func _add_named_global_constant(name: StringName, value: Variant) -> void: pass
  ## Reindent the specified range of lines according to this language’s block syntax and return the updated source.
  func _auto_indent_code(code: String, from_line: int, to_line: int) -> String: pass
  ## Report whether this backend can inherit from file when Godot queries `ScriptLanguageExtension`.
  func _can_inherit_from_file() -> bool: pass
  ## Report whether this backend can make function when Godot queries `ScriptLanguageExtension`.
  func _can_make_function() -> bool: pass
  ## Compute completion candidates at the cursor marker in the supplied source. Include context from the base path and owner when resolving symbols.
  func _complete_code(code: String, path: String, owner: Object) -> Dictionary: pass
  ## Return a new script resource handled by this language. Source code and ownership are assigned separately.
  func _create_script() -> Object: pass
  ## Engine callback for debug get current stack info in `ScriptLanguageExtension`. Provide the result as `Dictionary[]`.
  func _debug_get_current_stack_info() -> Dictionary[]: pass
  ## Return the current error message to display in the debugger.
  func _debug_get_error() -> String: pass
  ## Engine callback for debug get globals in `ScriptLanguageExtension`. Provide the result as `Dictionary`.
  func _debug_get_globals(max_subitems: int, max_depth: int) -> Dictionary: pass
  ## Return the number of stack frames available for the current debug stop.
  func _debug_get_stack_level_count() -> int: pass
  ## Provide the function for the requested stack frame while the script debugger is paused.
  func _debug_get_stack_level_function(level: int) -> String: pass
  ## Provide the instance for the requested stack frame while the script debugger is paused.
  func _debug_get_stack_level_instance(level: int) -> void*: pass
  ## Provide the line for the requested stack frame while the script debugger is paused.
  func _debug_get_stack_level_line(level: int) -> int: pass
  ## Provide the locals for the requested stack frame while the script debugger is paused.
  func _debug_get_stack_level_locals(level: int, max_subitems: int, max_depth: int) -> Dictionary: pass
  ## Provide the members for the requested stack frame while the script debugger is paused.
  func _debug_get_stack_level_members(level: int, max_subitems: int, max_depth: int) -> Dictionary: pass

  ## Returns the source associated with a given debug stack position.
  func _debug_get_stack_level_source(level: int) -> String: pass
  ## Engine callback for debug parse stack level expression in `ScriptLanguageExtension`. Provide the result as `String`.
  func _debug_parse_stack_level_expression(level: int, expression: String, max_subitems: int, max_depth: int) -> String: pass

  ## Returns the line where the function is defined in the code, or `-1` if the function is not present.
  func _find_function(function: String, code: String) -> int: pass
  ## Release language resources when Godot shuts down the scripting backend.
  func _finish() -> void: pass
  ## Run language maintenance once per engine frame, such as deferred cleanup or profiler updates.
  func _frame() -> void: pass
  ## Return the built in templates requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_built_in_templates(object: StringName) -> Dictionary[]: pass
  ## Return the delimiters recognized by the editor for this language. Supply the opening and closing delimiters for paired forms.
  func _get_comment_delimiters() -> PackedStringArray: pass
  ## Return the delimiters recognized by the editor for this language. Supply the opening and closing delimiters for paired forms.
  func _get_doc_comment_delimiters() -> PackedStringArray: pass
  ## Return the default filename extension used when creating a script in this language.
  func _get_extension() -> String: pass
  ## Return the global class name requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_global_class_name(path: String) -> Dictionary: pass
  ## Return the name requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_name() -> String: pass
  ## Return the public annotations requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_public_annotations() -> Dictionary[]: pass
  ## Return the public constants requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_public_constants() -> Dictionary: pass
  ## Return the public functions requested by Godot from this `ScriptLanguageExtension` implementation.
  func _get_public_functions() -> Dictionary[]: pass
  ## List all script extensions handled by the language so the resource loader can select it.
  func _get_recognized_extensions() -> PackedStringArray: pass
  ## Return the language keywords for editor highlighting. Use `_is_control_flow_keyword` to distinguish control flow.
  func _get_reserved_words() -> PackedStringArray: pass
  ## Return the delimiters recognized by the editor for this language. Supply the opening and closing delimiters for paired forms.
  func _get_string_delimiters() -> PackedStringArray: pass
  ## Return the class name of the script resource implemented by this backend.
  func _get_type() -> String: pass
  ## Report whether this backend handles global class type when Godot queries `ScriptLanguageExtension`.
  func _handles_global_class_type(type: String) -> bool: pass
  ## Report whether this backend has named classes when Godot queries `ScriptLanguageExtension`.
  func _has_named_classes() -> bool: pass
  ## Initialize the scripting backend before Godot starts using the language.
  func _init() -> void: pass
  ## Test whether the editor should highlight the keyword as a control-flow construct.
  func _is_control_flow_keyword(keyword: String) -> bool: pass
  ## Report whether this backend is using templates when Godot queries `ScriptLanguageExtension`.
  func _is_using_templates() -> bool: pass
  ## Resolve the symbol at the supplied code location for editor navigation. Report its kind with a `LOOKUP_RESULT_*` constant.
  func _lookup_code(code: String, symbol: String, path: String, owner: Object) -> Dictionary: pass
  ## Engine callback for make function in `ScriptLanguageExtension`. Provide the result as `String`.
  func _make_function(class_name: String, function_name: String, function_args: PackedStringArray) -> String: pass
  ## Engine callback for make template in `ScriptLanguageExtension`. Provide the result as `Script`.
  func _make_template(template: String, class_name: String, base_class_name: String) -> Script: pass
  ## Engine callback for open in external editor in `ScriptLanguageExtension`. Provide the result as `int`.
  func _open_in_external_editor(script: Script, line: int, column: int) -> int: pass
  ## Report whether this backend overrides external editor when Godot queries `ScriptLanguageExtension`.
  func _overrides_external_editor() -> bool: pass
  ## Engine callback for preferred file name casing in `ScriptLanguageExtension`. Provide the result as `int`.
  func _preferred_file_name_casing() -> int: pass
  ## Engine callback for profiling get accumulated data in `ScriptLanguageExtension`. Provide the result as `int`.
  func _profiling_get_accumulated_data(info_array: ScriptLanguageExtensionProfilingInfo*, info_max: int) -> int: pass
  ## Engine callback for profiling get frame data in `ScriptLanguageExtension`. Provide the result as `int`.
  func _profiling_get_frame_data(info_array: ScriptLanguageExtensionProfilingInfo*, info_max: int) -> int: pass
  ## Engine callback for profiling set save native calls in `ScriptLanguageExtension`. Implement this hook in the backend to respond to the engine request.
  func _profiling_set_save_native_calls(enable: bool) -> void: pass
  ## Engine callback for profiling start in `ScriptLanguageExtension`. Implement this hook in the backend to respond to the engine request.
  func _profiling_start() -> void: pass
  ## Engine callback for profiling stop in `ScriptLanguageExtension`. Implement this hook in the backend to respond to the engine request.
  func _profiling_stop() -> void: pass
  ## Refresh the source and compiled state of scripts managed by this language.
  func _reload_all_scripts() -> void: pass

  ## Reloads all `scripts` from disk and the specifics of how that happens is `ScriptLanguageExtension` specific.
  func _reload_scripts(scripts: Array, soft_reload: bool) -> void: pass

  ## Reloads the given `script` from disk and the specifics of how that happens is `ScriptLanguageExtension` specific.
  func _reload_tool_script(script: Script, soft_reload: bool) -> void: pass
  ## Remove a previously registered constant from the language’s global scope.
  func _remove_named_global_constant(name: StringName) -> void: pass
  ## Report whether this backend supports builtin mode when Godot queries `ScriptLanguageExtension`.
  func _supports_builtin_mode() -> bool: pass
  ## Report whether this backend supports documentation when Godot queries `ScriptLanguageExtension`.
  func _supports_documentation() -> bool: pass
  ## Hook for establishing or releasing the per-thread state required by the language runtime.
  func _thread_enter() -> void: pass
  ## Hook for establishing or releasing the per-thread state required by the language runtime.
  func _thread_exit() -> void: pass
  ## Check the supplied script source. Return validation results with the requested errors, warnings and function information.
  func _validate(script: String, path: String, validate_functions: bool, validate_errors: bool, validate_warnings: bool, validate_safe_lines: bool) -> Dictionary: pass
  ## Return a message explaining why this script path is invalid, or an empty string when the path is allowed.
  func _validate_path(path: String) -> String: pass
  ## Symbol lookup result identifying a script location. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_SCRIPT_LOCATION = 0
  ## Symbol lookup result identifying a class. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS = 1
  ## Symbol lookup result identifying a class constant. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_CONSTANT = 2
  ## Symbol lookup result identifying a class property. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_PROPERTY = 3
  ## Symbol lookup result identifying a class method. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_METHOD = 4
  ## Symbol lookup result identifying a class signal. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_SIGNAL = 5
  ## Symbol lookup result identifying a class enum. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_ENUM = 6
  ## Symbol lookup result identifying a class tbd globalscope. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_TBD_GLOBALSCOPE = 7
  ## Symbol lookup result identifying a class annotation. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_CLASS_ANNOTATION = 8
  ## Symbol lookup result identifying a local constant. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_LOCAL_CONSTANT = 9
  ## Symbol lookup result identifying a local variable. Return this kind from `_lookup_code` to select the editor navigation target.
  const LOOKUP_RESULT_LOCAL_VARIABLE = 10
  ## Upper bound of the lookup result enumeration. Use as an exclusive limit when iterating.
  const LOOKUP_RESULT_MAX = 11

  ## The option is local to the location of the code completion query - e.g. a local variable. Subsequent value of location represent options from the outer class, the exact value represent how far they are (in terms of inner classes).
  const LOCATION_LOCAL = 0

  ## The option is from the containing class or a parent class, relative to the location of the code completion query. Perform a bitwise OR with the class depth (e.g. `0` for the local class, `1` for the parent, `2` for the grandparent, etc.) to store the depth of an option in the class or a parent class.
  const LOCATION_PARENT_MASK = 256

  ## The option is from user code which is not local and not in a derived class (e.g. Autoload Singletons).
  const LOCATION_OTHER_USER_CODE = 512

  ## The option is from other engine code, not covered by the other enum constants - e.g. built-in classes.
  const LOCATION_OTHER = 1024
  ## Classify a suggestion as class so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_CLASS = 0
  ## Classify a suggestion as function so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_FUNCTION = 1
  ## Classify a suggestion as signal so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_SIGNAL = 2
  ## Classify a suggestion as variable so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_VARIABLE = 3
  ## Classify a suggestion as member so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_MEMBER = 4
  ## Classify a suggestion as enum so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_ENUM = 5
  ## Classify a suggestion as constant so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_CONSTANT = 6
  ## Classify a suggestion as node path so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_NODE_PATH = 7
  ## Classify a suggestion as file path so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_FILE_PATH = 8
  ## Classify a suggestion as plain text so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_PLAIN_TEXT = 9
  ## Classify a suggestion as keyword so the editor can choose its completion icon.
  const CODE_COMPLETION_KIND_KEYWORD = 10
  ## Upper bound of the code completion kind enumeration. Use as an exclusive limit when iterating.
  const CODE_COMPLETION_KIND_MAX = 11
