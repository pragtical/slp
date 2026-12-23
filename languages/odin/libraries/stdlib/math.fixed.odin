import "core:math/fixed"

// Use `import "core:math/fixed"` for fixed support. The module provides `add`, `ceil`, `div` and `div_sat`.
package math_fixed
  // Add corresponding components.
  add :: proc(x, y: $T/Fixed) -> T
  // Round toward positive infinity to the least integer greater than or equal to the input.
  ceil :: proc(x: $T/Fixed($Backing, $Fraction_Width)) -> Backing
  // Div for `math.fixed`. Updates `z.i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/fixed/fixed.odin#L89)
  div :: proc(x, y: $T/Fixed($Backing, $Fraction_Width)) -> (z: T)
  // Div sat for `math.fixed`. Updates `z.i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/fixed/fixed.odin#L94)
  div_sat :: proc(x, y: $T/Fixed($Backing, $Fraction_Width)) -> (z: T)
  // Round toward negative infinity to the greatest integer less than or equal to the input.
  floor :: proc(x: $T/Fixed($Backing, $Fraction_Width)) -> Backing
  // Init from f64 for `math.fixed`. Updates `x.i`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/fixed/fixed.odin#L33)
  init_from_f64 :: proc(x: ^$T/Fixed($Backing, $Fraction_Width), val: f64) -> (ok: bool)
  // Init from parts for `math.fixed`. Updates `x.i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/fixed/fixed.odin#L57)
  init_from_parts :: proc(x: ^$T/Fixed($Backing, $Fraction_Width), integer, fraction: Backing)
  // Compute the product.
  mul :: proc(x, y: $T/Fixed($Backing, $Fraction_Width)) -> (z: T)
  // Mul sat for `math.fixed`. Updates `z.i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/fixed/fixed.odin#L83)
  mul_sat :: proc(x, y: $T/Fixed($Backing, $Fraction_Width)) -> (z: T)
  // Round the input to a nearest integer value.
  round :: proc(x: $T/Fixed($Backing, $Fraction_Width)) -> Backing
  // Subtract corresponding components.
  sub :: proc(x, y: $T/Fixed) -> T
  // Convert the input to f64. Returns `f64(x.i) / (1<<Fraction_Width)`.
  to_f64 :: proc(x: $T/Fixed($Backing, $Fraction_Width)) -> f64
  // Convert the input to string. The allocator determines the lifetime of the returned storage.
  to_string :: proc(x: $T/Fixed($Backing, $Fraction_Width), allocator := context.allocator) -> string

  // Writes `x` as a decimal number into `dst` and returns the written part of `dst` as a string. Returns "" if `dst` isn't large enough to hold the result.
  write :: proc(dst: []byte, x: $T/Fixed($Backing, $Fraction_Width)) -> string
