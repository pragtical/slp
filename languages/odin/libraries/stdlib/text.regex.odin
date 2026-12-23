import "core:text/regex"


// A complete suite for using Regular Expressions to match and capture text.
package regex

  // Free all data allocated by the `match_and_allocate_capture` procedure.
  destroy_capture :: proc(capture: Capture, allocator := context.allocator)

  // Free all data allocated by the `create_iterator` procedure.
  destroy_iterator :: proc(it: Match_Iterator, allocator := context.allocator)

  // Free all data allocated by the `create*` procedures.
  destroy_regex :: proc(regex: Regular_Expression, allocator := context.allocator)

  // Iterate over a `Match_Iterator` and return successive captures.
  match_iterator :: proc(it: ^Match_Iterator) -> (result: Capture, index: int, ok: bool)

  // Allocate a `Capture` in advance for use with `match`. This can save some time if you plan on performing several matches at once and only need the results between matches.
  preallocate_capture :: proc(allocator := context.allocator) -> (result: Capture)

  // Reset an iterator, allowing it to be run again as if new.
  reset :: proc(it: ^Match_Iterator)
