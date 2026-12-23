import "core:text/regex/common"

// Use `import "core:text/regex/common"` for common support. The module provides `write_padded_hex`.
package regex_common
  // Write padded hex to the destination.
  write_padded_hex :: proc(w: io.Writer, #any_int n, zeroes: int)
