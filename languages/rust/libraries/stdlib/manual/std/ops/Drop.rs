use std::ops::Drop;

/// Custom code within the destructor.
impl Drop {

  /// Executes the destructor for this type.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Execute the destructor for this type, but different to Drop::drop, it requires self to be pinned.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

}
