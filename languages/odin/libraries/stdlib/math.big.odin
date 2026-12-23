import "core:math/big"

// Use `import "core:math/big"` for big support. The module provides `assert_initialized`, `bit_length`, `clamp` and `clear_if_uninitialized_multi`.
package math_big

  // Internal helpers.
  assert_initialized :: proc(a: ^Int, loc := #caller_location)

  // Bits needed for a non-negative `value`, 0 for 0. Used by `internal_int_is_prime` and `_private_int_factorial_binary_split`.
  bit_length :: proc(value: $T) -> (bits: T)

  // Trim unused digits.
  clamp :: proc(a: ^Int, allocator := context.allocator) -> (err: Error)
  // Clear if uninitialized multi for `math.big`. Usage: `math_big.clear_if_uninitialized_multi(args, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L422)
  clear_if_uninitialized_multi :: proc(args: ..^Int, allocator := context.allocator) -> (err: Error)
  // Clear if uninitialized single for `math.big`. Usage: `math_big.clear_if_uninitialized_single(arg, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L417)
  clear_if_uninitialized_single :: proc(arg: ^Int, allocator := context.allocator) -> (err: Error)

  // With `n` items, calculate how many ways that `r` of them can be chosen.
  combinations_with_repetition :: proc(dest: ^Int, n, r: int, allocator := context.allocator) -> (error: Error)

  // With `n` items, calculate how many ways that `r` of them can be chosen without any repeats.
  combinations_without_repetition :: proc(dest: ^Int, n, r: int, allocator := context.allocator) -> (error: Error)
  // Copy digits for `math.big`. Updates `context.allocator`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L462)
  copy_digits :: proc(dest, src: ^Int, digits: int, offset := int(0), allocator := context.allocator) -> (err: Error)

  // Count bits in an `Int`.
  count_bits :: proc(a: ^Int) -> (count: int, err: Error)
  // Digit log for `math.big`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/public.odin#L497)
  digit_log :: proc(a: DIGIT, base: DIGIT) -> (log: int, err: Error)
  // Error if immutable multi for `math.big`. When `i != nil && .Immutable in i.flags`, returns `.Assignment_To_Immutable`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L438)
  error_if_immutable_multi :: proc(args: ..^Int) -> (err: Error)
  // Error if immutable single for `math.big`. When `arg != nil && .Immutable in arg.flags`, returns `.Assignment_To_Immutable`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L433)
  error_if_immutable_single :: proc(arg: ^Int) -> (err: Error)

  // Set `dest` to |`src`|.
  int_abs :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // High-level addition. Handles sign.
  int_add :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Adds the unsigned `DIGIT` immediate to an `Int`, such that the `DIGIT` doesn't have to be turned into an `Int` first.
  int_add_digit :: proc(dest, a: ^Int, digit: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform add rat on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_add_rat :: proc(dst: ^Rat, x: ^Int, y: ^Rat, allocator := context.allocator) -> (err: Error)

  // remainder = (number + addend) % modulus.
  int_addmod :: proc(remainder, number, addend, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // Read a string [ASCII] in a given radix.
  int_atoi :: proc(res: ^Int, input: string, radix := i8(10), n: ^int = nil, allocator := context.allocator) -> (err: Error)

  // 2's complement `and`, returns `dest = a & b;`
  int_bit_and :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // dest = ~src
  int_bit_complement :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // 2's complement `or`, returns `dest = a | b;`
  int_bit_or :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // 2's complement `xor`, returns `dest = a ^ b;`
  int_bit_xor :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform bitfield extract on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_bitfield_extract :: proc(a: ^Int, offset, count: int) -> (res: _WORD, err: Error)

  // Helpers to extract values from the `Int`.
  int_bitfield_extract_single :: proc(a: ^Int, offset: int) -> (bit: _WORD, err: Error)

  // Number of ways to choose `k` items from `n` items. Also known as the binomial coefficient.
  int_choose_digit :: proc(res: ^Int, n, k: int, allocator := context.allocator) -> (err: Error)

  // Clear `Int` and resize it to the default size.
  int_clear :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Compare two `Int`s, signed.
  int_compare :: proc(a, b: ^Int) -> (comparison: int, err: Error)

  // Compare an `Int` to an unsigned number upto the size of the backing type.
  int_compare_digit :: proc(a: ^Int, b: DIGIT) -> (comparison: int, err: Error)

  // Compare the magnitude of two `Int`s, unsigned.
  int_compare_magnitude :: proc(a, b: ^Int) -> (res: int, err: Error)

  // Copy one `Int` to another.
  int_copy :: proc(dest, src: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Returns the number of trailing zeroes before the first one. Differs from regular `ctz` in that 0 returns 0.
  int_count_lsb :: proc(a: ^Int) -> (count: int, err: Error)

  // Zeros the full backing storage of one or more `Int`s and deallocates it using each dynamic array's own allocator. Resets each `Int` to its zero value, so repeated destruction is safe and the `Int` can be reused.
  int_destroy :: proc(integers: ..^Int)
  // Perform div on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_div :: proc(quotient, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform div digit on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_div_digit :: proc(quotient, numerator: ^Int, denominator: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform div rat on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_div_rat :: proc(dst: ^Rat, x: ^Int, y: ^Rat, allocator := context.allocator) -> (err: Error)

  // divmod. Both the quotient and remainder are optional and may be passed a nil.
  int_divmod :: proc(quotient, remainder, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform divmod digit on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_divmod_digit :: proc(quotient, numerator: ^Int, denominator: DIGIT, allocator := context.allocator) -> (remainder: DIGIT, err: Error)

  // dest = src * 2 dest = src << 1
  int_double :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform factorial on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_factorial :: proc(res: ^Int, n: int, allocator := context.allocator) -> (err: Error)

  // Read `Int` from a Big Endian binary representation. Sign is detected from the first byte if `signed` is true.
  int_from_bytes_big :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Read `Int` from a Big Endian Python binary representation. Sign is detected from the first byte if `signed` is true.
  int_from_bytes_big_python :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Read `Int` from a Little Endian binary representation. Sign is detected from the last byte if `signed` is true.
  int_from_bytes_little :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Read `Int` from a Little Endian Python binary representation. Sign is detected from the top bit of the last byte if `signed` is true.
  int_from_bytes_little_python :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Greatest Common Divisor.
  int_gcd :: proc(res, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Function computing both GCD and (if target isn't `nil`) also LCM.
  int_gcd_lcm :: proc(res_gcd, res_lcm, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Convert the multiprecision integer to the requested integer type. Check `err` for underflow or overflow, including conversion of a negative number to an unsigned type.
  int_get :: proc(a: ^Int, $T: typeid) -> (res: T, err: Error) where intrinsics.type_is_integer(T)
  // Perform get float on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_float :: proc(a: ^Int) -> (res: f64, err: Error)
  // Perform get i128 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_i128 :: proc(a: ^Int) -> (res: i128, err: Error)
  // Perform get i32 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_i32 :: proc(a: ^Int) -> (res: i32, err: Error)
  // Perform get i64 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_i64 :: proc(a: ^Int) -> (res: i64, err: Error)
  // Perform get u128 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_u128 :: proc(a: ^Int) -> (res: u128, err: Error)
  // Perform get u32 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_u32 :: proc(a: ^Int) -> (res: u32, err: Error)
  // Perform get u64 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_get_u64 :: proc(a: ^Int) -> (res: u64, err: Error)
  // Perform grow on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_grow :: proc(a: ^Int, digits: int, allow_shrink := false, allocator := context.allocator) -> (err: Error)

  // dest = src / 2 dest = src >> 1
  int_halve :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to Inf and optionally shrink it to the minimum backing size.
  int_inf :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Allocates several `Int`s at once.
  int_init_multi :: proc(integers: ..^Int, allocator := context.allocator) -> (err: Error)
  // Perform is even on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_even :: proc(a: ^Int) -> (even: bool, err: Error)
  // Check whether the multiprecision integer has been initialized before reading its digits.
  int_is_initialized :: proc(a: ^Int) -> bool
  // Perform is negative on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_negative :: proc(a: ^Int) -> (negative: bool, err: Error)
  // Perform is odd on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_odd :: proc(a: ^Int) -> (odd: bool, err: Error)
  // Perform is positive on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_positive :: proc(a: ^Int) -> (positive: bool, err: Error)
  // Perform is power of two on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_power_of_two :: proc(a: ^Int) -> (res: bool, err: Error)

  // Check if remainders are possible squares - fast exclude non-squares.
  int_is_square :: proc(a: ^Int, allocator := context.allocator) -> (square: bool, err: Error)
  // Perform is zero on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_is_zero :: proc(a: ^Int) -> (zero: bool, err: Error)

  // This version of `itoa` allocates on behalf of the caller. The caller must free the string. The radix defaults to 10.
  int_itoa_cstring :: proc(a: ^Int, radix := i8(10), allocator := context.allocator) -> (res: cstring, err: Error)

  // A low-level `itoa` using a caller-provided buffer. `itoa_string` and `itoa_cstring` use this. You can use also use it if you want to pre-allocate a buffer and optionally reuse it.
  int_itoa_raw :: proc(a: ^Int, radix: i8, buffer: []u8, size := int(-1), zero_terminate := false, allocator := context.allocator) -> (written: int, err: Error)

  // This version of `itoa` allocates on behalf of the caller. The caller must free the string. The radix defaults to 10.
  int_itoa_string :: proc(a: ^Int, radix := i8(10), zero_terminate := false, allocator := context.allocator) -> (res: string, err: Error)

  // Least Common Multiple.
  int_lcm :: proc(res, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Logs and roots and such.
  int_log :: proc(a: ^Int, base: DIGIT, allocator := context.allocator) -> (res: int, err: Error)

  // Set the `Int` to -Inf and optionally shrink it to the minimum backing size.
  int_minus_inf :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to -1 and optionally shrink it to the minimum backing size.
  int_minus_one :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // remainder = numerator % denominator. 0 <= remainder < denominator if denominator > 0 denominator < remainder <= 0 if denominator < 0
  int_mod :: proc(remainder, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)

  // remainder = numerator % (1 << bits)
  int_mod_bits :: proc(remainder, numerator: ^Int, bits: int, allocator := context.allocator) -> (err: Error)
  // Perform mod digit on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_mod_digit :: proc(numerator: ^Int, denominator: DIGIT, allocator := context.allocator) -> (remainder: DIGIT, err: Error)

  // High level multiplication (handles sign).
  int_mul :: proc(dest, src, multiplier: ^Int, allocator := context.allocator) -> (err: Error)

  // Multiply by a DIGIT.
  int_mul_digit :: proc(dest, src: ^Int, multiplier: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform mul rat on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_mul_rat :: proc(dst: ^Rat, x: ^Int, y: ^Rat, allocator := context.allocator) -> (err: Error)

  // remainder = (number * multiplicand) % modulus.
  int_mulmod :: proc(remainder, number, multiplicand, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to NaN and optionally shrink it to the minimum backing size.
  int_nan :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Set `dest` to `-src`.
  int_neg :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to 1 and optionally shrink it to the minimum backing size.
  int_one :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Calculate `dest = base^power` using a square-multiply algorithm.
  int_pow :: proc(dest, base: ^Int, power: int, allocator := context.allocator) -> (err: Error)

  // Calculate `dest = base^power` using a square-multiply algorithm.
  int_pow_int :: proc(dest: ^Int, base, power: int, allocator := context.allocator) -> (err: Error)
  // Perform random on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_random :: proc(dest: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // Find the nth root of an Integer. Result found such that `(dest)**n <= src` and `(dest+1)**n > src`
  int_root_n :: proc(dest, src: ^Int, n: int, allocator := context.allocator) -> (err: Error)

  // Helpers to set an `Int` to a specific value.
  int_set_from_integer :: proc(dest: ^Int, src: $T, minimize := false, allocator := context.allocator) -> (err: Error)

  // Shift left by a certain bit count.
  int_shl :: proc(dest, src: ^Int, bits: int, allocator := context.allocator) -> (err: Error)
  // Perform shr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_shr :: proc(dest, source: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // Shift right by a certain bit count with sign extension.
  int_shr_signed :: proc(dest, src: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // quotient, remainder := numerator >> bits; `remainder` is allowed to be passed a `nil`, in which case `mod` won't be computed.
  int_shrmod :: proc(quotient, remainder, numerator: ^Int, bits: int, allocator := context.allocator) -> (err: Error)
  // Perform sqr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_sqr :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // remainder = (number * number) % modulus.
  int_sqrmod :: proc(remainder, number, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // This function is less generic than `root_n`, simpler and faster.
  int_sqrt :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // High-level subtraction, dest = number - decrease. Handles signs.
  int_sub :: proc(dest, number, decrease: ^Int, allocator := context.allocator) -> (err: Error)

  // Adds the unsigned `DIGIT` immediate to an `Int`, such that the `DIGIT` doesn't have to be turned into an `Int` first.
  int_sub_digit :: proc(dest, a: ^Int, digit: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform sub rat on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  int_sub_rat :: proc(dst: ^Rat, x: ^Int, y: ^Rat, allocator := context.allocator) -> (err: Error)

  // remainder = (number - decrease) % modulus.
  int_submod :: proc(remainder, number, decrease, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // In normal code, you can also write `a, b = b, a`. However, that only swaps within the current scope. This helper swaps completely.
  int_swap :: proc(a, b: ^Int)

  // Return Big Endian binary representation of `a`, either signed or unsigned. If `a` is negative and we ask for the default unsigned representation, we return abs(a).
  int_to_bytes_big :: proc(a: ^Int, buf: []u8, signed := false) -> (err: Error)

  // Return Python 3.x compatible Big Endian binary representation of `a`, either signed or unsigned. If `a` is negative when asking for an unsigned number, we return an error like Python does.
  int_to_bytes_big_python :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Return Little Endian binary representation of `a`, either signed or unsigned. If `a` is negative and we ask for the default unsigned representation, we return abs(a).
  int_to_bytes_little :: proc(a: ^Int, buf: []u8, signed := false) -> (err: Error)

  // Return Python 3.x compatible Little Endian binary representation of `a`, either signed or unsigned. If `a` is negative when asking for an unsigned number, we return an error like Python does.
  int_to_bytes_little_python :: proc(a: ^Int, buf: []u8, signed := false, allocator := context.allocator) -> (err: Error)

  // Size binary representation
  int_to_bytes_size :: proc(a: ^Int, signed := false) -> (size_in_bytes: int, err: Error)

  // Internal helpers.
  internal_assert_initialized :: proc(a: ^Int, loc := #caller_location)

  // Trim unused digits.
  internal_clamp :: proc(a: ^Int) -> (err: Error)
  // Perform clear if uninitialized multi on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_clear_if_uninitialized_multi :: proc(args: ..^Int, allocator := context.allocator) -> (err: Error)
  // Perform clear if uninitialized single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_clear_if_uninitialized_single :: proc(arg: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform clear non finite multi on multiprecision integer values.
  internal_clear_non_finite_multi :: proc(args: ..^Int)
  // Perform clear non finite single on multiprecision integer values.
  internal_clear_non_finite_single :: proc(arg: ^Int)

  // Count bits in an `Int`. Assumes `a` not to be `nil` and to have been initialized.
  internal_count_bits :: proc(a: ^Int) -> (count: int)

  // Returns log_base(a), where `a` is a DIGIT.
  internal_digit_log :: proc(a: DIGIT, base: DIGIT) -> (log: int, err: Error)
  // Perform error if immutable multi on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_error_if_immutable_multi :: proc(args: ..^Int) -> (err: Error)
  // Perform error if immutable single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_error_if_immutable_single :: proc(arg: ^Int) -> (err: Error)
  // Perform error if non finite multi on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_error_if_non_finite_multi :: proc(args: ..^Int) -> (err: Error)
  // Perform error if non finite single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_error_if_non_finite_single :: proc(arg: ^Int) -> (err: Error)
  // Perform get low u32 on multiprecision integer values.
  internal_get_low_u32 :: proc(a: ^Int) -> u32
  // Perform get low u64 on multiprecision integer values.
  internal_get_low_u64 :: proc(a: ^Int) -> u64

  // Set `dest` to |`src`|.
  internal_int_abs :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Low-level addition Int+DIGIT, signed. Handbook of Applied Cryptography, algorithm 14.7.
  internal_int_add_digit :: proc(dest, a: ^Int, digit: DIGIT, allocator := context.allocator) -> (err: Error)

  // Low-level addition, signed. Handbook of Applied Cryptography, algorithm 14.7.
  internal_int_add_signed :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Low-level addition, unsigned. Handbook of Applied Cryptography, algorithm 14.7.
  internal_int_add_unsigned :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // remainder = (number + addend) % modulus.
  internal_int_addmod :: proc(remainder, number, addend, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // 2's complement `and`, returns `dest = a & b;`
  internal_int_and :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform bitfield extract on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_bitfield_extract :: proc(a: ^Int, offset, count: int) -> (res: _WORD, err: Error)

  // Helpers to extract values from the `Int`. Offset is zero indexed.
  internal_int_bitfield_extract_bool :: proc(a: ^Int, offset: int) -> (val: bool, err: Error)
  // Perform bitfield extract single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_bitfield_extract_single :: proc(a: ^Int, offset: int) -> (bit: _WORD, err: Error)

  // Helpers to (un)set a bit in an Int. Offset is zero indexed.
  internal_int_bitfield_set_single :: proc(a: ^Int, offset: int) -> (err: Error)
  // Perform bitfield toggle single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_bitfield_toggle_single :: proc(a: ^Int, offset: int) -> (err: Error)
  // Perform bitfield unset single on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_bitfield_unset_single :: proc(a: ^Int, offset: int) -> (err: Error)

  // Clear `Int` and resize it to the default size. Assumes `a` not to be `nil`.
  internal_int_clear :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // dest = ~src
  internal_int_complement :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Copy one `Int` to another.
  internal_int_copy :: proc(dest, src: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Returns the number of trailing zeroes before the first one. Differs from regular `ctz` in that 0 returns 0.
  internal_int_count_lsb :: proc(a: ^Int) -> (count: int, err: Error)
  // Perform decr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_decr :: proc(dest: ^Int, allocator := context.allocator) -> (err: Error)

  // Zeros the full backing storage of one or more `Int`s and deallocates it using each dynamic array's own allocator. Resets each `Int` to its zero value, so repeated destruction is safe and the `Int` can be reused.
  internal_int_destroy :: proc(integers: ..^Int)

  // Asssumes quotient, numerator and denominator to have been initialized and not to be nil.
  internal_int_div :: proc(quotient, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)

  // divmod. Both the quotient and remainder are optional and may be passed a nil. `numerator` and `denominator` are expected not to be `nil` and have been initialized.
  internal_int_divmod :: proc(quotient, remainder, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)

  // Single digit division (based on routine from MPI). The quotient is optional and may be passed a nil.
  internal_int_divmod_digit :: proc(quotient, numerator: ^Int, denominator: DIGIT, allocator := context.allocator) -> (remainder: DIGIT, err: Error)

  // Extended Euclidean algorithm of (a, b) produces `a * u1` + `b * u2` = `u3`.
  internal_int_extended_euclidean :: proc(a, b, U1, U2, U3: ^Int, allocator := context.allocator) -> (err: Error)
  // Store the factorial of the nonnegative integer `n` in `res`. The result may need more digits than the current allocation holds.
  internal_int_factorial :: proc(res: ^Int, n: int, allocator := context.allocator) -> (err: Error)
  // Perform gcd on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_gcd :: proc(res_gcd, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Returns GCD, LCM or both.
  internal_int_gcd_lcm :: proc(res_gcd, res_lcm, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Convert the multiprecision integer to the requested integer type. Check `err` for underflow or overflow, including conversion of a negative number to an unsigned type.
  internal_int_get :: proc(a: ^Int, $T: typeid) -> (res: T, err: Error) where intrinsics.type_is_integer(T)
  // Perform get float on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_float :: proc(a: ^Int) -> (res: f64, err: Error)
  // Perform get i128 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_i128 :: proc(a: ^Int) -> (res: i128, err: Error)
  // Perform get i32 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_i32 :: proc(a: ^Int) -> (res: i32, err: Error)
  // Perform get i64 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_i64 :: proc(a: ^Int) -> (res: i64, err: Error)
  // Perform get u128 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_u128 :: proc(a: ^Int) -> (res: u128, err: Error)
  // Perform get u32 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_u32 :: proc(a: ^Int) -> (res: u32, err: Error)
  // Perform get u64 on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_get_u64 :: proc(a: ^Int) -> (res: u64, err: Error)
  // Perform grow on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_grow :: proc(a: ^Int, digits: int, allow_shrink := false, allocator := context.allocator) -> (err: Error)
  // Perform incr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_incr :: proc(dest: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to Inf and optionally shrink it to the minimum backing size.
  internal_int_inf :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Allocates several `Int`s at once.
  internal_int_init_multi :: proc(integers: ..^Int, allocator := context.allocator) -> (err: Error)

  // hac 14.61, pp608.
  internal_int_inverse_modulo :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // `a` is the big Int to test for primality.
  internal_int_is_prime :: proc(a: ^Int, miller_rabin_trials := int(-1), miller_rabin_only := USE_MILLER_RABIN_ONLY, allocator := context.allocator) -> (is_prime: bool, err: Error)

  // Check if remainders are possible squares - fast exclude non-squares.
  internal_int_is_square :: proc(a: ^Int, allocator := context.allocator) -> (square: bool, err: Error)

  // Kronecker/Legendre symbol (a|p) Straightforward implementation of algorithm 1.4.10 in Henri Cohen: "A Course in Computational Algebraic Number Theory"
  internal_int_kronecker :: proc(a, p: ^Int, allocator := context.allocator) -> (kronecker: int, err: Error)
  // Perform lcm on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_lcm :: proc(res_lcm, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Returns log_base(a). Assumes `a` to not be `nil` and have been iniialized.
  internal_int_log :: proc(a: ^Int, base: DIGIT, allocator := context.allocator) -> (res: int, err: Error)

  // Set the `Int` to -Inf and optionally shrink it to the minimum backing size.
  internal_int_minus_inf :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to -1 and optionally shrink it to the minimum backing size.
  internal_int_minus_one :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // remainder = numerator % denominator. 0 <= remainder < denominator if denominator > 0 denominator < remainder <= 0 if denominator < 0
  internal_int_mod :: proc(remainder, numerator, denominator: ^Int, allocator := context.allocator) -> (err: Error)

  // remainder = numerator % (1 << bits)
  internal_int_mod_bits :: proc(remainder, numerator: ^Int, bits: int, allocator := context.allocator) -> (err: Error)
  // Perform mod digit on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_mod_digit :: proc(numerator: ^Int, denominator: DIGIT, allocator := context.allocator) -> (remainder: DIGIT, err: Error)

  // High level multiplication (handles sign).
  internal_int_mul :: proc(dest, src, multiplier: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform mul denom on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_mul_denom :: proc(dst, x, y: ^Int, allocator := context.allocator) -> (err: Error)

  // Multiply by a DIGIT.
  internal_int_mul_digit :: proc(dest, src: ^Int, multiplier: DIGIT, allocator := context.allocator) -> (err: Error)

  // Multiply bigint `a` with int `d` and put the result in `dest`. Like `internal_int_mul_digit` but with an integer as the small input.
  internal_int_mul_integer :: proc(dest, a: ^Int, b: $T, allocator := context.allocator) -> (err: Error)

  // remainder = (number * multiplicand) % modulus.
  internal_int_mulmod :: proc(remainder, number, multiplicand, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to NaN and optionally shrink it to the minimum backing size.
  internal_int_nan :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // Set `dest` to `-src`.
  internal_int_neg :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Set the `Int` to 1 and optionally shrink it to the minimum backing size.
  internal_int_one :: proc(a: ^Int, minimize := false, allocator := context.allocator) -> (err: Error)

  // 2's complement `or`, returns `dest = a | b;`
  internal_int_or :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)

  // Based on gmp's mpz_export. See https://gmplib.org/manual/Integer-Import-and-Export.html
  internal_int_pack :: proc(a: ^Int, buf: []$T, nails := 0, order := Order.LSB_First) -> (written: int, err: Error)

  // Calculate the size needed for `internal_int_pack`.
  internal_int_pack_count :: proc(a: ^Int, $T: typeid, nails := 0) -> (size_needed: int)

  // Calculate dest = base^power using a square-multiply algorithm. Assumes `dest` and `base` not to be `nil` and to have been initialized.
  internal_int_pow :: proc(dest, base: ^Int, power: int, allocator := context.allocator) -> (err: Error)

  // Calculate `dest = base^power`. Assumes `dest` not to be `nil` and to have been initialized.
  internal_int_pow_int :: proc(dest: ^Int, base, power: int, allocator := context.allocator) -> (err: Error)

  // This is a shell function that calls either the normal or Montgomery exptmod functions. Originally the call to the Montgomery code was embedded in the normal function but that wasted alot of stack space for nothing (since 99% of the time the Montgomery code would be called).
  internal_int_power_modulo :: proc(res, G, X, P: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform power of two on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_power_of_two :: proc(a: ^Int, power: int, allocator := context.allocator) -> (err: Error)
  // Perform prime frobenius underwood on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_prime_frobenius_underwood :: proc(N: ^Int, allocator := context.allocator) -> (result: bool, err: Error)

  // Determines if an Integer is divisible by one of the _PRIME_TABLE primes. Returns true if it is, false if not.
  internal_int_prime_is_divisible :: proc(a: ^Int, allocator := context.allocator) -> (res: bool, err: Error)

  // Miller-Rabin test of "a" to the base of "b" as described in HAC pp. 139 Algorithm 4.24.
  internal_int_prime_miller_rabin :: proc(a, b: ^Int, allocator := context.allocator) -> (probably_prime: bool, err: Error)

  // Finds the next prime after the number `a` using `t` trials of Miller-Rabin, in place: It sets `a` to the prime found. `bbs_style` = true means the prime must be congruent to 3 mod 4
  internal_int_prime_next_prime :: proc(a: ^Int, trials: int, bbs_style: bool, allocator := context.allocator) -> (err: Error)

  // Strong Lucas-Selfridge test. returns true if it is a strong L-S prime, false if it is composite
  internal_int_prime_strong_lucas_selfridge :: proc(a: ^Int, allocator := context.allocator) -> (lucas_selfridge: bool, err: Error)
  // Perform random on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_random :: proc(dest: ^Int, bits: int, allocator := context.allocator) -> (err: Error)
  // Perform random digit on multiprecision integer values.
  internal_int_random_digit :: proc() -> (res: DIGIT)

  // Read an Int from an ASCII file.
  internal_int_read_from_ascii_file :: proc(a: ^Int, filename: string, radix := i8(10), allocator := context.allocator) -> (err: Error)

  // Find the nth root of an Integer, truncated towards zero. Result found such that `dest**n <= |src| < (dest+1)**n`, with the sign of `src`.
  internal_int_root_n :: proc(dest, src: ^Int, n: int, allocator := context.allocator) -> (err: Error)

  // Helpers to set an `Int` to a specific value.
  internal_int_set_from_integer :: proc(dest: ^Int, src: $T, minimize := false, allocator := context.allocator) -> (err: Error)

  // Shift left by a certain bit count.
  internal_int_shl :: proc(dest, src: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // dest = src * 2 dest = src << 1
  internal_int_shl1 :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform shr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_shr :: proc(dest, source: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // dest = src / 2 dest = src >> 1
  internal_int_shr1 :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Shift right by a certain bit count with sign extension.
  internal_int_shr_signed :: proc(dest, src: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // Resize backing store. We don't need to pass the allocator, because the storage itself stores it.
  internal_int_shrink :: proc(a: ^Int) -> (err: Error)

  // quotient, remainder := numerator >> bits; `remainder` is allowed to be passed a `nil`, in which case `mod` won't be computed.
  internal_int_shrmod :: proc(quotient, remainder, numerator: ^Int, bits: int, allocator := context.allocator) -> (err: Error)

  // remainder = (number * number) % modulus.
  internal_int_sqrmod :: proc(remainder, number, modulus: ^Int, allocator := context.allocator) -> (err: Error)

  // This function is less generic than `root_n`, simpler and faster. Assumes `dest` and `src` not to be `nil` and to have been initialized.
  internal_int_sqrt :: proc(dest, src: ^Int, allocator := context.allocator) -> (err: Error)

  // Tonelli-Shanks algorithm https://en.wikipedia.org/wiki/Tonelli%E2%80%93Shanks_algorithm https://gmplib.org/list-archives/gmp-discuss/2013-April/005300.html
  internal_int_sqrtmod_prime :: proc(res, n, prime: ^Int, allocator := context.allocator) -> (err: Error)

  // Low-level subtraction, signed. Handbook of Applied Cryptography, algorithm 14.9. dest = number - decrease. Assumes |number| > |decrease|.
  internal_int_sub_digit :: proc(dest, number: ^Int, digit: DIGIT, allocator := context.allocator) -> (err: Error)

  // Low-level subtraction, signed. Handbook of Applied Cryptography, algorithm 14.9. dest = number - decrease. Assumes |number| > |decrease|.
  internal_int_sub_signed :: proc(dest, number, decrease: ^Int, allocator := context.allocator) -> (err: Error)

  // Low-level subtraction, dest = number - decrease. Assumes |number| > |decrease|. Handbook of Applied Cryptography, algorithm 14.9.
  internal_int_sub_unsigned :: proc(dest, number, decrease: ^Int, allocator := context.allocator) -> (err: Error)

  // remainder = (number - decrease) % modulus.
  internal_int_submod :: proc(remainder, number, decrease, modulus: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform unpack on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_int_unpack :: proc(a: ^Int, buf: []$T, nails := 0, order := Order.LSB_First, allocator := context.allocator) -> (err: Error)

  // Write an Int to an ASCII file.
  internal_int_write_to_ascii_file :: proc(a: ^Int, filename: string, radix := i8(10), allocator := context.allocator) -> (err: Error)

  // 2's complement `xor`, returns `dest = a ~ b;`
  internal_int_xor :: proc(dest, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform platform abs on multiprecision integer values. Returns `n if n >= 0 else -n`.
  internal_platform_abs :: proc(n: $T) -> T where intrinsics.type_is_integer(T)

  // Performs one Fermat test.
  internal_prime_fermat :: proc(a, b: ^Int, allocator := context.allocator) -> (fermat: bool, err: Error)

  // Makes a truly random prime of a given size (bits),
  internal_random_prime :: proc(a: ^Int, size_in_bits: int, trials: int, flags := Primality_Flags{}, allocator := context.allocator) -> (err: Error)
  // Perform destroy on rational values.
  internal_rat_destroy :: proc(rationals: ..^Rat)
  // Perform norm on rational values. Check the returned error for allocation and arithmetic failures.
  internal_rat_norm :: proc(z: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform to float on rational values. Check the returned error for allocation and arithmetic failures.
  internal_rat_to_float :: proc($T: typeid, z: ^Rat, allocator := context.allocator) -> (f: T, exact: bool, err: Error)  where intrinsics.type_is_float(T)
  // Perform sqr on multiprecision integer values. Check the returned error for allocation and arithmetic failures.
  internal_sqr :: proc(dest, src: ^Int, allocator := context.allocator) -> (res: Error)

  // Returns the number of Rabin-Miller trials needed for a given bit size.
  number_of_rabin_miller_trials :: proc(bit_size: int) -> (number_of_trials: int)

  // With `n` items, calculate how many ways that `r` of them can be ordered.
  permutations_with_repetition :: proc(dest: ^Int, n, r: int, allocator := context.allocator) -> (error: Error)

  // With `n` items, calculate how many ways that `r` of them can be ordered without any repeats.
  permutations_without_repetition :: proc(dest: ^Int, n, r: int, allocator := context.allocator) -> (error: Error)
  // Returns `n if n >= 0 else -n`.
  platform_abs :: proc(n: $T) -> T where intrinsics.type_is_integer(T)
  // Power of two for `math.big`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L261)
  power_of_two :: proc(a: ^Int, power: int, allocator := context.allocator) -> (err: Error)

  // We size for `string` by default.
  radix_size :: proc(a: ^Int, radix: i8, zero_terminate := false, allocator := context.allocator) -> (size: int, err: Error)
  // Perform abs on rational values. Check the returned error for allocation and arithmetic failures.
  rat_abs :: proc(dst, x: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform add int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_add_int :: proc(dst, x: ^Rat, y: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform add rat on rational values. Check the returned error for allocation and arithmetic failures.
  rat_add_rat :: proc(dst, x, y: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform compare on rational values. Check the returned error for allocation and arithmetic failures.
  rat_compare :: proc(x, y: ^Rat, allocator := context.allocator) -> (comparison: int, error: Error)
  // Perform copy on rational values. Check the returned error for allocation and arithmetic failures.
  rat_copy :: proc(dst, src: ^Rat, minimize := false, allocator := context.allocator) -> (err: Error)
  // Perform div int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_div_int :: proc(dst, x: ^Rat, y: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform div rat on rational values. Check the returned error for allocation and arithmetic failures.
  rat_div_rat :: proc(dst, x, y: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform is even on rational values. Check the returned error for allocation and arithmetic failures. Check `ok` before reading the other returned values.
  rat_is_even :: proc(z: ^Rat) -> (ok: bool, err: Error)
  // Perform is int on rational values.
  rat_is_int :: proc(z: ^Rat) -> bool
  // Perform is negative on rational values. Check the returned error for allocation and arithmetic failures. Check `ok` before reading the other returned values.
  rat_is_negative :: proc(z: ^Rat) -> (ok: bool, err: Error)
  // Perform is odd on rational values. Check the returned error for allocation and arithmetic failures. Check `ok` before reading the other returned values.
  rat_is_odd :: proc(z: ^Rat) -> (ok: bool, err: Error)
  // Perform is positive on rational values. Check the returned error for allocation and arithmetic failures. Check `ok` before reading the other returned values.
  rat_is_positive :: proc(z: ^Rat) -> (ok: bool, err: Error)
  // Perform is zero on rational values.
  rat_is_zero :: proc(z: ^Rat) -> bool
  // Perform mul int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_mul_int :: proc(dst, x: ^Rat, y: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform mul rat on rational values. Check the returned error for allocation and arithmetic failures.
  rat_mul_rat :: proc(dst, x, y: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform neg on rational values. Check the returned error for allocation and arithmetic failures.
  rat_neg :: proc(dst, x: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform set digit on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_digit :: proc(dst: ^Rat, a: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform set f16 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_f16 :: proc(dst: ^Rat, f: f16, allocator := context.allocator) -> (err: Error)
  // Perform set f32 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_f32 :: proc(dst: ^Rat, f: f32, allocator := context.allocator) -> (err: Error)
  // Perform set f64 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_f64 :: proc(dst: ^Rat, f: f64, allocator := context.allocator) -> (err: Error)
  // Perform set frac digit on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_frac_digit :: proc(dst: ^Rat, a, b: DIGIT, allocator := context.allocator) -> (err: Error)
  // Perform set frac int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_frac_int :: proc(dst: ^Rat, a, b: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform set i64 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_i64 :: proc(dst: ^Rat, x: i64, allocator := context.allocator) -> (err: Error)
  // Perform set int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_int :: proc(dst: ^Rat, a: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform set rat on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_rat :: proc(dst, x: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform set u64 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_set_u64 :: proc(dst: ^Rat, x: u64, allocator := context.allocator) -> (err: Error)
  // Perform sign on rational values.
  rat_sign :: proc(z: ^Rat) -> Sign
  // Perform sqr on rational values. Check the returned error for allocation and arithmetic failures.
  rat_sqr :: proc(dest, src: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform sub int on rational values. Check the returned error for allocation and arithmetic failures.
  rat_sub_int :: proc(dst, x: ^Rat, y: ^Int, allocator := context.allocator) -> (err: Error)
  // Perform sub rat on rational values. Check the returned error for allocation and arithmetic failures.
  rat_sub_rat :: proc(dst, x, y: ^Rat, allocator := context.allocator) -> (err: Error)
  // Perform swap on rational values.
  rat_swap :: proc(a, b: ^Rat)
  // Perform to f16 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_to_f16 :: proc(z: ^Rat, allocator := context.allocator) -> (f: f16, exact: bool, err: Error)
  // Perform to f32 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_to_f32 :: proc(z: ^Rat, allocator := context.allocator) -> (f: f32, exact: bool, err: Error)
  // Perform to f64 on rational values. Check the returned error for allocation and arithmetic failures.
  rat_to_f64 :: proc(z: ^Rat, allocator := context.allocator) -> (f: f64, exact: bool, err: Error)

  // Resize backing store.
  shrink :: proc(a: ^Int, allocator := context.allocator) -> (err: Error)
  // Zero unused for `math.big`. Usage: `math_big.zero_unused(dest, old_used)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/big/helpers.odin#L410)
  zero_unused :: proc(dest: ^Int, old_used := -1)
