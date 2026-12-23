import "core:crypto/ristretto255"

// Use `import "core:crypto/ristretto255"` for ristretto255 support. The module provides `ge_add`, `ge_bytes`, `ge_clear` and `ge_cond_assign`.
package ristretto255

  // ge_add sets `ge = a + b`.
  ge_add :: proc(ge, a, b: ^Group_Element)

  // ge_bytes sets dst to the canonical encoding of ge.
  ge_bytes :: proc(ge: ^Group_Element, dst: []byte)

  // ge_clear clears ge to the uninitialized state.
  ge_clear :: proc(ge: ^Group_Element)

  // ge_cond_assign sets `ge = ge` if and only if (⟺) `ctrl == 0` and `ge = a` if and only if (⟺) `ctrl == 1`. Behavior for all other values of ctrl are undefined,
  ge_cond_assign :: proc(ge, a: ^Group_Element, ctrl: int)

  // ge_cond_negate sets `ge = a` if and only if (⟺) `ctrl == 0` and `ge = -a` if and only if (⟺) `ctrl == 1`. Behavior for all other values of ctrl are undefined,
  ge_cond_negate :: proc(ge, a: ^Group_Element, ctrl: int)

  // ge_cond_select sets `ge = a` if and only if (⟺) `ctrl == 0` and `ge = b` if and only if (⟺) `ctrl == 1`. Behavior for all other values of ctrl are undefined,
  ge_cond_select :: proc(ge, a, b: ^Group_Element, ctrl: int)

  // ge_double sets `ge = a + a`.
  ge_double :: proc(ge, a: ^Group_Element)

  // ge_equal returns 1 if and only if (⟺) `a == b`, and 0 otherwise.
  ge_equal :: proc(a, b: ^Group_Element) -> int

  // ge_generator sets ge to the group generator.
  ge_generator :: proc(ge: ^Group_Element)

  // ge_identity sets ge to the identity (neutral) element.
  ge_identity :: proc(ge: ^Group_Element)

  // ge_is_identity returns 1 if and only if (⟺) `ge` is the identity element, and 0 otherwise.
  ge_is_identity :: proc(ge: ^Group_Element) -> int

  // ge_negate sets `ge = -a`.
  ge_negate :: proc(ge, a: ^Group_Element)

  // ge_scalarmult sets `ge = A * sc`.
  ge_scalarmult :: proc(ge, A: ^Group_Element, sc: ^Scalar)

  // ge_scalarmult_generator sets `ge = G * sc`
  ge_scalarmult_generator :: proc(ge: ^Group_Element, sc: ^Scalar)

  // ge_scalarmult_vartime sets `ge = A * sc` in variable time.
  ge_scalarmult_vartime :: proc(ge, A: ^Group_Element, sc: ^Scalar)

  // ge_set sets `ge = a`.
  ge_set :: proc(ge, a: ^Group_Element)

  // ge_set_bytes sets ge to the result of decoding b as a ristretto255 group element, and returns true on success.
  ge_set_bytes :: proc(ge: ^Group_Element, b: []byte) -> bool

  // ge_set_wide_bytes sets ge to the result of deriving a ristretto255 group element, from a wide (512-bit) byte string.
  ge_set_wide_bytes :: proc(ge: ^Group_Element, b: []byte)

  // sc_add sets `sc = a + b`.
  sc_add :: proc(sc, a, b: ^Scalar)

  // sc_bytes sets dst to the canonical encoding of sc.
  sc_bytes :: proc(sc: ^Scalar, dst: []byte)

  // sc_clear clears sc to the uninitialized state.
  sc_clear :: proc(sc: ^Scalar)

  // sc_cond_assign sets `sc = sc` if and only if (⟺) `ctrl == 0` and `sc = a` if and only if (⟺) `ctrl == 1`. Behavior for all other values of ctrl are undefined,
  sc_cond_assign :: proc(sc, a: ^Scalar, ctrl: int)

  // sc_equal returns 1 if and only if (⟺) `a == b`, and 0 otherwise.
  sc_equal :: proc(a, b: ^Scalar) -> int

  // sc_mul sets `sc = a * b`.
  sc_mul :: proc(sc, a, b: ^Scalar)

  // sc_negate sets `sc = -a`.
  sc_negate :: proc(sc, a: ^Scalar)

  // sc_set sets `sc = a`.
  sc_set :: proc(sc, a: ^Scalar)

  // sc_set_bytes sets sc to the result of decoding b as a ristretto255 scalar, and returns true on success.
  sc_set_bytes :: proc(sc: ^Scalar, b: []byte) -> bool

  // sc_set_wide_bytes sets sc to the result of deriving a ristretto255 scalar, from a wide (512-bit) byte string by interpreting b as a little-endian value, and reducing it mod the group order.
  sc_set_bytes_wide :: proc(sc: ^Scalar, b: []byte)

  // sc_set_u64 sets `sc = i`.
  sc_set_u64 :: proc(sc: ^Scalar, i: u64)

  // sc_square sets `sc = a^2`.
  sc_square :: proc(sc, a: ^Scalar)

  // sc_sub sets `sc = a - b`.
  sc_sub :: proc(sc, a, b: ^Scalar)
