use std::alloc::alloc;
/// Allocates memory with the global allocator.
pub fn alloc(layout: Layout) -> *mut u8 { unimplemented!() }

use std::alloc::alloc_zeroed;
/// Allocates zero-initialized memory with the global allocator.
pub fn alloc_zeroed(layout: Layout) -> *mut u8 { unimplemented!() }

use std::alloc::dealloc;
/// Deallocates memory with the global allocator.
pub fn dealloc(ptr: *mut u8, layout: Layout) -> () { unimplemented!() }

use std::alloc::handle_alloc_error;
/// Signals a memory allocation error.
pub fn handle_alloc_error(layout: Layout) -> ! { unimplemented!() }

use std::alloc::realloc;
/// Reallocates memory with the global allocator.
pub fn realloc(ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 { unimplemented!() }

use std::alloc::set_alloc_error_hook;
/// Registers a custom allocation error hook, replacing any that was previously registered.
pub fn set_alloc_error_hook(hook: fn(Layout)) -> () { unimplemented!() }

use std::alloc::take_alloc_error_hook;
/// Unregisters the current allocation error hook, returning it.
pub fn take_alloc_error_hook() -> fn(Layout) { unimplemented!() }
