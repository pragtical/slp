// The files in this directory implement the `closure` feature of the V language, which is called internally by the V compiler.
module closure

  // refer to https://godbolt.org/z/r7P3EYv6c for a complete assembly
  //
  // NOTE: Keep the first branch as the longest byte sequence. In translated/bootstrap C mode
  // (`vc/v.c`), V emits a fixed C array whose size is inferred from the first branch.
  // The final `big_endian` branch maps to ppc64 here, since the supported big-endian
  // closure targets handled above are s390x and sparc64.
  // vfmt off
  pub const closure_thunk

  // dispose releases all tracked closure callbacks and invalidates this lifetime.
  pub fn (s Lifetime) dispose() !

  // frame runs work while tracking closure callbacks created by that work in this lifetime.
  // The work callback itself is borrowed; only closures allocated while the frame is active
  // are owned by the lifetime and later released by reclaim or dispose.
  pub fn (s Lifetime) frame(work fn ()) !

  // reclaim releases tracked closure callbacks from old frames while retaining the newest retain frames.
  pub fn (s Lifetime) reclaim(retain int) !

  // reclaim_all releases all tracked closure callbacks owned by this lifetime.
  pub fn (s Lifetime) reclaim_all() !

  // suspend runs work without tracking closure callbacks in the active frame of this lifetime.
  // The work callback is borrowed and is not owned or released by the lifetime.
  pub fn (s Lifetime) suspend(work fn ()) !

  // untracked runs work without tracking closure callbacks in this lifetime.
  // The work callback is borrowed and is not owned or released by the lifetime.
  pub fn (s Lifetime) untracked(work fn ()) !

  // lifetime_state_allocs writes the number of allocated closure lifetime bookkeeping states to out.
  pub fn lifetime_state_allocs(out &u64)

  // new_lifetime creates a lifetime object for tracking closure callbacks created inside frames.
  pub fn new_lifetime() Lifetime

  // Lifetime owns a set of tracked closure callbacks that can be reclaimed together.
  pub struct Lifetime {
  }
