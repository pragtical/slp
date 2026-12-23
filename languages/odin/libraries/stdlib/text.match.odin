import "core:text/match"

// Use `import "core:text/match"` for match support. The module provides `capture_to_close`, `check_capture`, `class_end` and `end_capture`.
package text_match
  // Convert capture to close.
  capture_to_close :: proc(ms: ^Match_State) -> (int, Error)
  // Check capture for `text.match`. When `l < 0 || l >= ms.level || ms.capture[l].len == CAP_UNFINISHED`, returns `0, .Invalid_Capture_Index`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L143)
  check_capture :: proc(ms: ^Match_State, l: rune) -> (int, Error)
  // Class end for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L169)
  class_end :: proc(ms: ^Match_State, p: int) -> (step: int, err: Error)
  // End capture for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L389)
  end_capture :: proc(ms: ^Match_State, s, p: int) -> (res: int, err: Error)

  // find a pattern with in a haystack with an offset allow_memfind will speed up simple searches
  find_aux :: proc(haystack, pattern: string, offset: int, allow_memfind: bool, matches: ^[MAX_CAPTURES]Match) -> (captures: int, err: Error)

  // iterative find with zeroth capture only assumes captures is zeroed on first iteration resets captures to zero on last iteration
  gfind :: proc(haystack: ^string, pattern: string, captures: ^[MAX_CAPTURES]Match) -> (res: string, ok: bool)

  // iterative matching which returns the 0th/1st match rest has to be used from captures assumes captures is zeroed on first iteration resets captures to zero on last iteration
  gmatch :: proc(haystack: ^string, pattern: string, captures: ^[MAX_CAPTURES]Match) -> (res: string, ok: bool)

  // uses temp builder to build initial string - then allocates the result
  gsub_allocator :: proc(haystack, pattern, replace: string, allocator := context.allocator) -> string

  // gsub with builder, replace patterns found with the replace content
  gsub_builder :: proc(builder: ^strings.Builder, haystack, pattern, replace: string) -> string

  // call a procedure on every match in the haystack
  gsub_with :: proc(haystack, pattern: string, data: rawptr, call: Gsub_Proc)

  // helper call to quick search for special characters
  index_special :: proc(text: string) -> int
  // Test whether the input is alnum under the rules of `text.match`.
  is_alnum :: proc(c: rune) -> bool

  // continuation byte?
  is_cont :: proc(b: byte) -> bool
  // Test whether the input is graph under the rules of `text.match`.
  is_graph :: proc(c: rune) -> bool
  // Test whether the input is xdigit under the rules of `text.match`.
  is_xdigit :: proc(c: rune) -> bool
  // Lmem find for `text.match`. When `l2 == 0`, returns `0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L613)
  lmem_find :: proc(s1, s2: string) -> int
  // Match for `text.match`. Possible results include `.OK` and `.Invalid_Pattern_Capture`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L415)
  match :: proc(ms: ^Match_State, s, p: int) -> (unused: int, err: Error)
  // Match balance for `text.match`. When `p >= len(ms.pattern) - 1`, returns `INVALID, .Invalid_Pattern_Capture`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L283)
  match_balance :: proc(ms: ^Match_State, s, p: int) -> (unused: int, err: Error)
  // Match bracket class for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L216)
  match_bracket_class :: proc(ms: ^Match_State, c: rune, p, ec: int) -> (sig: bool, err: Error)
  // Match capture for `text.match`. When `len(ms.src) - s >= length`, returns `s + length, .OK`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L403)
  match_capture :: proc(ms: ^Match_State, s: int, char: rune) -> (res: int, err: Error)
  // Match class for `text.match`. Usage: `text_match.match_class(c, cl)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L45)
  match_class :: proc(c: rune, cl: rune) -> (res: bool)
  // Match default for `text.match`. When `result == INVALID`, returns `match(ms, s, ep + 1)`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L511)
  match_default :: proc(ms: ^Match_State, s, p: int) -> (unused: int, err: Error)

  // get the capture at the "correct" spot, as spot 0 is reserved for the first match
  matcher_capture :: proc(matcher: ^Matcher, index: int, loc := #caller_location) -> string

  // get the raw match out of the captures, skipping spot 0
  matcher_capture_raw :: proc(matcher: ^Matcher, index: int, loc := #caller_location) -> Match

  // get a slice of all valid captures above the first match
  matcher_captures_slice :: proc(matcher: ^Matcher) -> []Match

  // find the first match and return the byte start / end position in the string, true on success
  matcher_find :: proc(matcher: ^Matcher) -> (start, end: int, ok: bool)

  // init using haystack & pattern and an optional byte offset
  matcher_init :: proc(haystack, pattern: string, offset: int = 0) -> (res: Matcher)

  // find the first match and return the matched word, true on success
  matcher_match :: proc(matcher: ^Matcher) -> (word: string, ok: bool)

  // iteratively match the haystack till it cant find any matches
  matcher_match_iter :: proc(matcher: ^Matcher) -> (res: string, index: int, ok: bool)
  // Maximum expand for `text.match`. When `result != INVALID`, returns `result, .OK`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L323)
  max_expand :: proc(ms: ^Match_State, s, p, ep: int) -> (res: int, err: Error)
  // Minimum expand for `text.match`. When `result != INVALID`, returns `result, .OK`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L353)
  min_expand :: proc(ms: ^Match_State, s, p, ep: int) -> (res: int, err: Error)
  // Pattern case insensitive allocator for `text.match`. Usage: `text_match.pattern_case_insensitive_allocator(pattern, cap, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L847)
  pattern_case_insensitive_allocator :: proc(pattern: string, cap: int = 256, allocator := context.allocator) -> string

  // rebuilds a pattern into a case insensitive pattern
  pattern_case_insensitive_builder :: proc(builder: ^strings.Builder, pattern: string) -> string
  // Push captures for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L574)
  push_captures :: proc(ms: ^Match_State, s, e: int, matches: []Match) -> (nlevels: int, err: Error)
  // Push onecapture for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L549)
  push_onecapture :: proc(ms: ^Match_State,  i: int,  s: int, e: int, matches: []Match) -> (err: Error)
  // Single match for `text.match`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L259)
  single_match :: proc(ms: ^Match_State, s, p, ep: int) -> (matched: bool, schar_size: int, err: Error)
  // Start capture for `text.match`. Updates `ms.level`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L374)
  start_capture :: proc(ms: ^Match_State, s, p, what: int) -> (res: int, err: Error)

  // find the first utf8 charater and its size and advance the index return an error if the character is an error
  utf8_advance :: proc(bytes: string, index: ^int) -> (c: rune, err: Error)
  // UTF8 next for `text.match`. Usage: `text_match.utf8_next(bytes, a)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L131)
  utf8_next :: proc(bytes: string, a: int) -> int

  // find the first utf8 charater and its size, return an error if the character is an error
  utf8_peek :: proc(bytes: string) -> (c: rune, size: int, err: Error)
  // UTF8 prev for `text.match`. Usage: `text_match.utf8_prev(bytes, a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/match/strlib.odin#L120)
  utf8_prev :: proc(bytes: string, a, b: int) -> int
