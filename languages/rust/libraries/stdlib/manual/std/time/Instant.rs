use std::time::Instant;

/// A measurement of a monotonically nondecreasing clock. Opaque and useful only with Duration.
impl Instant {

  /// This function may panic if the resulting point in time cannot be represented by the underlying data structure. See Instant::checked_add for a version without panic.
  pub fn add(self, other: Duration) -> Instant { unimplemented!() }

  /// Use `std::time::Instant::add_assign(&mut self, other: Duration)` to obtain `()`.
  pub fn add_assign(&mut self, other: Duration) -> () { unimplemented!() }

  /// Use `std::time::Instant::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::time::Instant::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns Some(t) where t is the time self + duration if t can be represented as Instant (which means it’s inside the bounds of the underlying data structure), None otherwise.
  pub fn checked_add(&self, duration: Duration) -> Option<Instant> { unimplemented!() }

  /// Returns the amount of time elapsed from another instant to this one, or None if that instant is later than this one.
  pub fn checked_duration_since(&self, earlier: Instant) -> Option<Duration> { unimplemented!() }

  /// Returns Some(t) where t is the time self - duration if t can be represented as Instant (which means it’s inside the bounds of the underlying data structure), None otherwise.
  pub fn checked_sub(&self, duration: Duration) -> Option<Instant> { unimplemented!() }

  /// Use `std::time::Instant::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Instant::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::time::Instant::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::time::Instant::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::time::Instant::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::time::Instant::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::time::Instant::cmp(&self, other: &Self)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Self) -> Ordering { unimplemented!() }

  /// Returns the amount of time elapsed from another instant to this one, or zero duration if that instant is later than this one.
  pub fn duration_since(&self, earlier: Instant) -> Duration { unimplemented!() }

  /// Returns the amount of time elapsed since this instant.
  pub fn elapsed(&self) -> Duration { unimplemented!() }

  /// Use `std::time::Instant::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::time::Instant::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::time::Instant::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Instant::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Instant::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::time::Instant::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::time::Instant::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Instant::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Instant::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Instant::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Instant::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns an instant corresponding to “now”.
  pub fn now() -> Instant { unimplemented!() }

  /// Use `std::time::Instant::partial_cmp(&self, other: &Self)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Self) -> Option<Ordering> { unimplemented!() }

  /// Returns the amount of time elapsed from another instant to this one, or zero duration if that instant is later than this one.
  pub fn saturating_duration_since(&self, earlier: Instant) -> Duration { unimplemented!() }

  /// Returns the amount of time elapsed from another instant to this one, or zero duration if that instant is later than this one.
  pub fn sub(self, other: Instant) -> Duration { unimplemented!() }

  /// Use `std::time::Instant::sub_assign(&mut self, other: Duration)` to obtain `()`.
  pub fn sub_assign(&mut self, other: Duration) -> () { unimplemented!() }

  /// Use `std::time::Instant::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::time::Instant::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::time::Instant::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::time::Instant::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
