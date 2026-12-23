import "core:diff"


// Differences between two sequences: which tokens of `a` were deleted and which tokens of `b` were inserted.
package diff
  // Returns `(box.a_hi - box.a_lo) + (box.b_hi - box.b_lo)`.
  box_size :: proc(box: Box) -> int

  // Frees `c` with the allocator it was made with.
  changes_destroy :: proc(c: Changes, allocator: runtime.Allocator, loc := #caller_location)

  // Makes `Changes` from a caller-provided buffer of at least `changes_size(n, m)` words.
  changes_from_buffer :: proc(n, m: int, bits: []u64, loc := #caller_location) -> Changes
  // Changes make for `diff`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/diff.odin#L60)
  changes_make :: proc(n, m: int, allocator: runtime.Allocator, loc := #caller_location) -> (c: Changes, err: runtime.Allocator_Error)

  // Returns the number of words `Changes` needs for inputs of length `n` and `m`.
  changes_size :: proc(n, m: int) -> (words: int)

  // Compacts `a`'s side against `b`, then `b`'s side against `a`.
  compact :: proc(a, b: []i32, indents: []u8, id_count: int, changes: Changes, s: ^Scratch, opts: Options, loc := #caller_location)
  // Compact can slide down for `diff`. Usage: `diff.compact_can_slide_down(w)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/compact.odin#L281)
  compact_can_slide_down :: proc(w: ^Compact_Walk) -> bool
  // Compact can slide up for `diff`. Usage: `diff.compact_can_slide_up(w)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/compact.odin#L289)
  compact_can_slide_up :: proc(w: ^Compact_Walk) -> bool

  // The group before the first unchanged token of `side`.
  compact_first_group :: proc(c: Changes, side: Compact_Side) -> Group

  // Moves `g` to the next group of `side`, just past the unchanged token that ends it. False at the last group.
  compact_next_group :: proc(c: Changes, side: Compact_Side, g: ^Group) -> bool

  // Moves `g` to the previous group of `side`, just before the unchanged token that starts it. False at the first.
  compact_prev_group :: proc(c: Changes, side: Compact_Side, g: ^Group) -> bool

  // Where the run of changed tokens ending just before `end` starts.
  compact_run_start :: proc(c: Changes, side: Compact_Side, end: int) -> (start: int)

  // Slides the group down one token, taking in any group it then touches. The partner moves to the next group.
  compact_slide_down :: proc(w: ^Compact_Walk)

  // Slides the group up one token, taking in any group it then touches. The partner moves to the previous group.
  compact_slide_up :: proc(w: ^Compact_Walk)
  // Diff buffer for `diff`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/diff.odin#L137)
  diff_buffer :: proc(a, b: []$T, changes: Changes, scratch: []byte, opts := Options{}, loc := #caller_location)

  // Diffs already-interned inputs: equal tokens share an ID, and every ID is in `[0, id_count)`.
  diff_interned_buffer :: proc(a, b: []i32, id_count: int, changes: Changes, scratch: []byte, opts := Options{}, loc := #caller_location)
  // Edit count for `diff`. Usage: `diff.edit_count(c)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/edit.odin#L87)
  edit_count :: proc(c: Changes) -> (count: int)

  // Iterates over edits in order. Never allocates.
  edit_iterate :: proc(it: ^Edit_Iterator) -> (e: Edit, ok: bool)

  // Makes an iterator over every edit in `c`.
  edit_iterator_make :: proc(c: Changes) -> Edit_Iterator

  // Makes an iterator over the edits inside `h`, including its context.
  edit_iterator_make_hunk :: proc(c: Changes, h: Hunk) -> Edit_Iterator

  // Fills `buf` with every edit in `c` and returns the filled part. `buf` must hold at least `edit_count(c)` edits.
  edits_fill :: proc(c: Changes, buf: []Edit, loc := #caller_location) -> []Edit

  // Allocates exactly `edit_count(c)` edits and fills them.
  edits_make :: proc(c: Changes, allocator: runtime.Allocator, loc := #caller_location) -> (edits: []Edit, err: runtime.Allocator_Error)

  // Returns the scratch bytes `write_unified`, `unified_size`, and `unified` need for `emphasis`. 0 unless it is `.Words`.
  emphasis_scratch_size :: proc(d: Text_Diff, emphasis: Emphasis, loc := #caller_location) -> int

  // Diffs `a` against `b` into zeroed `changes`. Gives back its scratch.
  histogram :: proc(a, b: []i32, id_count: int, changes: Changes, s: ^Scratch, max_cost: int, loc := #caller_location)

  // Finds the run of equal tokens to split `box` around. Both sides are non-empty.
  histogram_best_run :: proc(h: ^Histogram, box: Box) -> (run: Box, found: Histogram_Found)
  // Returns `2*scratch_bytes(i32, id_count) + scratch_bytes(i32, n) + rediff_scratch_size(n, m, id_count)`.
  histogram_scratch_size :: proc(n, m: int, id_count: int) -> int

  // Iterates over hunks in order. Hunks whose context would overlap or touch are merged. Never allocates.
  hunk_iterate :: proc(it: ^Hunk_Iterator) -> (h: Hunk, ok: bool)

  // A negative `context_len` is treated as 0.
  hunk_iterator_make :: proc(c: Changes, context_len := DEFAULT_CONTEXT_LEN) -> Hunk_Iterator

  // The indent heuristic. Tries the group `g`, at the bottom, at each end from up to `COMPACT_MAX_SLIDING` above down to where it is, and returns the end that scores best. Ties go to the later, lower end.
  indent_best_end :: proc(indents: []u8, g: Group, earliest_end: int) -> (best_end: int)

  // Negative when `x` is better than `y`, and zero when they are as good.
  indent_compare :: proc(x, y: Indent_Score) -> int

  // Adds to `score` for a split just above line `s`, from the indents of the lines around it. A blank line has indent -1, and so does the line past the end.
  indent_score_split :: proc(indents: []u8, s: int, score: ^Indent_Score)
  // Returns `scratch_bytes(Intern_Slot, intern_table_len(tokens))`.
  intern_scratch_size :: proc(tokens: int) -> int

  // The table is a power of two, at least twice the number of tokens. It stays at most half full.
  intern_table_len :: proc(tokens: int) -> int

  // Measures the indent of `line`, its final "\n" included. A space adds 1, a tab moves to the next multiple of `LINE_INDENT_TAB`, and the other whitespace adds nothing. Returns at most `LINE_INDENT_MAX`, or `LINE_INDENT_BLANK` for a line of only whitespace.
  line_indent :: proc(line: string) -> u8

  // Diffs `a` against `b` into zeroed `changes`. Gives back its scratch.
  myers :: proc(a, b: []i32, changes: Changes, s: ^Scratch, minimal: bool, max_cost: int, loc := #caller_location)

  // Diffs `box` into `changes`, marking bits only inside it. Boxes that are not minimal give up at `max_cost` edits.
  myers_box :: proc(md: ^Myers, changes: Changes, box: Box, max_cost: int, loc := #caller_location)

  // The cost cap for `n` by `m` tokens: `max_cost` when it is set, otherwise about the square root of the tokens.
  myers_cost :: proc(max_cost, n, m: int) -> int

  // Takes `myers_scratch_size(len(a), len(b))` bytes from `s`.
  myers_make :: proc(a, b: []i32, s: ^Scratch, loc := #caller_location) -> Myers

  // The scratch `myers_make` takes for inputs of length `n` and `m`.
  myers_scratch_size :: proc(n, m: int) -> int

  // Splits `box` in two where the forward and backward searches meet, or where a box that is not minimal gives up. Both sides are non-empty, and the first and last tokens differ.
  myers_split :: proc(md: ^Myers, box: Box, max_cost: int) -> (lo, hi: Box)

  // Diffs `a` against `b` into zeroed `changes`, with the tokens that cannot usefully match set aside.
  prune :: proc(a, b: []i32, id_count: int, changes: Changes, s: ^Scratch, opts: Options, loc := #caller_location)

  // The kept tokens and their `Changes` come first. The counts and classes come next. The algorithm reuses their space once they are done.
  prune_scratch_size :: proc(n, m: int, id_count: int, opts: Options) -> int
  // Ratcliff obershelp for `diff`. Updates `ro.work_left`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/ratcliff_obershelp.odin#L56)
  ratcliff_obershelp :: proc(a, b: []i32, id_count: int, changes: Changes, s: ^Scratch, max_cost: int, loc := #caller_location)

  // Returns the longest block `a[i:i+k] == b[j:j+k]` within `box` that starts with a token that is not frequent. The block is grown back through any equal tokens before it. `k == 0` means there is none. `searched` is false when the region needs diffing another way: the work budget ran out first, or only frequent tokens match.
  ratcliff_obershelp_longest_block :: proc(ro: ^Ratcliff_Obershelp, box: Box) -> (i, j, k: int, searched: bool)
  // Ratcliff obershelp scratch size for `diff`. Usage: `diff.ratcliff_obershelp_scratch_size(n, m, id_count)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/ratcliff_obershelp.odin#L49)
  ratcliff_obershelp_scratch_size :: proc(n, m: int, id_count: int) -> int

  // Diffs `this.ids[g.start:g.end]` against `other.ids[go.start:go.end]` again, with Myers after `.Prune`'s preparation. Every bit of both groups is then set or cleared: `this` takes the deletions, and `other` the insertions. Gives back its scratch.
  rediff :: proc(c: Changes, this, other: Compact_Side, g, go: Group, id_count: int, max_cost: int, s: ^Scratch, loc := #caller_location)

  // The scratch `rediff` takes for any groups within `n` by `m` tokens.
  rediff_scratch_size :: proc(n, m: int, id_count: int) -> int

  // A power of two near the square root of `n`: one bit for every two bits of `n`. 1 for 0.
  rough_sqrt :: proc(n: int) -> (r: int)

  // Returns the scratch bytes `diff_buffer` and `diff_by_buffer` need for inputs of length `n` and `m`.
  scratch_size :: proc(n, m: int, opts := Options{}) -> int

  // Returns the scratch bytes `diff_interned_buffer` needs for already-interned inputs.
  scratch_size_interned :: proc(n, m: int, id_count: int, opts := Options{}) -> int

  // Returns the scratch bytes `diff_text_buffer` needs for `n` and `m` tokens.
  scratch_size_text :: proc(n, m: int, opts := Options{}) -> int

  // Carves `count` values of `T` from the scratch buffer. The values are not zeroed.
  scratch_take :: proc(s: ^Scratch, $T: typeid, count: int, loc := #caller_location) -> []T

  // Returns `2*equal / (n+m)`, from 0 (nothing in common) to 1 (identical); 1 when both inputs are empty.
  similarity :: proc(c: Changes) -> f64

  // Iterates over spans in order. Never allocates.
  span_iterate :: proc(it: ^Span_Iterator) -> (s: Span, ok: bool)
  // Span iterator make for `diff`. Usage: `diff.span_iterator_make(d)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/text.odin#L184)
  span_iterator_make :: proc(d: Text_Diff) -> Span_Iterator
  // Stats for `diff`. Updates `s.deleted`, `s.equal` and `s.inserted`. [Source](https://github.com/odin-lang/Odin/blob/master/core/diff/diff.odin#L81)
  stats :: proc(c: Changes) -> (s: Stats)

  // Frees `d` with the allocator it was made with. The texts it refers to are not its own.
  text_diff_destroy :: proc(d: Text_Diff, allocator: runtime.Allocator, loc := #caller_location)

  // Returns the number of tokens in `s`: the `n` or `m` used to size `Changes` and scratch.
  token_count :: proc(s: string, token: Token) -> (count: int)

  // Iterates over the lines of unified output in order. Never allocates.
  unified_iterate :: proc(it: ^Unified_Iterator) -> (line: Unified_Line, ok: bool)

  // Makes an iterator over the lines of unified output, without the "---" and "+++" file headers. `d` must be a line diff.
  unified_iterator_make :: proc(d: Text_Diff, context_len := DEFAULT_CONTEXT_LEN, loc := #caller_location) -> Unified_Iterator
