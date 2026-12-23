import "core:unicode/tools/ucd"

// Use `import "core:unicode/tools/ucd"` for ucd support. The module provides `append_to_dynamic_range`, `case_table`, `decode_rune` and `destroy_case_table`.
package ucd
  // Convert append to dynamic range. The allocator determines the lifetime of the returned storage.
  append_to_dynamic_range :: proc(dr: ^Dynamic_Range, range: Range_Rune, allocator := context.allocator)

  // Builds the simple case mapping table for `mapping` from the Unicode data.
  case_table :: proc(ud: ^Unicode_Data, mapping: Case_Mapping, allocator := context.allocator) -> (ct: Case_Table)
  // Decode rune for `unicode.tools.ucd`. Possible results include `.Invalid_Hex_Number`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L8)
  decode_rune :: proc(str: string) -> (cp1, cp2: rune, err: Error)
  // Destroy case table for `unicode.tools.ucd`. Usage: `ucd.destroy_case_table(ct)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/types.odin#L705)
  destroy_case_table :: proc(ct: Case_Table)
  // Destroy dynamic range for `unicode.tools.ucd`. Usage: `ucd.destroy_dynamic_range(dr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/types.odin#L683)
  destroy_dynamic_range :: proc(dr: Dynamic_Range)
  // Destroy general category ranges for `unicode.tools.ucd`. Usage: `ucd.destroy_general_category_ranges(gcr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/types.odin#L710)
  destroy_general_category_ranges :: proc(gcr: [General_Category]Dynamic_Range)

  // This function destroys a `Prop_List` created by `load_property_list`.
  destroy_property_list :: proc(props: Prop_List)
  // Destroy unicode data for `unicode.tools.ucd`. Usage: `ucd.destroy_unicode_data(unicode_data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L166)
  destroy_unicode_data :: proc(unicode_data: Unicode_Data)
  // Extra digits for `unicode.tools.ucd`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L220)
  extra_digits :: proc(ud: ^Unicode_Data, allocator := context.allocator) -> (Dynamic_Range)
  // Gc ranges for `unicode.tools.ucd`. Updates `range.first` and `range.last`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L179)
  gc_ranges :: proc(ud: ^Unicode_Data, allocator := context.allocator) -> (lst: [General_Category]Dynamic_Range)
  // Load property list for `unicode.tools.ucd`. Usage: `ucd.load_property_list(filename, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L344)
  load_property_list :: proc(filename: string, allocator := context.allocator) -> (props: Prop_List, err: Error)
  // Load unicode data for `unicode.tools.ucd`. Usage: `ucd.load_unicode_data(filename, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/tools/ucd/ucd.odin#L29)
  load_unicode_data :: proc(filename: string, allocator := context.allocator) -> (unicode_data: Unicode_Data, err: Error)
  // Entry point for the `unicode.tools.ucd` example. Run the package directly to exercise the sample.
  main :: proc()
  // Convert string to general category. Inspect `err` before consuming the other returned values.
  string_to_general_category :: proc(str: string) -> (gc: General_Category, err: Error)
  // Convert string to proplist property. Inspect `err` before consuming the other returned values.
  string_to_proplist_property :: proc(str: string) -> (prop: Prop_List_Property, err: Error)

  // Writes a `Case_Table` as the `<name>_ranges` and `<name>_singlets` arrays used by `to_upper`, `to_lower` and `to_title`.
  write_case_table :: proc(writer: io.Writer, name: string, ct: Case_Table)
  // Write range to the destination.
  write_range :: proc(writer: io.Writer, name: union{string, General_Category}, range: Dynamic_Range)

  // Formats a `Dynamic_Range` into a set of fixed length arrays and writes them to an `io.Writer`. The value of the parameter `name` will be used as a prefix to the array names.
  write_range_arrays :: proc(writer: io.Writer, name: string, range: Dynamic_Range)
