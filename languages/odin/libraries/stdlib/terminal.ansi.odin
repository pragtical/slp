import "core:terminal/ansi"


// Constant references to many widely-supported `ANSI` escape codes. Primarily used in terminal emulators for enhanced graphics, such as colors, text styling, and animated displays.
package ansi
  // Convert clear display to end. Returns `CSI + "0" + ED`.
  clear_display_to_end :: proc() -> string
  // Returns `CSI + "2" + EL`.
  clear_line :: proc() -> string

  // Returns a sequence that clears the screen and moves the cursor to the home position.
  clear_screen :: proc() -> string
  // Convert clear to end of line. Returns `CSI + "0" + EL`.
  clear_to_end_of_line :: proc() -> string
  // Convert clear to start of line. Returns `CSI + "1" + EL`.
  clear_to_start_of_line :: proc() -> string
  // Returns `fmt.aprintf("%s%s%s%v%s%s", CSI, codes, SGR, text, CSI, RESET + SGR, allocator = allocator)`.
  color_alloc :: proc(text: any, codes: string, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%s%s%v%s%s", CSI, codes, SGR, text, CSI, RESET + SGR)`.
  color_buf :: proc(buf: []byte, text: any, codes: string) -> string
  // Returns `CSI + DECAWM_OFF`.
  disable_auto_wrap :: proc() -> string
  // Returns `CSI + DECAWM_ON`.
  enable_auto_wrap :: proc() -> string
  // Returns `CSI + DECASB_ENTER`.
  enter_alt_screen :: proc() -> string
  // Returns `CSI + DECASB_EXIT`.
  exit_alt_screen :: proc() -> string
  // Returns `CSI + DECTCEM_HIDE`.
  hide_cursor :: proc() -> string
  // Move cursor alloc for `terminal.ansi`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/terminal/ansi/ansi.odin#L219)
  move_cursor_alloc :: proc(row, column: int, allocator := context.temp_allocator) -> string
  // Returns `fmt.aprintf("%s%i%s", CSI, count, CUB, allocator = allocator)`.
  move_cursor_backward_alloc :: proc(count := 1, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%i%s", CSI, count, CUB)`.
  move_cursor_backward_buf :: proc(buf: []byte, count := 1) -> string
  // Move cursor buffer for `terminal.ansi`. Usage: `ansi.move_cursor_buf(buf, row, column)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/terminal/ansi/ansi.odin#L223)
  move_cursor_buf :: proc(buf: []byte, row, column: int) -> string
  // Returns `fmt.aprintf("%s%i%s", CSI, count, CUD, allocator = allocator)`.
  move_cursor_down_alloc :: proc(count := 1, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%i%s", CSI, count, CUD)`.
  move_cursor_down_buf :: proc(buf: []byte, count := 1) -> string
  // Returns `fmt.aprintf("%s%i%s", CSI, count, CUF, allocator = allocator)`.
  move_cursor_forward_alloc :: proc(count := 1, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%i%s", CSI, count, CUF)`.
  move_cursor_forward_buf :: proc(buf: []byte, count := 1) -> string
  // Returns `fmt.aprintf("%s%i%s", CSI, count, CPL, allocator = allocator)`.
  move_cursor_previous_line_alloc :: proc(count := 1, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%i%s", CSI, count, CPL)`.
  move_cursor_previous_line_buf :: proc(buf: []byte, count := 1) -> string
  // Returns `fmt.aprintf("%s%i%s", CSI, count, CUU, allocator = allocator)`.
  move_cursor_up_alloc :: proc(count := 1, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%i%s", CSI, count, CUU)`.
  move_cursor_up_buf :: proc(buf: []byte, count := 1) -> string
  // Returns `CSI + RCP`.
  restore_cursor :: proc() -> string
  // Returns `CSI + SCP`.
  save_cursor :: proc() -> string
  // Returns `fmt.aprintf("%s%s%s", CSI, code, SGR, allocator = allocator)`.
  sgr_alloc :: proc(code: string, allocator := context.temp_allocator) -> string
  // Returns `fmt.bprintf(buf, "%s%s%s", CSI, code, SGR)`.
  sgr_buf :: proc(buf: []byte, code: string) -> string
  // Returns `CSI + DECTCEM_SHOW`.
  show_cursor :: proc() -> string
