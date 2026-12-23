use std::future::AsyncDrop;

/// Async version of Drop trait.
impl AsyncDrop {

  /// Executes the async destructor for this type.
  pub fn drop(self: Pin<&mut Self>) -> () { unimplemented!() }

}
