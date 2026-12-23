use std::time::Duration;

/// A Duration type to represent a span of time, typically used for system timeouts.
impl Duration {

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: Duration) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::add(self, rhs: Duration)` to obtain `Duration`.
  pub fn add(self, rhs: Duration) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::add_assign(&mut self, rhs: Duration)` to obtain `()`.
  pub fn add_assign(&mut self, rhs: Duration) -> () { unimplemented!() }

  /// Returns the total number of whole microseconds contained by this Duration.
  pub fn as_micros(&self) -> u128 { unimplemented!() }

  /// Returns the total number of whole milliseconds contained by this Duration.
  pub fn as_millis(&self) -> u128 { unimplemented!() }

  /// Returns the number of milliseconds contained by this Duration as f32.
  pub fn as_millis_f32(&self) -> f32 { unimplemented!() }

  /// Returns the number of milliseconds contained by this Duration as f64.
  pub fn as_millis_f64(&self) -> f64 { unimplemented!() }

  /// Returns the total number of nanoseconds contained by this Duration.
  pub fn as_nanos(&self) -> u128 { unimplemented!() }

  /// Returns the number of whole seconds contained by this Duration.
  pub fn as_secs(&self) -> u64 { unimplemented!() }

  /// Returns the number of seconds contained by this Duration as f32.
  pub fn as_secs_f32(&self) -> f32 { unimplemented!() }

  /// Returns the number of seconds contained by this Duration as f64.
  pub fn as_secs_f64(&self) -> f64 { unimplemented!() }

  /// Use `std::time::Duration::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::time::Duration::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Checked Duration addition. Computes self + other, returning None if overflow occurred.
  pub fn checked_add(self, rhs: Duration) -> Option<Duration> { unimplemented!() }

  /// Checked Duration division. Computes self / other, returning None if other == 0.
  pub fn checked_div(self, rhs: u32) -> Option<Duration> { unimplemented!() }

  /// Checked Duration multiplication. Computes self * other, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: u32) -> Option<Duration> { unimplemented!() }

  /// Checked Duration subtraction. Computes self - other, returning None if the result would be negative or if overflow occurred.
  pub fn checked_sub(self, rhs: Duration) -> Option<Duration> { unimplemented!() }

  /// Use `std::time::Duration::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Duration::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::time::Duration::clone(&self)` to obtain `Duration`.
  pub fn clone(&self) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::time::Duration::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::time::Duration::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::time::Duration::cmp(&self, other: &Duration)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Duration) -> Ordering { unimplemented!() }

  /// Use `std::time::Duration::default()` to obtain `Duration`.
  pub fn default() -> Duration { unimplemented!() }

  /// Use `std::time::Duration::div(self, rhs: u32)` to obtain `Duration`.
  pub fn div(self, rhs: u32) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::div_assign(&mut self, rhs: u32)` to obtain `()`.
  pub fn div_assign(&mut self, rhs: u32) -> () { unimplemented!() }

  /// Divides Duration by Duration and returns u128, rounding the result towards positive infinity.
  pub fn div_duration_ceil(self, rhs: Duration) -> u128 { unimplemented!() }

  /// Divides Duration by Duration and returns f32.
  pub fn div_duration_f32(self, rhs: Duration) -> f32 { unimplemented!() }

  /// Divides Duration by Duration and returns f64.
  pub fn div_duration_f64(self, rhs: Duration) -> f64 { unimplemented!() }

  /// Divides Duration by Duration and returns u128, rounding the result towards zero.
  pub fn div_duration_floor(self, rhs: Duration) -> u128 { unimplemented!() }

  /// Divides Duration by f32.
  pub fn div_f32(self, rhs: f32) -> Duration { unimplemented!() }

  /// Divides Duration by f64.
  pub fn div_f64(self, rhs: f64) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::eq(&self, other: &Duration)` to obtain `bool`.
  pub fn eq(&self, other: &Duration) -> bool { unimplemented!() }

  /// Use `std::time::Duration::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Creates a new Duration from the specified number of days.
  pub fn from_days(days: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of hours.
  pub fn from_hours(hours: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of microseconds.
  pub fn from_micros(micros: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of milliseconds.
  pub fn from_millis(millis: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of minutes.
  pub fn from_mins(mins: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of nanoseconds.
  pub fn from_nanos(nanos: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of nanoseconds.
  pub fn from_nanos_u128(nanos: u128) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of whole seconds.
  pub fn from_secs(secs: u64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of seconds represented as f32.
  pub fn from_secs_f32(secs: f32) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of seconds represented as f64.
  pub fn from_secs_f64(secs: f64) -> Duration { unimplemented!() }

  /// Creates a new Duration from the specified number of weeks.
  pub fn from_weeks(weeks: u64) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Duration::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Duration::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::time::Duration::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this Duration spans no time.
  pub fn is_zero(&self) -> bool { unimplemented!() }

  /// Use `std::time::Duration::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Duration::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::time::Duration::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Duration::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::time::Duration::mul(self, rhs: Duration)` to obtain `Duration`.
  pub fn mul(self, rhs: Duration) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::mul_assign(&mut self, rhs: u32)` to obtain `()`.
  pub fn mul_assign(&mut self, rhs: u32) -> () { unimplemented!() }

  /// Multiplies Duration by f32.
  pub fn mul_f32(self, rhs: f32) -> Duration { unimplemented!() }

  /// Multiplies Duration by f64.
  pub fn mul_f64(self, rhs: f64) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new Duration from the specified number of whole seconds and additional nanoseconds.
  pub fn new(secs: u64, nanos: u32) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::partial_cmp(&self, other: &Duration)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Duration) -> Option<Ordering> { unimplemented!() }

  /// Saturating Duration addition. Computes self + other, returning Duration::MAX if overflow occurred.
  pub fn saturating_add(self, rhs: Duration) -> Duration { unimplemented!() }

  /// Saturating Duration multiplication. Computes self * other, returning Duration::MAX if overflow occurred.
  pub fn saturating_mul(self, rhs: u32) -> Duration { unimplemented!() }

  /// Saturating Duration subtraction. Computes self - other, returning Duration::ZERO if the result would be negative or if overflow occurred.
  pub fn saturating_sub(self, rhs: Duration) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::sub(self, rhs: Duration)` to obtain `Duration`.
  pub fn sub(self, rhs: Duration) -> Duration { unimplemented!() }

  /// Use `std::time::Duration::sub_assign(&mut self, rhs: Duration)` to obtain `()`.
  pub fn sub_assign(&mut self, rhs: Duration) -> () { unimplemented!() }

  /// Returns the fractional part of this Duration, in whole microseconds.
  pub fn subsec_micros(&self) -> u32 { unimplemented!() }

  /// Returns the fractional part of this Duration, in whole milliseconds.
  pub fn subsec_millis(&self) -> u32 { unimplemented!() }

  /// Returns the fractional part of this Duration, in nanoseconds.
  pub fn subsec_nanos(&self) -> u32 { unimplemented!() }

  /// Use `std::time::Duration::sum(iter: I)` to obtain `Durationwhere I: Iterator<Item = Duration>,`.
  pub fn sum(iter: I) -> Durationwhere I: Iterator<Item = Duration>, { unimplemented!() }

  /// Use `std::time::Duration::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::time::Duration::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// The checked version of from_secs_f32.
  pub fn try_from_secs_f32(secs: f32) -> Result<Duration, TryFromFloatSecsError> { unimplemented!() }

  /// The checked version of from_secs_f64.
  pub fn try_from_secs_f64(secs: f64) -> Result<Duration, TryFromFloatSecsError> { unimplemented!() }

  /// Use `std::time::Duration::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::time::Duration::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
