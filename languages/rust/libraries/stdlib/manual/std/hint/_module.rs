use std::hint::assert_unchecked;
/// Makes a soundness promise to the compiler that cond holds.
pub fn assert_unchecked(cond: bool) -> () { unimplemented!() }

use std::hint::black_box;
/// An identity function that hints to the compiler to be maximally pessimistic about what black_box could do.
pub fn black_box(dummy: T) -> T { unimplemented!() }

use std::hint::cold_path;
/// Hints to the compiler that given path is cold, i.e., unlikely to be taken. The compiler may choose to optimize paths that are not cold at the expense of paths that are cold.
pub fn cold_path() -> () { unimplemented!() }

use std::hint::likely;
/// Hints to the compiler that a branch condition is likely to be true. Returns the value passed to it.
pub fn likely(b: bool) -> bool { unimplemented!() }

use std::hint::must_use;
/// An identity function that causes an unused_must_use warning to be triggered if the given value is not used (returned, stored in a variable, etc) by the caller.
pub fn must_use(value: T) -> T { unimplemented!() }

use std::hint::prefetch_read;
/// Prefetch the cache line containing ptr for a future read.
pub fn prefetch_read(ptr: *const T, locality: Locality) -> () { unimplemented!() }

use std::hint::prefetch_read_instruction;
/// Prefetch the cache line containing ptr into the instruction cache for a future read.
pub fn prefetch_read_instruction(ptr: *const T, locality: Locality) -> () { unimplemented!() }

use std::hint::prefetch_read_non_temporal;
/// Prefetch the cache line containing ptr for a single future read, but attempt to avoid polluting the cache.
pub fn prefetch_read_non_temporal(ptr: *const T, locality: Locality) -> () { unimplemented!() }

use std::hint::prefetch_write;
/// Prefetch the cache line containing ptr for a future write.
pub fn prefetch_write(ptr: *mut T, locality: Locality) -> () { unimplemented!() }

use std::hint::prefetch_write_non_temporal;
/// Prefetch the cache line containing ptr for a single future write, but attempt to avoid polluting the cache.
pub fn prefetch_write_non_temporal(ptr: *const T, locality: Locality) -> () { unimplemented!() }

use std::hint::select_unpredictable;
/// Returns either true_val or false_val depending on the value of condition, with a hint to the compiler that condition is unlikely to be correctly predicted by a CPU’s branch predictor.
pub fn select_unpredictable(condition: bool, true_val: T, false_val: T) -> T { unimplemented!() }

use std::hint::spin_loop;
/// Emits a machine instruction to signal the processor that it is running in a busy-wait spin-loop (“spin lock”).
pub fn spin_loop() -> () { unimplemented!() }

use std::hint::unlikely;
/// Hints to the compiler that a branch condition is unlikely to be true. Returns the value passed to it.
pub fn unlikely(b: bool) -> bool { unimplemented!() }

use std::hint::unreachable_unchecked;
/// Informs the compiler that the site which is calling this function is not reachable, possibly enabling further optimizations.
pub fn unreachable_unchecked() -> ! { unimplemented!() }
