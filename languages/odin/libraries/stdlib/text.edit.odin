import "core:text/edit"

// Use `import "core:text/edit"` for edit support. The module provides `begin`, `clear_all`, `copy` and `current_selected_text`.
package text_edit

  // Call at the beginning of each frame
  begin :: proc(s: ^State, id: u64, builder: ^strings.Builder)

  // returns true when the builder had content to be cleared clear builder&selection and the undo|redo stacks
  clear_all :: proc(s: ^State) -> (cleared: bool)

  // try and copy the currently selected text to the clipboard State.set_clipboard needs to be assigned
  copy :: proc(s: ^State) -> bool

  // return the currently selected text
  current_selected_text :: proc(s: ^State) -> string

  // copy & delete the current selection when copy() succeeds
  cut :: proc(s: ^State) -> bool

  // Deletes everything between the caret and resultant position
  delete_to :: proc(s: ^State, t: Translation)

  // clear undo|redo strings and delete their stacks
  destroy :: proc(s: ^State)

  // Call at the end of each frame
  end :: proc(s: ^State)

  // true if selection head and tail dont match and form a selection of multiple characters
  has_selection :: proc(s: ^State) -> bool

  // init the state to some timeout and set the respective allocators - undo_state_allocator dictates the dynamic undo|redo arrays allocators - undo_text_allocator is the allocator which allocates strings only
  init :: proc(s: ^State, undo_text_allocator, undo_state_allocator: runtime.Allocator, undo_timeout := DEFAULT_UNDO_TIMEOUT)

  // insert a single rune into the edit state - deletes the current selection
  input_rune :: proc(s: ^State, r: rune)

  // insert slice of runes into the edit state - deletes the current selection
  input_runes :: proc(s: ^State, text: []rune)

  // insert text into the edit state - deletes the current selection
  input_text :: proc(s: ^State, text: string) -> int

  // insert a single rune into the edit state - deletes the current selection
  insert :: proc(s: ^State, at: int, text: string) -> int
  // Test whether the input is continuation byte under the rules of `text.edit`. Returns `b >= 0x80 && b < 0xc0`.
  is_continuation_byte :: proc(b: byte) -> bool

  // Moves the position of the caret (both sides of the selection)
  move_to :: proc(s: ^State, t: Translation)

  // Inserts a line break, followed by the hard line's indentation with `.Keep_Indent`
  new_line :: proc(s: ^State)

  // reinsert whatever the get_clipboard would return State.get_clipboard needs to be assigned
  paste :: proc(s: ^State) -> bool
  // Perform command for `text.edit`. Usage: `text_edit.perform_command(s, cmd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/edit/text_edit.odin#L1040)
  perform_command :: proc(s: ^State, cmd: Command)

  // remove the wanted range withing, usually the selection within byte indices
  remove :: proc(s: ^State, lo, hi: int)

  // Selects all the text
  select_all :: proc(s: ^State)

  // Selects the caret's hard line and its line break
  select_hard_line :: proc(s: ^State)

  // Selects the caret's soft line and its line break
  select_line :: proc(s: ^State)

  // Moves only the head of the selection and leaves the tail uneffected
  select_to :: proc(s: ^State, t: Translation)

  // Selects the word at the caret, or the spaces around it if there is no word
  select_word :: proc(s: ^State)

  // delete the current selection range and set the proper selection afterwards
  selection_delete :: proc(s: ^State)

  // setup the builder, selection and undo|redo state once allowing to retain selection
  setup_once :: proc(s: ^State, builder: ^strings.Builder)

  // return the clamped lo/hi of the current selection since the selection[0] moves around and could be ahead of selection[1] useful when rendering and needing left->right
  sorted_selection :: proc(s: ^State) -> (lo, hi: int)

  // translates the caret position - soft line: the caret's line as laid out, from `State.line_start` to `State.line_end` - hard line: the caret's line as written, up to a `\n` or `\r\n` - smart start/end: skip the soft line's leading/trailing spaces and tabs, or go to its start/end if already there or the line is blank
  translate_position :: proc(s: ^State, t: Translation) -> int

  // pop undo|redo state - push to redo|undo - set selection & text
  undo :: proc(s: ^State, undo, redo: ^[dynamic]^Undo_State)

  // clear the redo stack, and push an undo step when the undo stack is empty or the undo timeout gets hit
  undo_check :: proc(s: ^State)

  // iteratively clearn the undo|redo stack and free each allocated text state
  undo_clear :: proc(s: ^State, undo: ^[dynamic]^Undo_State)

  // Starts a group of edits that undo as one step until the matching `undo_group_end`
  undo_group_begin :: proc(s: ^State)

  // Ends a group of edits started by `undo_group_begin`
  undo_group_end :: proc(s: ^State)

  // push current text state to the wanted undo|redo stack
  undo_state_push :: proc(s: ^State, undo: ^[dynamic]^Undo_State) -> mem.Allocator_Error

  // update current time so "insert" can check for timeouts
  update_time :: proc(s: ^State)

  // Word classes for code: ASCII punctuation separates words, except `_`
  word_class_ascii :: proc(r: rune) -> Word_Class

  // Word classes for any text: Unicode spaces, punctuation, and symbols separate words, except `_`
  word_class_unicode :: proc(r: rune) -> Word_Class
