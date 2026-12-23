use std::mem::TransmuteFrom;

/// Marks that Src is transmutable into Self.
impl TransmuteFrom {

  /// Transmutes a Src value into a Self.
  pub fn transmute(src: Src) -> Selfwhere Src: Sized, Self: Sized, { unimplemented!() }

}
