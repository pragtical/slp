import "core:sys/orca"

// Use `import "core:sys/orca"` for orca support. The module provides `abort`, `arena_push_array`, `arena_push_type` and `create_odin_logger`.
package orca
  // Terminate the running process immediately. Normal cleanup may not run.
  abort :: proc(msg: cstring, loc := #caller_location)
  // Returns `([^]T)(arena_push_aligned(arena, size_of(T) * count, align_of(T)))[:count]`.
  arena_push_array :: proc(arena: ^arena, $T: typeid, count: u64) -> []T
  // Returns `(^T)(arena_push_aligned(arena, size_of(T), align_of(T)))`.
  arena_push_type :: proc(arena: ^arena, $T: typeid) -> ^T
  // Create odin logger for `sys.orca`. Usage: `orca.create_odin_logger(lowest, ident)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/odin.odin#L7)
  create_odin_logger :: proc(lowest := runtime.Logger_Level.Debug, ident := "") -> runtime.Logger
  // Returns `file_read(file, u64(len(slice)), raw_data(slice))`.
  file_read_slice :: proc(file: file, slice: []char) -> u64
  // Returns `file_write(file, u64(len(slice)), raw_data(slice))`.
  file_write_slice :: proc(file: file, slice: []char) -> u64

  // Same as `list_entry` but `elt` might be `nil`.
  list_checked_entry :: proc(elt: ^list_elt, $T: typeid, $member: string) -> ^T

  // Get the entry for a given list element.
  list_entry :: proc(elt: ^list_elt, $T: typeid, $member: string) -> ^T
  // Returns `list_checked_entry(list.first, T, member)`.
  list_first_entry :: proc(list: ^list, $T: typeid, $member: string) -> ^T
  // Returns `list_checked_entry(list.last, T, member)`.
  list_last_entry :: proc(list: ^list, $T: typeid, $member: string) -> ^T
  // List pop back entry for `sys.orca`. Usage: `orca.list_pop_back_entry(list, T, member)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L164)
  list_pop_back_entry :: proc(list: ^list, $T: typeid, $member: string) -> ^T
  // List pop front entry for `sys.orca`. Usage: `orca.list_pop_front_entry(list, T, member)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L156)
  list_pop_front_entry :: proc(list: ^list, $T: typeid, $member: string) -> ^T
  // Log error for `sys.orca`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L9)
  log_error :: proc(msg: cstring, loc := #caller_location)
  // Log info for `sys.orca`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L29)
  log_info :: proc(msg: cstring, loc := #caller_location)
  // Log typed for `sys.orca`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/odin.odin#L11)
  log_typed :: proc(level: log_level, msg: cstring, loc := #caller_location)
  // Log warning for `sys.orca`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L19)
  log_warning :: proc(msg: cstring, loc := #caller_location)

  // The prototype of a procedure to modify a memory reservation.
  mem_modify_proc :: proc(_context: ^base_allocator, ptr: rawptr, size: u64)

  // The prototype of a procedure to reserve memory from the system.
  mem_reserve_proc :: proc(_context: ^base_allocator, size: u64) -> rawptr
  // Odin logger proc for `sys.orca`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/odin.odin#L21)
  odin_logger_proc :: proc(logger_data: rawptr, level: runtime.Logger_Level, text: string, options: runtime.Logger_Options, location := #caller_location)
  // Str16 list first for `sys.orca`. Usage: `orca.str16_list_first(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L216)
  str16_list_first :: proc(sl: ^str16_list) -> str16
  // Returns `list_for(&list.list, elt, str16_elt, "listElt")`.
  str16_list_for :: proc(list: ^str16_list, elt: ^^list_elt) -> (^str16_elt, bool)
  // Str16 list last for `sys.orca`. Usage: `orca.str16_list_last(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L224)
  str16_list_last :: proc(sl: ^str16_list) -> str16
  // Str32 list first for `sys.orca`. Usage: `orca.str32_list_first(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L236)
  str32_list_first :: proc(sl: ^str32_list) -> str32
  // Returns `list_for(&list.list, elt, str32_elt, "listElt")`.
  str32_list_for :: proc(list: ^str32_list, elt: ^^list_elt) -> (^str32_elt, bool)
  // Str32 list last for `sys.orca`. Usage: `orca.str32_list_last(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L244)
  str32_list_last :: proc(sl: ^str32_list) -> str32
  // Returns `list_empty(list.list)`.
  str8_list_empty :: proc(list: str8_list) -> bool
  // Str8 list first for `sys.orca`. Usage: `orca.str8_list_first(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L190)
  str8_list_first :: proc(sl: ^str8_list) -> str8
  // Returns `list_for(&list.list, elt, str8_elt, "listElt")`.
  str8_list_for :: proc(list: ^str8_list, elt: ^^list_elt) -> (^str8_elt, bool)
  // Str8 list last for `sys.orca`. Usage: `orca.str8_list_last(sl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L198)
  str8_list_last :: proc(sl: ^str8_list) -> str8
  // UI box draw proc for `sys.orca`. Usage: `orca.ui_box_draw_proc(arg0, arg1)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/orca.odin#L1979)
  ui_box_draw_proc :: proc(arg0: ^ui_box, arg1: rawptr)
  // Returns `ui_box_begin_str8(name)`.
  ui_container :: proc(name: string) -> ^ui_box
  // UI menu for `sys.orca`. Delegates to `ui_menu_begin_str8(key, name)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L262)
  ui_menu :: proc(key, name: string)
  // UI menu bar for `sys.orca`. Delegates to `ui_menu_bar_begin_str8(key)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/orca/macros.odin#L267)
  ui_menu_bar :: proc(key: string)
