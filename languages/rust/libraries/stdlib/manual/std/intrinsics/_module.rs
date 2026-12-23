use std::intrinsics::abort;
/// Aborts the execution of the process.
pub fn abort() -> ! { unimplemented!() }

use std::intrinsics::add_with_overflow;
/// Performs checked integer addition.
pub fn add_with_overflow(x: T, y: T) -> (T, bool)where T: Copy, { unimplemented!() }

use std::intrinsics::aggregate_raw_ptr;
/// Lowers in MIR to Rvalue::Aggregate with AggregateKind::RawPtr.
pub fn aggregate_raw_ptr(data: D, meta: M) -> Pwhere P: BuiltinDeref, <P as BuiltinDeref>::Pointee: Pointee<Metadata = M>, { unimplemented!() }

use std::intrinsics::align_of;
/// The minimum alignment of a type.
pub fn align_of() -> usize { unimplemented!() }

use std::intrinsics::align_of_val;
/// The required alignment of the referenced value.
pub fn align_of_val(ptr: *const T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::intrinsics::arith_offset;
/// Calculates the offset from a pointer, potentially wrapping.
pub fn arith_offset(dst: *const T, offset: isize) -> *const T { unimplemented!() }

use std::intrinsics::assert_inhabited;
/// A guard for unsafe functions that cannot ever be executed if T is uninhabited: This will statically either panic, or do nothing. It does not guarantee to ever panic, and should only be called if an assertion failure will imply language UB in the following code.
pub fn assert_inhabited() -> () { unimplemented!() }

use std::intrinsics::assert_mem_uninitialized_valid;
/// A guard for std::mem::uninitialized. This will statically either panic, or do nothing. It does not guarantee to ever panic, and should only be called if an assertion failure will imply language UB in the following code.
pub fn assert_mem_uninitialized_valid() -> () { unimplemented!() }

use std::intrinsics::assert_zero_valid;
/// A guard for unsafe functions that cannot ever be executed if T does not permit zero-initialization: This will statically either panic, or do nothing. It does not guarantee to ever panic, and should only be called if an assertion failure will imply language UB in the following code.
pub fn assert_zero_valid() -> () { unimplemented!() }

use std::intrinsics::assume;
/// Informs the optimizer that a condition is always true. If the condition is false, the behavior is undefined.
pub fn assume(b: bool) -> () { unimplemented!() }

use std::intrinsics::atomic_and;
/// Bitwise and with the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_and( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::atomic_cxchg;
/// Stores a value if the current value is the same as the old value. T must be an integer or pointer type.
pub fn atomic_cxchg( dst: *mut T, old: T, src: T, ) -> (T, bool)where T: Copy, { unimplemented!() }

use std::intrinsics::atomic_cxchgweak;
/// Stores a value if the current value is the same as the old value. T must be an integer or pointer type. The comparison may spuriously fail.
pub fn atomic_cxchgweak( _dst: *mut T, _old: T, _src: T, ) -> (T, bool)where T: Copy, { unimplemented!() }

use std::intrinsics::atomic_fence;
/// An atomic fence.
pub fn atomic_fence() -> () { unimplemented!() }

use std::intrinsics::atomic_load;
/// Loads the current value of the pointer. T must be an integer or pointer type.
pub fn atomic_load( src: *const T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_max;
/// Maximum with the current value using a signed comparison. T must be a signed integer type.
pub fn atomic_max( dst: *mut T, src: T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_min;
/// Minimum with the current value using a signed comparison. T must be a signed integer type.
pub fn atomic_min( dst: *mut T, src: T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_nand;
/// Bitwise nand with the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_nand( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::atomic_or;
/// Bitwise or with the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_or( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::atomic_singlethreadfence;
/// An atomic fence for synchronization within a single thread.
pub fn atomic_singlethreadfence() -> () { unimplemented!() }

use std::intrinsics::atomic_store;
/// Stores the value at the specified memory location. T must be an integer or pointer type.
pub fn atomic_store( dst: *mut T, val: T, ) -> () { unimplemented!() }

use std::intrinsics::atomic_umax;
/// Maximum with the current value using an unsigned comparison. T must be an unsigned integer type.
pub fn atomic_umax( dst: *mut T, src: T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_umin;
/// Minimum with the current value using an unsigned comparison. T must be an unsigned integer type.
pub fn atomic_umin( dst: *mut T, src: T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_xadd;
/// Adds to the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_xadd( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::atomic_xchg;
/// Stores the value at the specified memory location, returning the old value. T must be an integer or pointer type.
pub fn atomic_xchg( dst: *mut T, src: T, ) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::atomic_xor;
/// Bitwise xor with the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_xor( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::atomic_xsub;
/// Subtract from the current value, returning the previous value. T must be an integer or pointer type. U must be the same as T if that is an integer type, or usize if T is a pointer type.
pub fn atomic_xsub( dst: *mut T, src: U, ) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::autodiff;
/// Generates the LLVM body for the automatic differentiation of f using Enzyme, with df as the derivative function and args as its arguments.
pub fn autodiff(f: F, df: G, args: T) -> Rwhere T: Tuple, { unimplemented!() }

use std::intrinsics::bitreverse;
/// Reverses the bits in an integer type T.
pub fn bitreverse(x: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::black_box;
/// See documentation of std::hint::black_box for details.
pub fn black_box(dummy: T) -> T { unimplemented!() }

use std::intrinsics::breakpoint;
/// Executes a breakpoint trap, for inspection by a debugger.
pub fn breakpoint() -> () { unimplemented!() }

use std::intrinsics::bswap;
/// Reverses the bytes in an integer type T.
pub fn bswap(x: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::caller_location;
/// Gets a reference to a static Location indicating where it was called.
pub fn caller_location() -> &'static Location<'static> { unimplemented!() }

use std::intrinsics::carrying_mul_add;
/// Performs full-width multiplication and addition with a carry: multiplier * multiplicand + addend + carry.
pub fn carrying_mul_add( multiplier: T, multiplicand: T, addend: T, carry: T, ) -> (U, T)where T: CarryingMulAdd<Unsigned = U>, { unimplemented!() }

use std::intrinsics::carryless_mul;
/// Carryless multiply.
pub fn carryless_mul(a: T, b: T) -> Twhere T: CarrylessMul, { unimplemented!() }

use std::intrinsics::catch_unwind;
/// Rust’s “try catch” construct for unwinding. Invokes the function pointer try_fn with the data pointer data, and calls catch_fn if unwinding occurs while try_fn runs. Returns true if unwinding occurred and catch_fn was called; returns false otherwise.
pub fn catch_unwind( _try_fn: unsafe fn(*mut Data), _data: *mut Data, _catch_fn: unsafe fn(*mut Data, *mut u8), ) -> boolwhere Data: Thin, { unimplemented!() }

use std::intrinsics::ceilf128;
/// Returns the smallest integer greater than or equal to an f128.
pub fn ceilf128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::ceilf16;
/// Returns the smallest integer greater than or equal to an f16.
pub fn ceilf16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::ceilf32;
/// Returns the smallest integer greater than or equal to an f32.
pub fn ceilf32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::ceilf64;
/// Returns the smallest integer greater than or equal to an f64.
pub fn ceilf64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::cold_path;
/// Hints to the compiler that current code path is cold.
pub fn cold_path() -> () { unimplemented!() }

use std::intrinsics::compare_bytes;
/// Lexicographically compare [left, left + bytes) and [right, right + bytes) as unsigned bytes, returning negative if left is less, zero if all the bytes match, or positive if left is greater.
pub fn compare_bytes( left: *const u8, right: *const u8, bytes: usize, ) -> i32 { unimplemented!() }

use std::intrinsics::const_allocate;
/// Allocates a block of memory at compile time. At runtime, just returns a null pointer.
pub fn const_allocate(_size: usize, _align: usize) -> *mut u8 { unimplemented!() }

use std::intrinsics::const_deallocate;
/// Deallocates a memory which allocated by intrinsics::const_allocate at compile time. At runtime, it does nothing.
pub fn const_deallocate(_ptr: *mut u8, _size: usize, _align: usize) -> () { unimplemented!() }

use std::intrinsics::const_eval_select;
/// Selects which function to call depending on the context.
pub fn const_eval_select( _arg: ARG, _called_in_const: F, _called_at_rt: G, ) -> RETwhere ARG: Tuple, G: FnOnce<ARG, Output = RET>, F: FnOnce<ARG, Output = RET>, { unimplemented!() }

use std::intrinsics::const_make_global;
/// Convert the allocation this pointer points to into immutable global memory. The pointer must point to the beginning of a heap allocation. This operation only makes sense during compile time. At runtime, it does nothing.
pub fn const_make_global(ptr: *mut u8) -> *const u8 { unimplemented!() }

use std::intrinsics::contract_check_ensures;
/// Check if the post-condition cond has been met.
pub fn contract_check_ensures(cond: Option<C>, ret: Ret) -> Retwhere C: Fn(&Ret) -> bool + Copy, { unimplemented!() }

use std::intrinsics::contract_check_requires;
/// Check if the pre-condition cond has been met.
pub fn contract_check_requires(cond: C) -> () { unimplemented!() }

use std::intrinsics::copy;
/// import this function via the ptr module instead
pub fn copy(src: *const T, dst: *mut T, count: usize) -> () { unimplemented!() }

use std::intrinsics::copy_nonoverlapping;
/// import this function via the ptr module instead
pub fn copy_nonoverlapping( src: *const T, dst: *mut T, count: usize, ) -> () { unimplemented!() }

use std::intrinsics::copysignf128;
/// Copies the sign from y to x for f128 values.
pub fn copysignf128(x: f128, y: f128) -> f128 { unimplemented!() }

use std::intrinsics::copysignf16;
/// Copies the sign from y to x for f16 values.
pub fn copysignf16(x: f16, y: f16) -> f16 { unimplemented!() }

use std::intrinsics::copysignf32;
/// Copies the sign from y to x for f32 values.
pub fn copysignf32(x: f32, y: f32) -> f32 { unimplemented!() }

use std::intrinsics::copysignf64;
/// Copies the sign from y to x for f64 values.
pub fn copysignf64(x: f64, y: f64) -> f64 { unimplemented!() }

use std::intrinsics::cos;
/// Returns the cosine of a floating-point value.
pub fn cos(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::ctlz;
/// Returns the number of leading unset bits (zeroes) in an integer type T.
pub fn ctlz(x: T) -> u32where T: Copy, { unimplemented!() }

use std::intrinsics::ctlz_nonzero;
/// Like ctlz, but extra-unsafe as it returns undef when given an x with value 0.
pub fn ctlz_nonzero(x: T) -> u32where T: Copy, { unimplemented!() }

use std::intrinsics::ctpop;
/// Returns the number of bits set in an integer type T
pub fn ctpop(x: T) -> u32where T: Copy, { unimplemented!() }

use std::intrinsics::cttz;
/// Returns the number of trailing unset bits (zeroes) in an integer type T.
pub fn cttz(x: T) -> u32where T: Copy, { unimplemented!() }

use std::intrinsics::cttz_nonzero;
/// Like cttz, but extra-unsafe as it returns undef when given an x with value 0.
pub fn cttz_nonzero(x: T) -> u32where T: Copy, { unimplemented!() }

use std::intrinsics::discriminant_value;
/// Returns the value of the discriminant for the variant in ‘v’; if T has no discriminant, returns 0.
pub fn discriminant_value( v: &T, ) -> <T as DiscriminantKind>::Discriminant { unimplemented!() }

use std::intrinsics::disjoint_bitor;
/// Combine two values which have no bits in common.
pub fn disjoint_bitor(a: T, b: T) -> Twhere T: DisjointBitOr, { unimplemented!() }

use std::intrinsics::exact_div;
/// Performs an exact division, resulting in undefined behavior where x % y != 0 or y == 0 or x == T::MIN && y == -1
pub fn exact_div(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::exp;
/// Returns the exponential of a floating-point value.
pub fn exp(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::exp2;
/// Returns 2 raised to the power of a floating-point value.
pub fn exp2(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::fabs;
/// Returns the absolute value of a floating-point value.
pub fn fabs(x: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fadd_algebraic;
/// Float addition that allows optimizations based on algebraic rules.
pub fn fadd_algebraic(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fadd_fast;
/// Float addition that allows optimizations based on algebraic rules. Requires that inputs and output of the operation are finite, causing UB otherwise.
pub fn fadd_fast(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fdiv_algebraic;
/// Float division that allows optimizations based on algebraic rules.
pub fn fdiv_algebraic(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fdiv_fast;
/// Float division that allows optimizations based on algebraic rules. Requires that inputs and output of the operation are finite, causing UB otherwise.
pub fn fdiv_fast(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::field_offset;
/// The offset of a field queried by its field representing type.
pub fn field_offset() -> usizewhere F: Field, { unimplemented!() }

use std::intrinsics::field_representing_type_actual_type_id;
/// Gets the actual field TypeId of the FieldRepresentingType’s TypeId.
pub fn field_representing_type_actual_type_id( _frt_type_id: TypeId, ) -> TypeId { unimplemented!() }

use std::intrinsics::field_representing_type_name;
/// Gets the name of the field represented by the FieldRepresentingType’s TypeId.
pub fn field_representing_type_name(_frt_type_id: TypeId) -> &'static str { unimplemented!() }

use std::intrinsics::field_representing_type_offset;
/// Gets the name of the field represented by the FieldRepresentingType’s TypeId.
pub fn field_representing_type_offset(_frt_type_id: TypeId) -> usize { unimplemented!() }

use std::intrinsics::float_to_int_unchecked;
/// Converts with LLVM’s fptoui/fptosi, which may return undef for values out of range (https://github.com/rust-lang/rust/issues/10184)
pub fn float_to_int_unchecked(value: Float) -> Intwhere Float: FloatPrimitive, Int: Copy, { unimplemented!() }

use std::intrinsics::floorf128;
/// Returns the largest integer less than or equal to an f128.
pub fn floorf128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::floorf16;
/// Returns the largest integer less than or equal to an f16.
pub fn floorf16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::floorf32;
/// Returns the largest integer less than or equal to an f32.
pub fn floorf32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::floorf64;
/// Returns the largest integer less than or equal to an f64.
pub fn floorf64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::fmaf128;
/// Returns a * b + c without rounding the intermediate result for f128 values.
pub fn fmaf128(a: f128, b: f128, c: f128) -> f128 { unimplemented!() }

use std::intrinsics::fmaf16;
/// Returns a * b + c without rounding the intermediate result for f16 values.
pub fn fmaf16(a: f16, b: f16, c: f16) -> f16 { unimplemented!() }

use std::intrinsics::fmaf32;
/// Returns a * b + c without rounding the intermediate result for f32 values.
pub fn fmaf32(a: f32, b: f32, c: f32) -> f32 { unimplemented!() }

use std::intrinsics::fmaf64;
/// Returns a * b + c without rounding the intermediate result for f64 values.
pub fn fmaf64(a: f64, b: f64, c: f64) -> f64 { unimplemented!() }

use std::intrinsics::fmul_algebraic;
/// Float multiplication that allows optimizations based on algebraic rules.
pub fn fmul_algebraic(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fmul_fast;
/// Float multiplication that allows optimizations based on algebraic rules. Requires that inputs and output of the operation are finite, causing UB otherwise.
pub fn fmul_fast(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fmuladdf128;
/// Returns a * b + c for f128 values, non-deterministically executing either a fused multiply-add or two operations with rounding of the intermediate result.
pub fn fmuladdf128(a: f128, b: f128, c: f128) -> f128 { unimplemented!() }

use std::intrinsics::fmuladdf16;
/// Returns a * b + c for f16 values, non-deterministically executing either a fused multiply-add or two operations with rounding of the intermediate result.
pub fn fmuladdf16(a: f16, b: f16, c: f16) -> f16 { unimplemented!() }

use std::intrinsics::fmuladdf32;
/// Returns a * b + c for f32 values, non-deterministically executing either a fused multiply-add or two operations with rounding of the intermediate result.
pub fn fmuladdf32(a: f32, b: f32, c: f32) -> f32 { unimplemented!() }

use std::intrinsics::fmuladdf64;
/// Returns a * b + c for f64 values, non-deterministically executing either a fused multiply-add or two operations with rounding of the intermediate result.
pub fn fmuladdf64(a: f64, b: f64, c: f64) -> f64 { unimplemented!() }

use std::intrinsics::forget;
/// Moves a value out of scope without running drop glue.
pub fn forget(_: T) -> () { unimplemented!() }

use std::intrinsics::frem_algebraic;
/// Float remainder that allows optimizations based on algebraic rules.
pub fn frem_algebraic(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::frem_fast;
/// Float remainder that allows optimizations based on algebraic rules. Requires that inputs and output of the operation are finite, causing UB otherwise.
pub fn frem_fast(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fsub_algebraic;
/// Float subtraction that allows optimizations based on algebraic rules.
pub fn fsub_algebraic(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::fsub_fast;
/// Float subtraction that allows optimizations based on algebraic rules. Requires that inputs and output of the operation are finite, causing UB otherwise.
pub fn fsub_fast(a: T, b: T) -> Twhere T: FloatPrimitive, { unimplemented!() }

use std::intrinsics::integer_max;
/// Integer maximum, signed or unsigned depending on T.
pub fn integer_max(a: T, b: T) -> Twhere T: IntegerPrimitive, { unimplemented!() }

use std::intrinsics::integer_min;
/// Integer minimum, signed or unsigned depending on T.
pub fn integer_min(a: T, b: T) -> Twhere T: IntegerPrimitive, { unimplemented!() }

use std::intrinsics::is_val_statically_known;
/// Returns whether the argument’s value is statically known at compile-time.
pub fn is_val_statically_known(_arg: T) -> boolwhere T: Copy, { unimplemented!() }

use std::intrinsics::likely;
/// Hints to the compiler that branch condition is likely to be true. Returns the value passed to it.
pub fn likely(b: bool) -> bool { unimplemented!() }

use std::intrinsics::log;
/// Returns the natural logarithm of a floating-point value.
pub fn log(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::log10;
/// Returns the base 10 logarithm of a floating-point value.
pub fn log10(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::log2;
/// Returns the base 2 logarithm of a floating-point value.
pub fn log2(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::maximum_number_nsz_f128;
/// Returns the maximum of two f128 values, ignoring NaN.
pub fn maximum_number_nsz_f128(x: f128, y: f128) -> f128 { unimplemented!() }

use std::intrinsics::maximum_number_nsz_f16;
/// Returns the maximum of two f16 values, ignoring NaN.
pub fn maximum_number_nsz_f16(x: f16, y: f16) -> f16 { unimplemented!() }

use std::intrinsics::maximum_number_nsz_f32;
/// Returns the maximum of two f32 values, ignoring NaN.
pub fn maximum_number_nsz_f32(x: f32, y: f32) -> f32 { unimplemented!() }

use std::intrinsics::maximum_number_nsz_f64;
/// Returns the maximum of two f64 values, ignoring NaN.
pub fn maximum_number_nsz_f64(x: f64, y: f64) -> f64 { unimplemented!() }

use std::intrinsics::maximumf128;
/// Returns the maximum of two f128 values, propagating NaN.
pub fn maximumf128(x: f128, y: f128) -> f128 { unimplemented!() }

use std::intrinsics::maximumf16;
/// Returns the maximum of two f16 values, propagating NaN.
pub fn maximumf16(x: f16, y: f16) -> f16 { unimplemented!() }

use std::intrinsics::maximumf32;
/// Returns the maximum of two f32 values, propagating NaN.
pub fn maximumf32(x: f32, y: f32) -> f32 { unimplemented!() }

use std::intrinsics::maximumf64;
/// Returns the maximum of two f64 values, propagating NaN.
pub fn maximumf64(x: f64, y: f64) -> f64 { unimplemented!() }

use std::intrinsics::minimum_number_nsz_f128;
/// Returns the minimum of two f128 values, ignoring NaN.
pub fn minimum_number_nsz_f128(x: f128, y: f128) -> f128 { unimplemented!() }

use std::intrinsics::minimum_number_nsz_f16;
/// Returns the minimum of two f16 values, ignoring NaN.
pub fn minimum_number_nsz_f16(x: f16, y: f16) -> f16 { unimplemented!() }

use std::intrinsics::minimum_number_nsz_f32;
/// Returns the minimum of two f32 values, ignoring NaN.
pub fn minimum_number_nsz_f32(x: f32, y: f32) -> f32 { unimplemented!() }

use std::intrinsics::minimum_number_nsz_f64;
/// Returns the minimum of two f64 values, ignoring NaN.
pub fn minimum_number_nsz_f64(x: f64, y: f64) -> f64 { unimplemented!() }

use std::intrinsics::minimumf128;
/// Returns the minimum of two f128 values, propagating NaN.
pub fn minimumf128(x: f128, y: f128) -> f128 { unimplemented!() }

use std::intrinsics::minimumf16;
/// Returns the minimum of two f16 values, propagating NaN.
pub fn minimumf16(x: f16, y: f16) -> f16 { unimplemented!() }

use std::intrinsics::minimumf32;
/// Returns the minimum of two f32 values, propagating NaN.
pub fn minimumf32(x: f32, y: f32) -> f32 { unimplemented!() }

use std::intrinsics::minimumf64;
/// Returns the minimum of two f64 values, propagating NaN.
pub fn minimumf64(x: f64, y: f64) -> f64 { unimplemented!() }

use std::intrinsics::Assume;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Assume.html
pub fn Assume(operand: bool) -> () { unimplemented!() }

use std::intrinsics::Call;
/// Call a function.
pub fn Call(call: (), goto: ReturnToArg, unwind_action: UnwindActionArg) -> () { unimplemented!() }

use std::intrinsics::Cast;
/// Emits a cast of the specified kind.
pub fn Cast(operand: T, kind: CastKind) -> U { unimplemented!() }

use std::intrinsics::CastPtrToPtr;
/// Emits a CastKind::PtrToPtr cast.
pub fn CastPtrToPtr(operand: T) -> U { unimplemented!() }

use std::intrinsics::CastTransmute;
/// Emits a CastKind::Transmute cast.
pub fn CastTransmute(operand: T) -> U { unimplemented!() }

use std::intrinsics::CastUnsize;
/// Emits a CastKind::PointerCoercion(Unsize) cast.
pub fn CastUnsize(operand: T) -> U { unimplemented!() }

use std::intrinsics::Checked;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Checked.html
pub fn Checked(binop: T) -> (T, bool) { unimplemented!() }

use std::intrinsics::Discriminant;
/// Gets the discriminant of a place.
pub fn Discriminant(place: T) -> <T as DiscriminantKind>::Discriminant { unimplemented!() }

use std::intrinsics::Drop;
/// Drop the contents of a place.
pub fn Drop(place: T, goto: ReturnToArg, unwind_action: UnwindActionArg) -> () { unimplemented!() }

use std::intrinsics::Field;
/// Access the field with the given index of some place.
pub fn Field(place: (), field: u32) -> F { unimplemented!() }

use std::intrinsics::Goto;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Goto.html
pub fn Goto(destination: BasicBlock) -> BasicBlock { unimplemented!() }

use std::intrinsics::Move;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Move.html
pub fn Move(place: T) -> T { unimplemented!() }

use std::intrinsics::Offset;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Offset.html
pub fn Offset(ptr: T, count: U) -> T { unimplemented!() }

use std::intrinsics::PtrMetadata;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.PtrMetadata.html
pub fn PtrMetadata(place: *const P) -> <P as Pointee>::Metadatawhere P: ?Sized, { unimplemented!() }

use std::intrinsics::Return;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Return.html
pub fn Return() -> BasicBlock { unimplemented!() }

use std::intrinsics::ReturnTo;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.ReturnTo.html
pub fn ReturnTo(goto: BasicBlock) -> ReturnToArg { unimplemented!() }

use std::intrinsics::SetDiscriminant;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.SetDiscriminant.html
pub fn SetDiscriminant(place: T, index: u32) -> () { unimplemented!() }

use std::intrinsics::Static;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Static.html
pub fn Static(s: T) -> &'static T { unimplemented!() }

use std::intrinsics::StaticMut;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.StaticMut.html
pub fn StaticMut(s: T) -> *mut T { unimplemented!() }

use std::intrinsics::StorageDead;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.StorageDead.html
pub fn StorageDead(local: T) -> () { unimplemented!() }

use std::intrinsics::StorageLive;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.StorageLive.html
pub fn StorageLive(local: T) -> () { unimplemented!() }

use std::intrinsics::TailCall;
/// Call a function.
pub fn TailCall(call: T) -> () { unimplemented!() }

use std::intrinsics::Unreachable;
/// &copy; 2010 The Rust Project DevelopersLicensed under the Apache License, Version 2.0 or the MIT license, at your option. https://doc.rust-lang.org/std/intrinsics/mir/fn.Unreachable.html
pub fn Unreachable() -> BasicBlock { unimplemented!() }

use std::intrinsics::UnwindCleanup;
/// An unwind action that continues execution in a given basic block.
pub fn UnwindCleanup(goto: BasicBlock) -> UnwindActionArg { unimplemented!() }

use std::intrinsics::UnwindContinue;
/// An unwind action that continues unwinding.
pub fn UnwindContinue() -> UnwindActionArg { unimplemented!() }

use std::intrinsics::UnwindResume;
/// A terminator that resumes the unwinding.
pub fn UnwindResume() -> () { unimplemented!() }

use std::intrinsics::UnwindTerminate;
/// An unwind action that terminates the execution.
pub fn UnwindTerminate(reason: UnwindTerminateReason) -> UnwindActionArg { unimplemented!() }

use std::intrinsics::UnwindUnreachable;
/// An unwind action that triggers undefined behavior.
pub fn UnwindUnreachable() -> UnwindActionArg { unimplemented!() }

use std::intrinsics::Variant;
/// Adds a variant projection with the given index to the place.
pub fn Variant(place: T, index: u32) -> () { unimplemented!() }

use std::intrinsics::mul_with_overflow;
/// Performs checked integer multiplication
pub fn mul_with_overflow(x: T, y: T) -> (T, bool)where T: Copy, { unimplemented!() }

use std::intrinsics::needs_drop;
/// Returns true if the actual type given as T requires drop glue; returns false if the actual type provided for T implements Copy.
pub fn needs_drop() -> boolwhere T: ?Sized, { unimplemented!() }

use std::intrinsics::non_exhaustive;
/// Checks whether this type is non-exhaustive.
pub fn non_exhaustive(_id: TypeId) -> bool { unimplemented!() }

use std::intrinsics::nontemporal_store;
/// Emits a nontemporal store, which gives a hint to the CPU that the data should not be held in cache. Except for performance, this is fully equivalent to ptr.write(val).
pub fn nontemporal_store(ptr: *mut T, val: T) -> () { unimplemented!() }

use std::intrinsics::offload;
/// Generates the LLVM body of a wrapper function to offload a kernel f.
pub fn offload( f: F, workgroup_dim: [u32; 3], thread_dim: [u32; 3], dyn_cache: u32, device_id: i32, args: T, ) -> Rwhere T: Tuple, { unimplemented!() }

use std::intrinsics::offload_get_num_devices;
/// Returns the number of offload devices available on the system.
pub fn offload_get_num_devices() -> i32 { unimplemented!() }

use std::intrinsics::offset;
/// Calculates the offset from a pointer.
pub fn offset(dst: Ptr, offset: Delta) -> Ptrwhere Ptr: BuiltinDeref, { unimplemented!() }

use std::intrinsics::offset_of;
/// The offset of a field inside a type.
pub fn offset_of(variant: u32, field: u32) -> usizewhere T: ?Sized, { unimplemented!() }

use std::intrinsics::overflow_checks;
/// Returns whether we should perform some overflow-checking at runtime. This eventually evaluates to cfg!(overflow_checks), but behaves different from cfg! when mixing crates built with different flags: if the crate has overflow checks enabled or carries the #[rustc_inherit_overflow_checks] attribute, evaluation is delayed until monomorphization (or until the call gets inlined into a crate that does not delay evaluation further); otherwise it can happen any time.
pub fn overflow_checks() -> bool { unimplemented!() }

use std::intrinsics::powf128;
/// Raises an f128 to an f128 power.
pub fn powf128(a: f128, x: f128) -> f128 { unimplemented!() }

use std::intrinsics::powf16;
/// Raises an f16 to an f16 power.
pub fn powf16(a: f16, x: f16) -> f16 { unimplemented!() }

use std::intrinsics::powf32;
/// Raises an f32 to an f32 power.
pub fn powf32(a: f32, x: f32) -> f32 { unimplemented!() }

use std::intrinsics::powf64;
/// Raises an f64 to an f64 power.
pub fn powf64(a: f64, x: f64) -> f64 { unimplemented!() }

use std::intrinsics::powif128;
/// Raises an f128 to an integer power.
pub fn powif128(a: f128, x: i32) -> f128 { unimplemented!() }

use std::intrinsics::powif16;
/// Raises an f16 to an integer power.
pub fn powif16(a: f16, x: i32) -> f16 { unimplemented!() }

use std::intrinsics::powif32;
/// Raises an f32 to an integer power.
pub fn powif32(a: f32, x: i32) -> f32 { unimplemented!() }

use std::intrinsics::powif64;
/// Raises an f64 to an integer power.
pub fn powif64(a: f64, x: i32) -> f64 { unimplemented!() }

use std::intrinsics::prefetch_read_data;
/// The prefetch intrinsic is a hint to the code generator to insert a prefetch instruction for the given address if supported; otherwise, it is a no-op. Prefetches have no effect on the behavior of the program but can change its performance characteristics.
pub fn prefetch_read_data(data: *const T) -> () { unimplemented!() }

use std::intrinsics::prefetch_read_instruction;
/// The prefetch intrinsic is a hint to the code generator to insert a prefetch instruction for the given address if supported; otherwise, it is a no-op. Prefetches have no effect on the behavior of the program but can change its performance characteristics.
pub fn prefetch_read_instruction(data: *const T) -> () { unimplemented!() }

use std::intrinsics::prefetch_write_data;
/// The prefetch intrinsic is a hint to the code generator to insert a prefetch instruction for the given address if supported; otherwise, it is a no-op. Prefetches have no effect on the behavior of the program but can change its performance characteristics.
pub fn prefetch_write_data(data: *const T) -> () { unimplemented!() }

use std::intrinsics::prefetch_write_instruction;
/// The prefetch intrinsic is a hint to the code generator to insert a prefetch instruction for the given address if supported; otherwise, it is a no-op. Prefetches have no effect on the behavior of the program but can change its performance characteristics.
pub fn prefetch_write_instruction(data: *const T) -> () { unimplemented!() }

use std::intrinsics::ptr_guaranteed_cmp;
/// See documentation of <*const T>::guaranteed_eq for details. Returns 2 if the result is unknown. Returns 1 if the pointers are guaranteed equal. Returns 0 if the pointers are guaranteed inequal.
pub fn ptr_guaranteed_cmp(ptr: *const T, other: *const T) -> u8 { unimplemented!() }

use std::intrinsics::ptr_mask;
/// Masks out bits of the pointer according to a mask.
pub fn ptr_mask(ptr: *const T, mask: usize) -> *const T { unimplemented!() }

use std::intrinsics::ptr_metadata;
/// Lowers in MIR to Rvalue::UnaryOp with UnOp::PtrMetadata.
pub fn ptr_metadata(ptr: *const P) -> Mwhere P: Pointee<Metadata = M> + ?Sized, { unimplemented!() }

use std::intrinsics::ptr_offset_from;
/// See documentation of <*const T>::offset_from for details.
pub fn ptr_offset_from(ptr: *const T, base: *const T) -> isize { unimplemented!() }

use std::intrinsics::ptr_offset_from_unsigned;
/// See documentation of <*const T>::offset_from_unsigned for details.
pub fn ptr_offset_from_unsigned( ptr: *const T, base: *const T, ) -> usize { unimplemented!() }

use std::intrinsics::raw_eq;
/// Determines whether the raw bytes of the two values are equal.
pub fn raw_eq(a: &T, b: &T) -> bool { unimplemented!() }

use std::intrinsics::read_via_copy;
/// This is an implementation detail of crate::ptr::read and should not be used anywhere else. See its comments for why this exists.
pub fn read_via_copy(ptr: *const T) -> T { unimplemented!() }

use std::intrinsics::return_address;
/// Returns the return address of the caller function (after inlining) in a best-effort manner or a null pointer if it is not supported on the current backend. Returning an accurate value is a quality-of-implementation concern, but no hard guarantees are made about the return value: formally, the intrinsic non-deterministically returns an arbitrary pointer without provenance.
pub fn return_address() -> *const () { unimplemented!() }

use std::intrinsics::rotate_left;
/// Performs rotate left.
pub fn rotate_left(x: T, shift: u32) -> Twhere T: FunnelShift, { unimplemented!() }

use std::intrinsics::rotate_right;
/// Performs rotate right.
pub fn rotate_right(x: T, shift: u32) -> Twhere T: FunnelShift, { unimplemented!() }

use std::intrinsics::round_ties_even_f128;
/// Returns the nearest integer to an f128. Rounds half-way cases to the number with an even least significant digit.
pub fn round_ties_even_f128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::round_ties_even_f16;
/// Returns the nearest integer to an f16. Rounds half-way cases to the number with an even least significant digit.
pub fn round_ties_even_f16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::round_ties_even_f32;
/// Returns the nearest integer to an f32. Rounds half-way cases to the number with an even least significant digit.
pub fn round_ties_even_f32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::round_ties_even_f64;
/// Returns the nearest integer to an f64. Rounds half-way cases to the number with an even least significant digit.
pub fn round_ties_even_f64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::roundf128;
/// Returns the nearest integer to an f128. Rounds half-way cases away from zero.
pub fn roundf128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::roundf16;
/// Returns the nearest integer to an f16. Rounds half-way cases away from zero.
pub fn roundf16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::roundf32;
/// Returns the nearest integer to an f32. Rounds half-way cases away from zero.
pub fn roundf32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::roundf64;
/// Returns the nearest integer to an f64. Rounds half-way cases away from zero.
pub fn roundf64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::rustc_peek;
/// Magic intrinsic that derives its meaning from attributes attached to the function.
pub fn rustc_peek(_: T) -> T { unimplemented!() }

use std::intrinsics::saturating_add;
/// Computes a + b, saturating at numeric bounds.
pub fn saturating_add(a: T, b: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::saturating_sub;
/// Computes a - b, saturating at numeric bounds.
pub fn saturating_sub(a: T, b: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::select_unpredictable;
/// Returns either true_val or false_val depending on condition b with a hint to the compiler that this condition is unlikely to be correctly predicted by a CPU’s branch predictor (e.g. a binary search).
pub fn select_unpredictable(b: bool, true_val: T, false_val: T) -> T { unimplemented!() }

use std::intrinsics::sve_tuple_create2;
/// Create a tuple of two vectors.
pub fn sve_tuple_create2(x0: SVec, x1: SVec) -> SVecTup { unimplemented!() }

use std::intrinsics::sve_tuple_create3;
/// Create a tuple of three vectors.
pub fn sve_tuple_create3( x0: SVec, x1: SVec, x2: SVec, ) -> SVecTup { unimplemented!() }

use std::intrinsics::sve_tuple_create4;
/// Create a tuple of four vectors.
pub fn sve_tuple_create4( x0: SVec, x1: SVec, x2: SVec, x3: SVec, ) -> SVecTup { unimplemented!() }

use std::intrinsics::sve_tuple_get;
/// Get one vector from a tuple of vectors.
pub fn sve_tuple_get( tuple: SVecTup, ) -> SVec { unimplemented!() }

use std::intrinsics::sve_tuple_set;
/// Change one vector in a tuple of vectors.
pub fn sve_tuple_set( tuple: SVecTup, x: SVec, ) -> SVecTup { unimplemented!() }

use std::intrinsics::simd_add;
/// Adds two simd vectors elementwise.
pub fn simd_add(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_and;
/// “And“s vectors elementwise.
pub fn simd_and(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_arith_offset;
/// Calculates the offset from a pointer vector elementwise, potentially wrapping.
pub fn simd_arith_offset(ptr: T, offset: U) -> T { unimplemented!() }

use std::intrinsics::simd_as;
/// Numerically casts a vector, elementwise.
pub fn simd_as(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_bitmask;
/// Truncates an integer vector to a bitmask.
pub fn simd_bitmask(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_bitreverse;
/// Reverses bits of each element.
pub fn simd_bitreverse(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_bswap;
/// Swaps bytes of each element.
pub fn simd_bswap(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_carryless_mul;
/// Compute the carry-less product.
pub fn simd_carryless_mul(a: T, b: T) -> T { unimplemented!() }

use std::intrinsics::simd_cast;
/// Numerically casts a vector, elementwise.
pub fn simd_cast(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_cast_ptr;
/// Casts a vector of pointers.
pub fn simd_cast_ptr(ptr: T) -> U { unimplemented!() }

use std::intrinsics::simd_ceil;
/// Rounds up each element to the next highest integer-valued float.
pub fn simd_ceil(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_ctlz;
/// Counts the leading zeros of each element.
pub fn simd_ctlz(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_ctpop;
/// Counts the number of ones in each element.
pub fn simd_ctpop(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_cttz;
/// Counts the trailing zeros of each element.
pub fn simd_cttz(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_div;
/// Divides lhs by rhs elementwise.
pub fn simd_div(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_eq;
/// Tests elementwise equality of two vectors.
pub fn simd_eq(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_expose_provenance;
/// Exposes a vector of pointers as a vector of addresses.
pub fn simd_expose_provenance(ptr: T) -> U { unimplemented!() }

use std::intrinsics::simd_extract;
/// Extracts an element from a vector.
pub fn simd_extract(x: T, idx: u32) -> U { unimplemented!() }

use std::intrinsics::simd_extract_dyn;
/// Extracts an element from a vector.
pub fn simd_extract_dyn(x: T, idx: u32) -> U { unimplemented!() }

use std::intrinsics::simd_fabs;
/// Returns absolute value of a vector, elementwise.
pub fn simd_fabs(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_fcos;
/// T must be a vector of floats.
pub fn simd_fcos(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_fexp;
/// T must be a vector of floats.
pub fn simd_fexp(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_fexp2;
/// T must be a vector of floats.
pub fn simd_fexp2(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_flog;
/// T must be a vector of floats.
pub fn simd_flog(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_flog10;
/// T must be a vector of floats.
pub fn simd_flog10(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_flog2;
/// T must be a vector of floats.
pub fn simd_flog2(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_floor;
/// Rounds down each element to the next lowest integer-valued float.
pub fn simd_floor(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_fma;
/// Computes (x*y) + z for each element, but without any intermediate rounding.
pub fn simd_fma(x: T, y: T, z: T) -> T { unimplemented!() }

use std::intrinsics::simd_fsin;
/// T must be a vector of floats.
pub fn simd_fsin(a: T) -> T { unimplemented!() }

use std::intrinsics::simd_fsqrt;
/// Takes the square root of each element.
pub fn simd_fsqrt(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_funnel_shl;
/// Funnel Shifts vector left elementwise, with UB on overflow.
pub fn simd_funnel_shl(a: T, b: T, shift: T) -> T { unimplemented!() }

use std::intrinsics::simd_funnel_shr;
/// Funnel Shifts vector right elementwise, with UB on overflow.
pub fn simd_funnel_shr(a: T, b: T, shift: T) -> T { unimplemented!() }

use std::intrinsics::simd_gather;
/// Reads a vector of pointers.
pub fn simd_gather(val: T, ptr: U, mask: V) -> T { unimplemented!() }

use std::intrinsics::simd_ge;
/// Tests if x is greater than or equal to y, elementwise.
pub fn simd_ge(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_gt;
/// Tests if x is greater than y, elementwise.
pub fn simd_gt(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_insert;
/// Inserts an element into a vector, returning the updated vector.
pub fn simd_insert(x: T, idx: u32, val: U) -> T { unimplemented!() }

use std::intrinsics::simd_insert_dyn;
/// Inserts an element into a vector, returning the updated vector.
pub fn simd_insert_dyn(x: T, idx: u32, val: U) -> T { unimplemented!() }

use std::intrinsics::simd_le;
/// Tests if x is less than or equal to y, elementwise.
pub fn simd_le(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_lt;
/// Tests if x is less than y, elementwise.
pub fn simd_lt(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_masked_load;
/// Reads a vector of pointers.
pub fn simd_masked_load( mask: V, ptr: U, val: T, ) -> T { unimplemented!() }

use std::intrinsics::simd_masked_store;
/// Writes to a vector of pointers.
pub fn simd_masked_store( mask: V, ptr: U, val: T, ) -> () { unimplemented!() }

use std::intrinsics::simd_maximum_number_nsz;
/// Returns the maximum of two vectors, elementwise.
pub fn simd_maximum_number_nsz(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_minimum_number_nsz;
/// Returns the minimum of two vectors, elementwise.
pub fn simd_minimum_number_nsz(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_mul;
/// Multiplies two simd vectors elementwise.
pub fn simd_mul(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_ne;
/// Tests elementwise inequality equality of two vectors.
pub fn simd_ne(x: T, y: T) -> U { unimplemented!() }

use std::intrinsics::simd_neg;
/// Negates a vector elementwise.
pub fn simd_neg(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_or;
/// “Ors” vectors elementwise.
pub fn simd_or(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_reduce_add_ordered;
/// Adds elements within a vector from left to right.
pub fn simd_reduce_add_ordered(x: T, y: U) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_add_unordered;
/// Adds elements within a vector in arbitrary order. May also be re-associated with unordered additions on the inputs/outputs.
pub fn simd_reduce_add_unordered(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_all;
/// Checks if all mask values are true.
pub fn simd_reduce_all(x: T) -> bool { unimplemented!() }

use std::intrinsics::simd_reduce_and;
/// Logical “and“s all elements together.
pub fn simd_reduce_and(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_any;
/// Checks if any mask value is true.
pub fn simd_reduce_any(x: T) -> bool { unimplemented!() }

use std::intrinsics::simd_reduce_max;
/// Returns the maximum element of a vector.
pub fn simd_reduce_max(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_min;
/// Returns the minimum element of a vector.
pub fn simd_reduce_min(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_mul_ordered;
/// Multiplies elements within a vector from left to right.
pub fn simd_reduce_mul_ordered(x: T, y: U) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_mul_unordered;
/// Multiplies elements within a vector in arbitrary order. May also be re-associated with unordered additions on the inputs/outputs.
pub fn simd_reduce_mul_unordered(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_or;
/// Logical “ors” all elements together.
pub fn simd_reduce_or(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_reduce_xor;
/// Logical “exclusive ors” all elements together.
pub fn simd_reduce_xor(x: T) -> U { unimplemented!() }

use std::intrinsics::simd_relaxed_fma;
/// Computes (x*y) + z for each element, non-deterministically executing either a fused multiply-add or two operations with rounding of the intermediate result.
pub fn simd_relaxed_fma(x: T, y: T, z: T) -> T { unimplemented!() }

use std::intrinsics::simd_rem;
/// Returns remainder of two vectors elementwise.
pub fn simd_rem(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_round;
/// Rounds each element to the closest integer-valued float. Ties are resolved by rounding away from 0.
pub fn simd_round(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_round_ties_even;
/// Rounds each element to the closest integer-valued float. Ties are resolved by rounding to the number with an even least significant digit
pub fn simd_round_ties_even(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_saturating_add;
/// Adds two simd vectors elementwise, with saturation.
pub fn simd_saturating_add(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::simd_saturating_sub;
/// Subtracts two simd vectors elementwise, with saturation.
pub fn simd_saturating_sub(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_scatter;
/// Writes to a vector of pointers.
pub fn simd_scatter(val: T, ptr: U, mask: V) -> () { unimplemented!() }

use std::intrinsics::simd_select;
/// Selects elements from a mask.
pub fn simd_select(mask: M, if_true: T, if_false: T) -> T { unimplemented!() }

use std::intrinsics::simd_select_bitmask;
/// Selects elements from a bitmask.
pub fn simd_select_bitmask(m: M, yes: T, no: T) -> T { unimplemented!() }

use std::intrinsics::simd_shl;
/// Shifts vector left elementwise, with UB on overflow.
pub fn simd_shl(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_shr;
/// Shifts vector right elementwise, with UB on overflow.
pub fn simd_shr(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_shuffle;
/// Shuffles two vectors by const indices.
pub fn simd_shuffle(x: T, y: T, idx: U) -> V { unimplemented!() }

use std::intrinsics::simd_splat;
/// Creates a vector where every lane has the provided value.
pub fn simd_splat(value: U) -> T { unimplemented!() }

use std::intrinsics::simd_sub;
/// Subtracts rhs from lhs elementwise.
pub fn simd_sub(lhs: T, rhs: T) -> T { unimplemented!() }

use std::intrinsics::simd_trunc;
/// Returns the integer part of each element as an integer-valued float. In other words, non-integer values are truncated towards zero.
pub fn simd_trunc(x: T) -> T { unimplemented!() }

use std::intrinsics::simd_with_exposed_provenance;
/// Creates a vector of pointers from a vector of addresses.
pub fn simd_with_exposed_provenance(addr: T) -> U { unimplemented!() }

use std::intrinsics::simd_xor;
/// “Exclusive ors” vectors elementwise.
pub fn simd_xor(x: T, y: T) -> T { unimplemented!() }

use std::intrinsics::sin;
/// Returns the sine of a floating-point value.
pub fn sin(x: T) -> Twhere T: Dispatch, { unimplemented!() }

use std::intrinsics::size_of;
/// The size of a type in bytes.
pub fn size_of() -> usize { unimplemented!() }

use std::intrinsics::size_of_type_id;
/// Gets the size of the type represented by this TypeId.
pub fn size_of_type_id(_id: TypeId) -> Option<usize> { unimplemented!() }

use std::intrinsics::size_of_val;
/// The size of the referenced value in bytes.
pub fn size_of_val(ptr: *const T) -> usizewhere T: ?Sized, { unimplemented!() }

use std::intrinsics::slice_get_unchecked;
/// Projects to the index-th element of slice_ptr, as the same kind of pointer as the slice was provided – so &mut [T] → &mut T, &[T] → &T, *mut [T] → *mut T, or *const [T] → *const T – without a bounds check.
pub fn slice_get_unchecked( slice_ptr: SlicePtr, index: usize, ) -> ItemPtrwhere ItemPtr: ChangePointee<[T], Pointee = T, Output = SlicePtr>, { unimplemented!() }

use std::intrinsics::sqrtf128;
/// Returns the square root of an f128
pub fn sqrtf128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::sqrtf16;
/// Returns the square root of an f16
pub fn sqrtf16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::sqrtf32;
/// Returns the square root of an f32
pub fn sqrtf32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::sqrtf64;
/// Returns the square root of an f64
pub fn sqrtf64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::sub_with_overflow;
/// Performs checked integer subtraction
pub fn sub_with_overflow(x: T, y: T) -> (T, bool)where T: Copy, { unimplemented!() }

use std::intrinsics::three_way_compare;
/// Does a three-way comparison between the two arguments, which must be of character or integer (signed or unsigned) type.
pub fn three_way_compare(lhs: T, rhss: T) -> Orderingwhere T: Copy, { unimplemented!() }

use std::intrinsics::transmute;
/// import this function via the mem module instead
pub fn transmute(src: Src) -> Dst { unimplemented!() }

use std::intrinsics::transmute_unchecked;
/// Like transmute, but even less checked at compile-time: rather than giving an error for size_of::<Src>() != size_of::<Dst>(), it’s Undefined Behavior at runtime.
pub fn transmute_unchecked(src: Src) -> Dst { unimplemented!() }

use std::intrinsics::truncf128;
/// Returns the integer part of an f128.
pub fn truncf128(x: f128) -> f128 { unimplemented!() }

use std::intrinsics::truncf16;
/// Returns the integer part of an f16.
pub fn truncf16(x: f16) -> f16 { unimplemented!() }

use std::intrinsics::truncf32;
/// Returns the integer part of an f32.
pub fn truncf32(x: f32) -> f32 { unimplemented!() }

use std::intrinsics::truncf64;
/// Returns the integer part of an f64.
pub fn truncf64(x: f64) -> f64 { unimplemented!() }

use std::intrinsics::type_id;
/// Gets an identifier which is globally unique to the specified type. This function will return the same value for a type regardless of whichever crate it is invoked in.
pub fn type_id() -> TypeIdwhere T: ?Sized, { unimplemented!() }

use std::intrinsics::type_id_array_len;
/// Gets the length of the array represented by this TypeId.
pub fn type_id_array_len(_id: TypeId) -> usize { unimplemented!() }

use std::intrinsics::type_id_element_ty;
/// Gets the type of each element of the array or slice represented by this TypeId.
pub fn type_id_element_ty(_id: TypeId) -> Option<TypeId> { unimplemented!() }

use std::intrinsics::type_id_eq;
/// Tests (at compile-time) if two crate::any::TypeId instances identify the same type. This is necessary because at const-eval time the actual discriminating data is opaque and cannot be inspected directly.
pub fn type_id_eq(a: TypeId, b: TypeId) -> bool { unimplemented!() }

use std::intrinsics::type_id_field_representing_type;
/// Gets the FieldRepresentingType’s TypeId at the given index of the type represented by this TypeId.
pub fn type_id_field_representing_type( _id: TypeId, _variant_index: usize, _field_index: usize, ) -> TypeId { unimplemented!() }

use std::intrinsics::type_id_fields;
/// Gets the number of fields at the given variant_index represented by this TypeId.
pub fn type_id_fields(_id: TypeId, _variant_index: usize) -> usize { unimplemented!() }

use std::intrinsics::type_id_function_ptr;
/// Given a TypeId that represents a function pointer returns an core::mem::type_info::FnPtr. When called on something else this returns None.
pub fn type_id_function_ptr(_type_id: TypeId) -> Option<FnPtr> { unimplemented!() }

use std::intrinsics::type_id_generics;
/// Returns the list of generic args on this type. Only meaningful for Adts, closures, … Everything else returns an empty slice.
pub fn type_id_generics(_id: TypeId) -> &'static [Generic] { unimplemented!() }

use std::intrinsics::type_id_is_signed;
/// Returns whether the type represented by this TypeId is a signed integer.
pub fn type_id_is_signed(_id: TypeId) -> bool { unimplemented!() }

use std::intrinsics::type_id_points_mutably;
/// Given a TypeId that represents a pointer returns whether that pointer is mutable. When called on anything else this returns false.
pub fn type_id_points_mutably(_id: TypeId) -> bool { unimplemented!() }

use std::intrinsics::type_id_points_to;
/// Given a TypeId that represents a pointer this returns the TypeId which that pointer points to. When called on anything else this returns None.
pub fn type_id_points_to(_id: TypeId) -> Option<TypeId> { unimplemented!() }

use std::intrinsics::type_id_variants;
/// Gets the number of variants of the type represented by this TypeId.
pub fn type_id_variants(_id: TypeId) -> usize { unimplemented!() }

use std::intrinsics::type_id_vtable;
/// Check if a type represented by a TypeId implements a trait represented by a TypeId. It can only be called at compile time, the backends do not implement it. If it implements the trait the dyn metadata gets returned for vtable access.
pub fn type_id_vtable( _id: TypeId, _trait: TypeId, ) -> Option<DynMetadata<*const ()>> { unimplemented!() }

use std::intrinsics::type_name;
/// Gets a static string slice containing the name of a type.
pub fn type_name() -> &'static strwhere T: ?Sized, { unimplemented!() }

use std::intrinsics::type_of;
/// Compute the type information of a concrete type. It can only be called at compile time, the backends do not implement it.
pub fn type_of(_id: TypeId) -> Type { unimplemented!() }

use std::intrinsics::typed_swap_nonoverlapping;
/// Non-overlapping typed swap of a single value.
pub fn typed_swap_nonoverlapping(x: *mut T, y: *mut T) -> () { unimplemented!() }

use std::intrinsics::ub_checks;
/// Returns whether we should perform some UB-checking at runtime. This eventually evaluates to cfg!(ub_checks), but behaves different from cfg! when mixing crates built with different flags: if the crate has UB checks enabled or carries the #[rustc_preserve_ub_checks] attribute, evaluation is delayed until monomorphization (or until the call gets inlined into a crate that does not delay evaluation further); otherwise it can happen any time.
pub fn ub_checks() -> bool { unimplemented!() }

use std::intrinsics::unaligned_volatile_load;
/// Performs a volatile load from the src pointer The pointer is not required to be aligned.
pub fn unaligned_volatile_load(src: *const T) -> T { unimplemented!() }

use std::intrinsics::unaligned_volatile_store;
/// Performs a volatile store to the dst pointer. The pointer is not required to be aligned.
pub fn unaligned_volatile_store(dst: *mut T, val: T) -> () { unimplemented!() }

use std::intrinsics::unchecked_add;
/// Returns the result of an unchecked addition, resulting in undefined behavior when x + y > T::MAX or x + y < T::MIN.
pub fn unchecked_add(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::unchecked_div;
/// Performs an unchecked division, resulting in undefined behavior where y == 0 or x == T::MIN && y == -1
pub fn unchecked_div(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::unchecked_funnel_shl;
/// Funnel Shift left.
pub fn unchecked_funnel_shl(a: T, b: T, shift: u32) -> Twhere T: FunnelShift, { unimplemented!() }

use std::intrinsics::unchecked_funnel_shr;
/// Funnel Shift right.
pub fn unchecked_funnel_shr(a: T, b: T, shift: u32) -> Twhere T: FunnelShift, { unimplemented!() }

use std::intrinsics::unchecked_mul;
/// Returns the result of an unchecked multiplication, resulting in undefined behavior when x * y > T::MAX or x * y < T::MIN.
pub fn unchecked_mul(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::unchecked_rem;
/// Returns the remainder of an unchecked division, resulting in undefined behavior when y == 0 or x == T::MIN && y == -1
pub fn unchecked_rem(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::unchecked_shl;
/// Performs an unchecked left shift, resulting in undefined behavior when y < 0 or y >= N, where N is the width of T in bits.
pub fn unchecked_shl(x: T, y: U) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::unchecked_shr;
/// Performs an unchecked right shift, resulting in undefined behavior when y < 0 or y >= N, where N is the width of T in bits.
pub fn unchecked_shr(x: T, y: U) -> Twhere T: Copy, U: Copy, { unimplemented!() }

use std::intrinsics::unchecked_sub;
/// Returns the result of an unchecked subtraction, resulting in undefined behavior when x - y > T::MAX or x - y < T::MIN.
pub fn unchecked_sub(x: T, y: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::unlikely;
/// Hints to the compiler that branch condition is likely to be false. Returns the value passed to it.
pub fn unlikely(b: bool) -> bool { unimplemented!() }

use std::intrinsics::unreachable;
/// Informs the optimizer that this point in the code is not reachable, enabling further optimizations.
pub fn unreachable() -> ! { unimplemented!() }

use std::intrinsics::va_arg;
/// Loads an argument of type T from the va_list ap and increment the argument ap points to.
pub fn va_arg(ap: &mut VaList<'_>) -> Twhere T: VaArgSafe, { unimplemented!() }

use std::intrinsics::va_copy;
/// Duplicates a variable argument list. The returned list is initially at the same position as the one in src, but can be advanced independently.
pub fn va_copy(src: &VaList<'f>) -> VaList<'f> { unimplemented!() }

use std::intrinsics::va_end;
/// Destroy the variable argument list ap after initialization with va_start (part of the desugaring of ...) or va_copy.
pub fn va_end(ap: &mut VaList<'_>) -> () { unimplemented!() }

use std::intrinsics::variant_count;
/// Returns the number of variants of the type T cast to a usize; if T has no variants, returns 0. Uninhabited variants will be counted.
pub fn variant_count() -> usize { unimplemented!() }

use std::intrinsics::variant_name;
/// Gets the name of the variant represented by the base TypeId and variant_idx.
pub fn variant_name(_base: TypeId, _variant_index: usize) -> &'static str { unimplemented!() }

use std::intrinsics::variant_non_exhaustive;
/// Returns true when the variant represented by the base TypeId and variant_idx is non exhaustive.
pub fn variant_non_exhaustive(base: TypeId, variant: usize) -> bool { unimplemented!() }

use std::intrinsics::volatile_copy_memory;
/// Equivalent to the appropriate llvm.memmove.p0i8.0i8.* intrinsic, with a size of count * size_of::<T>() and an alignment of align_of::<T>().
pub fn volatile_copy_memory(dst: *mut T, src: *const T, count: usize) -> () { unimplemented!() }

use std::intrinsics::volatile_copy_nonoverlapping_memory;
/// Equivalent to the appropriate llvm.memcpy.p0i8.0i8.* intrinsic, with a size of count * size_of::<T>() and an alignment of align_of::<T>().
pub fn volatile_copy_nonoverlapping_memory( dst: *mut T, src: *const T, count: usize, ) -> () { unimplemented!() }

use std::intrinsics::volatile_load;
/// Performs a volatile load from the src pointer.
pub fn volatile_load(src: *const T) -> T { unimplemented!() }

use std::intrinsics::volatile_set_memory;
/// Equivalent to the appropriate llvm.memset.p0i8.* intrinsic, with a size of count * size_of::<T>() and an alignment of align_of::<T>().
pub fn volatile_set_memory(dst: *mut T, val: u8, count: usize) -> () { unimplemented!() }

use std::intrinsics::volatile_store;
/// Performs a volatile store to the dst pointer.
pub fn volatile_store(dst: *mut T, val: T) -> () { unimplemented!() }

use std::intrinsics::vtable_align;
/// The intrinsic will return the alignment stored in that vtable.
pub fn vtable_align(ptr: *const ()) -> usize { unimplemented!() }

use std::intrinsics::vtable_size;
/// The intrinsic will return the size stored in that vtable.
pub fn vtable_size(ptr: *const ()) -> usize { unimplemented!() }

use std::intrinsics::wrapping_add;
/// Wrapping (modular) addition. Computes a + b, wrapping around at the boundary of the type.
pub fn wrapping_add(a: T, b: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::wrapping_mul;
/// Wrapping (modular) multiplication. Computes a * b, wrapping around at the boundary of the type.
pub fn wrapping_mul(a: T, b: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::wrapping_sub;
/// Wrapping (modular) subtraction. Computes a - b, wrapping around at the boundary of the type.
pub fn wrapping_sub(a: T, b: T) -> Twhere T: Copy, { unimplemented!() }

use std::intrinsics::write_bytes;
/// import this function via the ptr module instead
pub fn write_bytes(dst: *mut T, val: u8, count: usize) -> () { unimplemented!() }

use std::intrinsics::write_via_move;
/// This is an implementation detail of crate::ptr::write and should not be used anywhere else. See its comments for why this exists.
pub fn write_via_move(ptr: *mut T, value: T) -> () { unimplemented!() }
