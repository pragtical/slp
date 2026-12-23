import "core:debug/trace"


// Captures and resolves stack traces for debugging purpose.
package debug_trace

  // An assertion failure procedure that prints a back trace.
  assertion_failure_proc :: proc(prefix, message: string, loc: runtime.Source_Code_Location) -> !
  // Locations destroy for `debug.trace`. Delegates to `_locations_destroy(locations, allocator)`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/trace.odin#L129)
  locations_destroy :: proc(locations: []Location, allocator := context.allocator)

  // Print locations to stderr.
  print :: proc(locations: []Location, padding := "\t")

  // See the procedure group `resolve`.
  resolve_const :: proc(bt: Capture_Const, allocator := context.allocator, temp_allocator := context.temp_allocator) -> (out: []Location, err: Resolve_Error)
  // Resolve error string for `debug.trace`. Usage: `debug_trace.resolve_err_string(err)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/trace.odin#L89)
  resolve_err_string :: proc(err: Resolve_Error) -> string

  // See the procedure group `resolve`.
  resolve_n :: proc(bt: Capture, allocator := context.allocator, temp_allocator := context.temp_allocator) -> (out: []Location, err: Resolve_Error)
  // Tracking allocator for `debug.trace`. Usage: `debug_trace.tracking_allocator(data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/allocator.odin#L154)
  tracking_allocator :: proc(data: ^Tracking_Allocator) -> mem.Allocator
  // Tracking allocator clear for `debug.trace`. Updates `t.current_memory_allocated`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/allocator.odin#L104)
  tracking_allocator_clear :: proc(t: ^Tracking_Allocator)
  // Tracking allocator destroy for `debug.trace`. Updates `t.allocation_map` and `t.bad_free_array`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/allocator.odin#L96)
  tracking_allocator_destroy :: proc(t: ^Tracking_Allocator)
  // Tracking allocator print results for `debug.trace`. Usage: `debug_trace.tracking_allocator_print_results(t, temp_allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/allocator.odin#L287)
  tracking_allocator_print_results :: proc(t: ^Tracking_Allocator, temp_allocator := context.temp_allocator)
  // Tracking allocator reset for `debug.trace`. Updates `t.current_memory_allocated`, `t.peak_memory_allocated` and `t.total_allocation_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/debug/trace/allocator.odin#L113)
  tracking_allocator_reset :: proc(t: ^Tracking_Allocator)
