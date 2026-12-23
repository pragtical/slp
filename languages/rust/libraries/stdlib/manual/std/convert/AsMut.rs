use std::convert::AsMut;

/// Used to do a cheap mutable-to-mutable reference conversion.
impl AsMut {

  /// Converts this type into a mutable reference of the (usually inferred) input type.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

}
