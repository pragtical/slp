/// **C23** Test the revision of `<stdckdint.h>` after inclusion.
/// C23 defines `__STDC_VERSION_STDCKDINT_H__` as `202311L`.
#define __STDC_VERSION_STDCKDINT_H__

/// **C23** Store the sum in `*result`. Returns true if the mathematical sum
/// does not fit the destination, in which case the stored value has wrapped.
/// Use `if (ckd_add(&length, used, extra)) return false;` before growing a buffer.
#define ckd_add(result, a, b) ((bool)0)

/// **C23** Store the difference in `*result`. Returns true if the destination
/// cannot represent it. Check `ckd_sub(&left, total, consumed)` before using
/// an unsigned remainder. The operands can have different integer types.
#define ckd_sub(result, a, b) ((bool)0)

/// **C23** Store the product in `*result`. A true result signals overflow.
/// Check `ckd_mul(&bytes, count, sizeof *items)` before allocating memory.
/// Plain char, bool, enum and bit-precise integer types are excluded.
#define ckd_mul(result, a, b) ((bool)0)
