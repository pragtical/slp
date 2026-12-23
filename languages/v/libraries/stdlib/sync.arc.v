// Use `import sync.arc` for arc support. The module provides `new`, `new_atomic`, `ptr_eq` and `Arc`.
module arc

  // clone creates another owner of the same allocation.
  pub fn (s Arc) clone() Arc[T]

  // downgrade creates a weak reference to the allocation shared by `a`.
  pub fn (s Arc) downgrade() Weak[T]

  // drop releases one strong reference and destroys `T` after the last release.
  pub fn (s Arc) drop()

  // get returns a shared borrow of the value stored in this Arc.
  pub fn (s Arc) get() &'a T

  // get returns a shared borrow of the value stored in this Arc.
  pub fn (s Arc) get() &T

  // strong_count returns the number of strong references to this allocation.
  // The count can change immediately when other threads clone or drop the Arc.
  pub fn (s Arc) strong_count() u64

  // add adds delta and returns the previous value.
  pub fn (s Atomic) add(delta T) T

  // clone creates another owner of the same atomic value.
  pub fn (s Atomic) clone() Atomic[T]

  // compare_and_swap sets next when the current value equals expected.
  pub fn (s Atomic) compare_and_swap(expected T, next T) bool

  // drop releases this reference to the atomic value.
  pub fn (s Atomic) drop()

  // load reads the current value atomically.
  pub fn (s Atomic) load() T

  // store replaces the current value atomically.
  pub fn (s Atomic) store(next T)

  // sub subtracts delta and returns the previous value.
  pub fn (s Atomic) sub(delta T) T

  // swap sets next and returns the previous value.
  pub fn (s Atomic) swap(next T) T

  // clone creates another weak reference to the same allocation.
  pub fn (s Weak) clone() Weak[T]

  // drop releases one weak reference and reclaims the allocation when it is the last reference.
  pub fn (s Weak) drop()

  // upgrade acquires a strong reference if the value still has a strong owner.
  pub fn (s Weak) upgrade() ?Arc[T]

  // new moves `value` into a new atomically reference-counted allocation.
  pub fn new(value T) Arc[T]

  // new_atomic creates an owner of an atomic value initialized to value.
  pub fn new_atomic(value T) Atomic[T]

  // ptr_eq reports whether two Arc values point to the same allocation.
  pub fn ptr_eq(a &Arc[T], b &Arc[T]) bool

  // Arc provides shared ownership of a heap-allocated value of type `T`.
  // Cloning an Arc increments its atomic strong count instead of cloning `T`.
  pub struct Arc {
  }

  // Atomic is an owner of an atomic value shared with its clones.
  pub struct Atomic {
  }

  // Weak refers to an Arc allocation without keeping its value alive.
  // Use `upgrade` to acquire a strong owner while the value is alive.
  pub struct Weak {
  }
