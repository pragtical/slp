// Use `import sync.stdatomic` for stdatomic support. The module provides `add_i64`, `add_u64`, `atomic_value` and `compare_and_swap_u64`.
module stdatomic
  // C constant used by `sync.stdatomic`. Refer to the named constant so the value follows the selected target.
  pub const C

  // add adds the atomic value with `delta` and returns the previous value
  pub fn (s AtomicVal) add(delta T) T

  // compare_and_swap executes the compare-and-swap(CAS) operation
  // if atomic value == `expected`, then it will be set to `new`, and return true
  // else return false, and the atomic value remains unchanged
  pub fn (s AtomicVal) compare_and_swap(expected T, new T) bool

  // load returns current value of the atomic value
  pub fn (s AtomicVal) load() T

  // store updates the atomic value with `val`
  pub fn (s AtomicVal) store(val T)

  // sub subtracts the atomic value with `delta` and returns the previous value
  pub fn (s AtomicVal) sub(delta T) T

  // swap sets the `new` value and returns the previous value
  pub fn (s AtomicVal) swap(new T) T

  // add_i64 adds provided delta as an atomic operation
  pub fn add_i64(ptr &i64, delta int) i64

  // add_u64 adds provided delta as an atomic operation
  pub fn add_u64(ptr &u64, delta int) u64

  // atomic_value initializes an atomic value for storage inside another owner.
  pub fn atomic_value(val T) AtomicVal[T]

  // compare_and_swap_u64 stores `new` if the atomic value equals `expected`.
  // It reports whether the exchange succeeded.
  pub fn compare_and_swap_u64(ptr &u64, expected u64, new u64) bool

  // fetch_add_u64 atomically adds `delta` and returns the previous value.
  pub fn fetch_add_u64(ptr &u64, delta u64) u64

  // fetch_sub_u64 atomically subtracts `delta` and returns the previous value.
  pub fn fetch_sub_u64(ptr &u64, delta u64) u64

  // atomicall get a value
  pub fn load_i64(ptr &i64) i64

  // atomicall get a value
  pub fn load_u64(ptr &u64) u64

  // new_atomic creates a new atomic value of `T` type.
  pub fn new_atomic(val T) &AtomicVal[T]

  // atomicall set a value
  pub fn store_i64(ptr &i64, val i64)

  // atomic store/load operations have to be used when there might be another concurrent access
  // atomicall set a value
  pub fn store_u64(ptr &u64, val u64)

  // sub_i64 subtracts provided delta as an atomic operation
  pub fn sub_i64(ptr &i64, delta int) i64

  // sub_u64 subtracts provided delta as an atomic operation
  pub fn sub_u64(ptr &u64, delta int) u64
  // Represents atomic value in `sync.stdatomic`. Returned by `stdatomic.atomic_value()` and `stdatomic.new_atomic()`.
  pub struct AtomicVal {
  }
