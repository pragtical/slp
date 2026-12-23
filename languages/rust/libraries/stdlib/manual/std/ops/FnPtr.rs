use std::ops::FnPtr;

/// A common trait implemented by all function pointers.
impl FnPtr {

  /// Returns the address of the function pointer.
  pub fn addr(self) -> usize { unimplemented!() }

  /// Returns the function pointer as a NonNull<Code>.
  pub fn as_ptr(self) -> NonNull<Code> { unimplemented!() }

  /// Constructs a function pointer from a NonNull pointer.
  pub fn from_ptr(ptr: NonNull<Code>) -> Self { unimplemented!() }

}
