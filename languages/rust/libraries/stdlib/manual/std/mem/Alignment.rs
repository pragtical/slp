use std::mem::Alignment;

/// A type storing a usize which is a power of two, and thus represents a possible alignment in the Rust abstract machine.
impl Alignment {

  /// Returns the alignment as a NonZero<usize>.
  pub fn as_nonzero(self) -> NonZero<usize> { unimplemented!() }

  /// Returns the alignment as a NonZero<usize>.
  pub fn as_nonzero_usize(self) -> NonZero<usize> { unimplemented!() }

  /// Returns the alignment as a usize.
  pub fn as_usize(self) -> usize { unimplemented!() }

  /// Use `std::mem::Alignment::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::Alignment::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::Alignment::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::Alignment::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::mem::Alignment::clone(&self)` to obtain `Alignment`.
  pub fn clone(&self) -> Alignment { unimplemented!() }

  /// Use `std::mem::Alignment::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::Alignment::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::Alignment::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::Alignment::cmp(&self, other: &Alignment)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Alignment) -> Ordering { unimplemented!() }

  /// Use `std::mem::Alignment::default()` to obtain `Alignment`.
  pub fn default() -> Alignment { unimplemented!() }

  /// Use `std::mem::Alignment::eq(&self, other: &Alignment)` to obtain `bool`.
  pub fn eq(&self, other: &Alignment) -> bool { unimplemented!() }

  /// Use `std::mem::Alignment::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::mem::Alignment::from(align: Alignment)` to obtain `NonZero<usize>`.
  pub fn from(align: Alignment) -> NonZero<usize> { unimplemented!() }

  /// Use `std::mem::Alignment::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::Alignment::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::Alignment::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::mem::Alignment::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::mem::Alignment::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the base-2 logarithm of the alignment.
  pub fn log2(self) -> u32 { unimplemented!() }

  /// Use `std::mem::Alignment::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a bit mask that can be used to match this alignment.
  pub fn mask(self) -> usize { unimplemented!() }

  /// Use `std::mem::Alignment::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::Alignment::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::Alignment::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates an Alignment from a usize, or returns None if it’s not a power of two.
  pub fn new(align: usize) -> Option<Alignment> { unimplemented!() }

  /// Creates an Alignment from a power-of-two usize.
  pub fn new_unchecked(align: usize) -> Alignment { unimplemented!() }

  /// Returns the alignment for a type.
  pub fn of() -> Alignment { unimplemented!() }

  /// Returns the ABI-required minimum alignment of the type of the value that val points to.
  pub fn of_val(val: &T) -> Alignmentwhere T: ?Sized, { unimplemented!() }

  /// Returns the ABI-required minimum alignment of the type of the value that val points to.
  pub fn of_val_raw(val: *const T) -> Alignmentwhere T: ?Sized, { unimplemented!() }

  /// Use `std::mem::Alignment::partial_cmp(&self, other: &Alignment)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Alignment) -> Option<Ordering> { unimplemented!() }

  /// Use `std::mem::Alignment::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::mem::Alignment::try_from( align: NonZero<usize>, )` to obtain `Result<Alignment, <Alignment as TryFrom<NonZero<usize>>>::Error>`.
  pub fn try_from( align: NonZero<usize>, ) -> Result<Alignment, <Alignment as TryFrom<NonZero<usize>>>::Error> { unimplemented!() }

  /// Use `std::mem::Alignment::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::Alignment::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
