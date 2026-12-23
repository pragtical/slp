import "core:rexcode/isa"

// Use `import "core:rexcode/isa"` for isa support. The module provides `label_display_at`, `label_display_destroy`, `label_display_init` and `label_display_rank`.
package rexcode_isa

  // Is there a displayable label at `offset` (a definition, or a caller-named offset)?
  label_display_at :: proc(display: ^Label_Display, offset: u32) -> bool
  // Label display destroy for `rexcode.isa`. Delegates to `delete(display.offsets)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/print.odin#L207)
  label_display_destroy :: proc(display: ^Label_Display)
  // Label display init for `rexcode.isa`. Updates `display.names` and `display.offsets`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/print.odin#L174)
  label_display_init :: proc(display: ^Label_Display, label_defs: []Label_Definition, names: ^Label_Names, allocator := context.allocator)

  // The display number of the label at `offset` (its rank in address order).
  label_display_rank :: proc(display: ^Label_Display, offset: u32) -> (rank: int, found: bool)

  // Write the display name for the label at `offset`: the caller's name for that offset if one was supplied, else `<prefix><rank>` with the address-ordered rank.
  label_display_write :: proc(display: ^Label_Display, sb: ^strings.Builder, offset: u32, prefix: string)

  // Print a decimal number (used for label IDs, scale factors, etc).
  print_decimal :: proc(sb: ^strings.Builder, value: u32)
  // Print hex for `rexcode.isa`. Usage: `rexcode_isa.print_hex(sb, value, options)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/print.odin#L90)
  print_hex :: proc(sb: ^strings.Builder, value: u64, options: ^Print_Options)
  // Print hex digits for `rexcode.isa`. Usage: `rexcode_isa.print_hex_digits(sb, value, options)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/print.odin#L95)
  print_hex_digits :: proc(sb: ^strings.Builder, value: u64, options: ^Print_Options)
  // Convert token kind to string.
  token_kind_to_string :: proc(k: Token_Kind) -> string
