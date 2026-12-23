use std::time::SystemTime;

/// A measurement of the system clock, useful for talking to external entities like the file system or other processes.
impl SystemTime {

  /// This function may panic if the resulting point in time cannot be represented by the underlying data structure. See SystemTime::checked_add for a version without panic.
  pub fn add(self, dur: Duration) -> SystemTime { unimplemented!() }

  /// Use `std::time::SystemTime::add_assign(&mut self, other: Duration)` to obtain `()`.
  pub fn add_assign(&mut self, other: Duration) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::time::SystemTime::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns Some(t) where t is the time self + duration if t can be represented as SystemTime (which means it’s inside the bounds of the underlying data structure), None otherwise.
  pub fn checked_add(&self, duration: Duration) -> Option<SystemTime> { unimplemented!() }

  /// Returns Some(t) where t is the time self - duration if t can be represented as SystemTime (which means it’s inside the bounds of the underlying data structure), None otherwise.
  pub fn checked_sub(&self, duration: Duration) -> Option<SystemTime> { unimplemented!() }

  /// Use `std::time::SystemTime::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::SystemTime::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::time::SystemTime::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::time::SystemTime::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::cmp(&self, other: &Self)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Self) -> Ordering { unimplemented!() }

  /// Returns the amount of time elapsed from an earlier point in time.
  pub fn duration_since( &self, earlier: SystemTime, ) -> Result<Duration, SystemTimeError> { unimplemented!() }

  /// Returns the difference from this system time to the current clock time.
  pub fn elapsed(&self) -> Result<Duration, SystemTimeError> { unimplemented!() }

  /// Use `std::time::SystemTime::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::time::SystemTime::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::time::SystemTime::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::SystemTime::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::SystemTime::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::time::SystemTime::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::SystemTime::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::SystemTime::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::SystemTime::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::SystemTime::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the system time corresponding to “now”.
  pub fn now() -> SystemTime { unimplemented!() }

  /// Use `std::time::SystemTime::partial_cmp(&self, other: &Self)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Self) -> Option<Ordering> { unimplemented!() }

  /// Saturating SystemTime addition, computing self + duration, returning SystemTime::MAX if overflow occurred.
  pub fn saturating_add(&self, duration: Duration) -> SystemTime { unimplemented!() }

  /// Saturating computation of time elapsed from an earlier point in time, returning Duration::ZERO in the case that earlier is later or equal to self.
  pub fn saturating_duration_since(&self, earlier: SystemTime) -> Duration { unimplemented!() }

  /// Saturating SystemTime subtraction, computing self - duration, returning SystemTime::MIN if overflow occurred.
  pub fn saturating_sub(&self, duration: Duration) -> SystemTime { unimplemented!() }

  /// Use `std::time::SystemTime::sub(self, dur: Duration)` to obtain `SystemTime`.
  pub fn sub(self, dur: Duration) -> SystemTime { unimplemented!() }

  /// Use `std::time::SystemTime::sub_assign(&mut self, other: Duration)` to obtain `()`.
  pub fn sub_assign(&mut self, other: Duration) -> () { unimplemented!() }

  /// Use `std::time::SystemTime::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::time::SystemTime::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::time::SystemTime::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::time::SystemTime::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
