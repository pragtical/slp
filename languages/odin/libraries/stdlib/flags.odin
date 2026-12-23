import "core:flags"


// Command-line argument parser.
package flags

  // Combines an ANSI foreground color code with a text style.
  color_code :: proc(color: string, style: Color_Style = .Normal) -> string

  // Get a struct field by its field name or `name` subtag.
  get_field_by_name :: proc(model: ^$T, name: string) -> (result: reflect.Struct_Field, index: int, error: Error)

  // Get a struct field by its `pos` subtag.
  get_field_by_pos :: proc(model: ^$T, pos: int) -> (result: reflect.Struct_Field, index: int, ok: bool)

  // Get a struct field by its `short` subtag.
  get_field_by_short :: proc(data_type: typeid, name: string) -> (result: reflect.Struct_Field, index: int, ok: bool)
  // Read field name for `flags`.
  get_field_name :: proc(field: reflect.Struct_Field) -> string
  // Read field position for `flags`.
  get_field_pos :: proc(field: reflect.Struct_Field) -> (int, bool)
  // Read field short for `flags`.
  get_field_short :: proc(field: reflect.Struct_Field) -> (string, bool)

  // Get the value for a subtag.
  get_subtag :: proc(tag, id: string) -> (value: string, ok: bool)
  // Make color styles for `flags`. Updates `styles.error`, `styles.heading` and `styles.identifier`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/color.odin#L46)
  make_color_styles :: proc(use_color: bool, palette: Color_Palette) -> (styles: Color_Styles)
  // Owns value for `flags`. Possible results include `.File`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/internal_rtti.odin#L657)
  owns_value :: proc(type_info: ^runtime.Type_Info) -> bool
  // Consume and set pointer by base type from the `flags` input.
  parse_and_set_pointer_by_base_type :: proc(ptr: rawptr, str: string, type_info: ^runtime.Type_Info) -> bool

  // This proc exists to make error handling easier, since everything in the base type one above works on booleans. It's a simple parsing error if it's false.
  parse_and_set_pointer_by_named_type :: proc(ptr: rawptr, str: string, data_type: typeid, arg_tag: string, out_error: ^Error)
  // Consume and set pointer by type from the `flags` input. Check the parse error before using the result.
  parse_and_set_pointer_by_type :: proc(ptr: rawptr, str: string, type_info: ^runtime.Type_Info, arg_tag: string, out_owned: ^bool) -> (error: Error)
  // Consume one odin arg from the `flags` input. Check the parse error before using the result.
  parse_one_odin_arg :: proc(model: ^$T, parser: ^Parser, arg: string) -> (error: Error)
  // Consume one unix arg from the `flags` input.
  parse_one_unix_arg :: proc(model: ^$T, parser: ^Parser, arg: string) -> (

  // Parse a number of requirements specifier.
  parse_requirements :: proc(str: string) -> (minimum, maximum: int, ok: bool)

  // Parse one or more declared single-dash short options. Every option before the last must be boolean; the final option may consume a value.
  parse_unix_short_arg :: proc(model: ^$T, parser: ^Parser, arg: string) -> (
  // Register field for `flags`. Usage: `flags.register_field(parser, field, index)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/internal_assignment.odin#L76)
  register_field :: proc(parser: ^Parser, field: reflect.Struct_Field, index: int) -> Error

  // Set the global custom flag checker.
  register_flag_checker :: proc(checker: Custom_Flag_Checker)

  // Set the global custom type setter.
  register_type_setter :: proc(setter: Custom_Type_Setter)
  // Release value for `flags`. Usage: `flags.release_value(type_info, ptr, owned)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/internal_rtti.odin#L662)
  release_value :: proc(type_info: ^runtime.Type_Info, ptr: rawptr, owned: bool)
  // Replace owned value for `flags`. Usage: `flags.replace_owned_value(parser, type_info, old_value, new_value, new_owned)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/internal_rtti.odin#L703)
  replace_owned_value :: proc(parser: ^Parser, type_info: ^runtime.Type_Info, old_value, new_value: rawptr, new_owned: bool)
  // Reserve owned value for `flags`. Usage: `flags.reserve_owned_value(parser)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/internal_rtti.odin#L693)
  reserve_owned_value :: proc(parser: ^Parser) -> Error
  // Set bit for `flags`.
  set_bit :: proc(ba: ^bit_array.Bit_Array, index: int, set_to := true) -> Error

  // Set a `-map:key=value` argument.
  set_key_value :: proc(model: ^$T, parser: ^Parser, name, key, value: string) -> (error: Error)

  // Set a `-flag` argument, Odin-style.
  set_odin_flag :: proc(model: ^$T, parser: ^Parser, name: string) -> (error: Error)

  // Set a `-flag:option` argument.
  set_option :: proc(model: ^$T, parser: ^Parser, name, option: string) -> (error: Error)
  // Set unbounded integer by type for `flags`.
  set_unbounded_integer_by_type :: proc(ptr: rawptr, value: $T, data_type: typeid)
  // Test whether the input should colorize for `flags`. When `os.get_env("NO_COLOR", context.temp_allocator) != ""`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/flags/color.odin#L21)
  should_colorize :: proc(mode: Color_Mode, stream: io.Stream) -> bool

  // Validate that all the required arguments are set and that the set arguments are up to the program's expectations.
  validate_arguments :: proc(model: ^$T, parser: ^Parser) -> Error

  // This proc is used to assert that `T` meets the expectations of the library.
  validate_structure :: proc(model_type: $T, style: Parsing_Style, loc := #caller_location)
  // Write styled to the destination.
  write_styled :: proc(builder: ^strings.Builder, text, prefix, reset: string)
