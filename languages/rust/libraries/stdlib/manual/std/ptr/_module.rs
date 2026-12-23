use std::ptr::addr_eq;
/// Compares the addresses of the two pointers for equality, ignoring any metadata in fat pointers.
pub fn addr_eq(p: *const T, q: *const U) -> boolwhere T: ?Sized, U: ?Sized, { unimplemented!() }

use std::ptr::copy;
/// Copies count * size_of::<T>() bytes from src to dst. The source and destination may overlap.
pub fn copy(src: *const T, dst: *mut T, count: usize) -> () { unimplemented!() }

use std::ptr::copy_nonoverlapping;
/// Copies count * size_of::<T>() bytes from src to dst. The source and destination must not overlap.
pub fn copy_nonoverlapping( src: *const T, dst: *mut T, count: usize, ) -> () { unimplemented!() }

use std::ptr::dangling;
/// Creates a new pointer that is dangling, but non-null and well-aligned.
pub fn dangling() -> *const T { unimplemented!() }

use std::ptr::dangling_mut;
/// Creates a new pointer that is dangling, but non-null and well-aligned.
pub fn dangling_mut() -> *mut T { unimplemented!() }

use std::ptr::drop_in_place;
/// Executes the destructor (if any) of the pointed-to value.
pub fn drop_in_place(to_drop: *mut T) -> () { unimplemented!() }

use std::ptr::eq;
/// Compares raw pointers for equality.
pub fn eq(a: *const T, b: *const T) -> boolwhere T: ?Sized, { unimplemented!() }

use std::ptr::fn_addr_eq;
/// Compares the addresses of the two function pointers for equality.
pub fn fn_addr_eq(f: T, g: U) -> boolwhere T: FnPtr, U: FnPtr, { unimplemented!() }

use std::ptr::from_mut;
/// Converts a mutable reference to a raw pointer.
pub fn from_mut(r: &mut T) -> *mut Twhere T: ?Sized, { unimplemented!() }

use std::ptr::from_raw_parts;
/// Forms a (possibly-wide) raw pointer from a data pointer and metadata.
pub fn from_raw_parts( data_pointer: *const impl Thin, metadata: <T as Pointee>::Metadata, ) -> *const Twhere T: ?Sized, { unimplemented!() }

use std::ptr::from_raw_parts_mut;
/// Performs the same functionality as from_raw_parts, except that a raw *mut pointer is returned, as opposed to a raw *const pointer.
pub fn from_raw_parts_mut( data_pointer: *mut impl Thin, metadata: <T as Pointee>::Metadata, ) -> *mut Twhere T: ?Sized, { unimplemented!() }

use std::ptr::from_ref;
/// Converts a reference to a raw pointer.
pub fn from_ref(r: &T) -> *const Twhere T: ?Sized, { unimplemented!() }

use std::ptr::hash;
/// Hash a raw pointer.
pub fn hash(hashee: *const T, into: &mut S) -> () { unimplemented!() }

use std::ptr::metadata;
/// Extracts the metadata component of a pointer.
pub fn metadata(ptr: *const T) -> <T as Pointee>::Metadatawhere T: ?Sized, { unimplemented!() }

use std::ptr::null;
/// Creates a null raw pointer.
pub fn null() -> *const Twhere T: Thin + ?Sized, { unimplemented!() }

use std::ptr::null_mut;
/// Creates a null mutable raw pointer.
pub fn null_mut() -> *mut Twhere T: Thin + ?Sized, { unimplemented!() }

use std::ptr::read;
/// Reads the value from src without moving it. This leaves the memory in src unchanged.
pub fn read(src: *const T) -> T { unimplemented!() }

use std::ptr::read_unaligned;
/// Reads the value from src without moving it. This leaves the memory in src unchanged.
pub fn read_unaligned(src: *const T) -> T { unimplemented!() }

use std::ptr::read_volatile;
/// Performs a volatile read of the value from src without moving it.
pub fn read_volatile(src: *const T) -> T { unimplemented!() }

use std::ptr::replace;
/// Moves src into the pointed dst, returning the previous dst value.
pub fn replace(dst: *mut T, src: T) -> T { unimplemented!() }

use std::ptr::slice_from_raw_parts;
/// Forms a raw slice from a pointer and a length.
pub fn slice_from_raw_parts(data: *const T, len: usize) -> *const [T] { unimplemented!() }

use std::ptr::slice_from_raw_parts_mut;
/// Forms a raw mutable slice from a pointer and a length.
pub fn slice_from_raw_parts_mut(data: *mut T, len: usize) -> *mut [T] { unimplemented!() }

use std::ptr::swap;
/// Swaps the values at two mutable locations of the same type, without deinitializing either.
pub fn swap(x: *mut T, y: *mut T) -> () { unimplemented!() }

use std::ptr::swap_nonoverlapping;
/// Swaps count * size_of::<T>() bytes between the two regions of memory beginning at x and y. The two regions must not overlap.
pub fn swap_nonoverlapping(x: *mut T, y: *mut T, count: usize) -> () { unimplemented!() }

use std::ptr::with_exposed_provenance;
/// Converts an address back to a pointer, picking up some previously ‘exposed’ provenance.
pub fn with_exposed_provenance(addr: usize) -> *const T { unimplemented!() }

use std::ptr::with_exposed_provenance_mut;
/// Converts an address back to a mutable pointer, picking up some previously ‘exposed’ provenance.
pub fn with_exposed_provenance_mut(addr: usize) -> *mut T { unimplemented!() }

use std::ptr::without_provenance;
/// Creates a pointer with the given address and no provenance.
pub fn without_provenance(addr: usize) -> *const T { unimplemented!() }

use std::ptr::without_provenance_mut;
/// Creates a pointer with the given address and no provenance.
pub fn without_provenance_mut(addr: usize) -> *mut T { unimplemented!() }

use std::ptr::write;
/// Overwrites a memory location with the given value without reading or dropping the old value.
pub fn write(dst: *mut T, src: T) -> () { unimplemented!() }

use std::ptr::write_bytes;
/// Sets count * size_of::<T>() bytes of memory starting at dst to val.
pub fn write_bytes(dst: *mut T, val: u8, count: usize) -> () { unimplemented!() }

use std::ptr::write_unaligned;
/// Overwrites a memory location with the given value without reading or dropping the old value.
pub fn write_unaligned(dst: *mut T, src: T) -> () { unimplemented!() }

use std::ptr::write_volatile;
/// Performs a volatile write of a memory location with the given value without reading or dropping the old value.
pub fn write_volatile(dst: *mut T, src: T) -> () { unimplemented!() }
