// `arena` provides scoped, per-thread arena allocators. While an arena is pushed on a thread, every allocation that V code on that thread makes through V's allocation functions comes from the arena: strings, arrays, maps, string builders, `&T{}` values, including the ones made inside other vlib modules. The memory is released in bulk by `reset()` or `free()`.
module arena

  // capacity returns the number of bytes in the chunks that `a` holds.
  pub fn (s Arena) capacity() int

  // free releases `a` and all memory allocated in it. It panics, when `a` is
  // still pushed. Using `a` after `free` panics, while calling `free` again does
  // nothing.
  pub fn (s Arena) free()

  // is_current reports whether `a` is the innermost active arena of the current
  // thread, i.e. whether it serves the allocations of the thread right now.
  pub fn (s Arena) is_current() bool

  // owns reports whether `ptr` points into memory allocated in `a`.
  pub fn (s Arena) owns(ptr voidptr) bool

  // pop restores the allocator that was active before `a` was pushed. It panics,
  // when `a` is not the innermost active arena of the current thread. Memory
  // allocated in `a` stays valid until `a.reset()` or `a.free()`; use `.clone()`
  // after `pop` to copy a value out of the arena.
  pub fn (s Arena) pop()

  // push makes `a` the allocator of the current thread, until the matching
  // `pop`. Pushes nest: the arena pushed last serves the allocations. An arena
  // can be pushed on only one thread at a time. Spawned threads start without
  // an active arena.
  pub fn (s Arena) push()

  // reset releases all memory allocated in `a`, so that the arena can be reused.
  // It keeps one chunk, so an arena that is reset in a loop stops allocating once
  // it has grown to the size the loop needs. It panics, when `a` is still pushed.
  pub fn (s Arena) reset()

  // used returns the number of bytes allocated in `a` since it was created or
  // last reset.
  pub fn (s Arena) used() int

  // active reports whether the current thread allocates from an arena.
  pub fn active() bool

  // new creates an arena. It does not allocate any arena memory before its
  // first use. Release it with `free` when it is no longer needed.
  pub fn new(config Config) Arena

  // Arena is a scoped, per-thread bump allocator. While it is pushed on a
  // thread, every allocation that V code on that thread makes through V's
  // allocation functions (strings, arrays, maps, string builders, `&T{}`, ...)
  // comes from the arena. Its memory is released in bulk by `reset` or `free`.
  // An Arena is a handle: do not use a copy of it after the original was freed.
  pub struct Arena {
  }

  // Config holds the options for `new`.
  pub struct Config {
  pub:

    // chunk_size is the size of the first chunk in bytes. Later chunks double
    // in size, up to 4MB (or `chunk_size`, when it is bigger).
    chunk_size int
  }
