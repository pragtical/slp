import "core:strconv/decimal"

// Use `import "core:strconv/decimal"` for decimal support. The module provides `assign`, `can_round_up`, `decimal_to_string` and `println`.
package strconv_decimal

  // Converts a given u64 integer `idx` to its Decimal representation in the provided Decimal struct.
  assign :: proc(a: ^Decimal, idx: u64)

  // Determines if the Decimal can be rounded up at the given digit index
  can_round_up :: proc(a: ^Decimal, nd: int) -> bool

  // Converts a Decimal to a string representation, using the provided buffer as storage.
  decimal_to_string :: proc(buf: []byte, a: ^Decimal) -> string
  // Println for `strconv.decimal`. Usage: `strconv_decimal.println(args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/strconv/decimal/decimal.odin#L261)
  println :: proc(args: ..any)

  // Rounds the Decimal at the given digit index
  round :: proc(a: ^Decimal, nd: int)

  // Rounds down the decimal value to the specified number of decimal places
  round_down :: proc(a: ^Decimal, nd: int)

  // Rounds the Decimal up at the given digit index
  round_up :: proc(a: ^Decimal, nd: int)

  // Extracts the rounded integer part of a decimal value
  rounded_integer :: proc(a: ^Decimal) -> u64

  // Sets a Decimal from a given string `s`. The string is expected to represent a float. Stores parsed number in the given Decimal structure. If parsing fails, the Decimal will be left in an undefined state.
  set :: proc(d: ^Decimal, s: string) -> (ok: bool)

  // Shifts the decimal of the input value by the specified number of places
  shift :: proc(a: ^Decimal, i: int)

  // Shifts the decimal of the input value to the left by `k` places
  shift_left :: proc(a: ^Decimal, k: uint)

  // Shifts the Decimal value to the right by k positions.
  shift_right :: proc(a: ^Decimal, k: uint)

  // Trims trailing zeros in the given Decimal, updating the count and decimal_point values as needed.
  trim :: proc(a: ^Decimal)
