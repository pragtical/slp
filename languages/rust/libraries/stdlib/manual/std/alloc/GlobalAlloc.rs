use std::alloc::GlobalAlloc;

/// A memory allocator that can be registered as the standard library’s default through the #[global_allocator] attribute.
impl GlobalAlloc {

  /// Allocates memory as described by the given layout.
  pub fn alloc(&self, layout: Layout) -> *mut u8 { unimplemented!() }

  /// Behaves like alloc, but also ensures that the contents are set to zero before being returned.
  pub fn alloc_zeroed(&self, layout: Layout) -> *mut u8 { unimplemented!() }

  /// Deallocates the block of memory at the given ptr pointer with the given layout.
  pub fn dealloc(&self, ptr: *mut u8, layout: Layout) -> () { unimplemented!() }

  /// Shrinks or grows a block of memory to the given new_size in bytes. The block is described by the given ptr pointer and layout.
  pub fn realloc( &self, ptr: *mut u8, layout: Layout, new_size: usize, ) -> *mut u8 { unimplemented!() }

}
