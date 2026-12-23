use std::mem::align_of;
/// Returns the ABI-required minimum alignment of a type, in bytes.
pub fn align_of() -> usize { unimplemented!() }

use std::mem::align_of_val;
/// Returns the ABI-required minimum alignment of the type of the value that val points to, in bytes.
pub fn align_of_val(val: &T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::mem::align_of_val_raw;
/// Returns the ABI-required minimum alignment of the type of the value that val points to, in bytes.
pub fn align_of_val_raw(val: *const T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::mem::conjure_zst;
/// Create a fresh instance of the inhabited ZST type T.
pub fn conjure_zst() -> T { unimplemented!() }

use std::mem::copy;
/// Bitwise-copies a value.
pub fn copy(x: &T) -> Twhere T: Copy, { unimplemented!() }

use std::mem::discriminant;
/// Returns a value uniquely identifying the enum variant in v.
pub fn discriminant(v: &T) -> Discriminant<T> { unimplemented!() }

use std::mem::drop;
/// Disposes of a value.
pub fn drop(_x: T) -> () { unimplemented!() }

use std::mem::forget;
/// Takes ownership and “forgets” about the value without running its destructor.
pub fn forget(t: T) -> () { unimplemented!() }

use std::mem::forget_unsized;
/// Like forget, but also accepts unsized values.
pub fn forget_unsized(t: T) -> () { unimplemented!() }

use std::mem::min_align_of;
/// use align_of instead
pub fn min_align_of() -> usize { unimplemented!() }

use std::mem::min_align_of_val;
/// use align_of_val instead
pub fn min_align_of_val(val: &T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::mem::needs_drop;
/// Returns true if dropping values of type T matters.
pub fn needs_drop() -> boolwhere T: ?Sized, { unimplemented!() }

use std::mem::replace;
/// Moves src into the referenced dest, returning the previous dest value.
pub fn replace(dest: &mut T, src: T) -> T { unimplemented!() }

use std::mem::size_of;
/// Returns the size of a type in bytes.
pub fn size_of() -> usize { unimplemented!() }

use std::mem::size_of_val;
/// Returns the size of the pointed-to value in bytes.
pub fn size_of_val(val: &T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::mem::size_of_val_raw;
/// Returns the size of the pointed-to value in bytes.
pub fn size_of_val_raw(val: *const T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::mem::swap;
/// Swaps the values at two mutable locations, without deinitializing either one.
pub fn swap(x: &mut T, y: &mut T) -> () { unimplemented!() }

use std::mem::take;
/// Replaces dest with the default value of T, returning the previous dest value.
pub fn take(dest: &mut T) -> Twhere T: Default, { unimplemented!() }

use std::mem::transmute;
/// Reinterprets the bits of a value of one type as another type.
pub fn transmute(src: Src) -> Dst { unimplemented!() }

use std::mem::transmute_copy;
/// Interprets src as having type &Dst, and then reads src without moving the contained value.
pub fn transmute_copy(src: &Src) -> Dstwhere Src: ?Sized, { unimplemented!() }

use std::mem::transmute_neo;
/// New version of transmute, exposed under this name so it can be iterated upon without risking breakage to uses of “real” transmute.
pub fn transmute_neo(src: Src) -> Dst { unimplemented!() }

use std::mem::transmute_prefix;
/// Like transmute, but only initializes the “common prefix” of the first min(size_of::<Src>(), size_of::<Dst>()) bytes of the destination from the corresponding bytes of the source.
pub fn transmute_prefix(src: Src) -> Dst { unimplemented!() }

use std::mem::of;
/// Returns the TypeId of the generic type parameter.
pub fn of() -> TypeIdwhere T: ?Sized, { unimplemented!() }

use std::mem::uninitialized;
/// use mem::MaybeUninit instead
pub fn uninitialized() -> T { unimplemented!() }

use std::mem::variant_count;
/// Returns the number of variants in the enum type T.
pub fn variant_count() -> usize { unimplemented!() }

use std::mem::zeroed;
/// Returns the value of type T represented by the all-zero byte-pattern.
pub fn zeroed() -> T { unimplemented!() }
