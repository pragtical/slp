## A unit quaternion used for representing 3D rotations.
class Quaternion:

  ## Returns the angle between this quaternion and `to`. This is the magnitude of the angle you would need to rotate by to get from one to the other.
  func angle_to(to: Quaternion) -> float: pass

  ## Returns the dot product between this quaternion and `with`.
  func dot(with: Quaternion) -> float: pass

  ## Returns the exponential of this quaternion. The rotation axis of the result is the normalized rotation axis of this quaternion, the angle of the result is the length of the vector part of this quaternion.
  func exp() -> Quaternion: pass

  ## Constructs a new `Quaternion` from the given `Vector3` of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians. In Godot, Euler angles always use intrinsic order. This method always uses the intrinsic YXZ convention (`EULER_ORDER_YXZ`).
  static func from_euler(euler: Vector3) -> Quaternion: pass

  ## Returns the angle of the rotation represented by this quaternion.
  func get_angle() -> float: pass

  ## Returns the rotation axis of the rotation represented by this quaternion.
  func get_axis() -> Vector3: pass

  ## Returns this quaternion's rotation as a `Vector3` of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians.
  func get_euler(order: int = 2) -> Vector3: pass

  ## Returns the inverse version of this quaternion, inverting the sign of every component except `w`.
  func inverse() -> Quaternion: pass

  ## Returns `true` if this quaternion and `to` are approximately equal, by calling [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to: Quaternion) -> bool: pass

  ## Returns `true` if this quaternion is finite, by calling [method @GlobalScope.is_finite] on each component.
  func is_finite() -> bool: pass

  ## Returns `true` if this quaternion is normalized. See also `normalized`.
  func is_normalized() -> bool: pass

  ## Returns this quaternion's length, also called magnitude.
  func length() -> float: pass

  ## Returns this quaternion's length, squared.
  func length_squared() -> float: pass

  ## Returns the logarithm of this quaternion. Multiplies this quaternion's rotation axis by its rotation angle, and stores the result in the returned quaternion's vector part (`x`, `y`, and `z`). The returned quaternion's real part (`w`) is always `0.0`.
  func log() -> Quaternion: pass

  ## Returns a copy of this quaternion, normalized so that its length is `1.0`. See also `is_normalized`.
  func normalized() -> Quaternion: pass

  ## Performs a spherical-linear interpolation with the `to` quaternion, given a `weight` and returns the result. Both this quaternion and `to` must be normalized.
  func slerp(to: Quaternion, weight: float) -> Quaternion: pass

  ## Performs a spherical-linear interpolation with the `to` quaternion, given a `weight` and returns the result. Unlike `slerp`, this method does not check if the rotation path is smaller than 90 degrees. Both this quaternion and `to` must be normalized.
  func slerpni(to: Quaternion, weight: float) -> Quaternion: pass

  ## Performs a spherical cubic interpolation between quaternions `pre_a`, this quaternion, `b`, and `post_b`, by the given amount `weight`.
  func spherical_cubic_interpolate(b: Quaternion, pre_a: Quaternion, post_b: Quaternion, weight: float) -> Quaternion: pass

  ## Performs a spherical cubic interpolation between quaternions `pre_a`, this quaternion, `b`, and `post_b`, by the given amount `weight`.
  func spherical_cubic_interpolate_in_time(b: Quaternion, pre_a: Quaternion, post_b: Quaternion, weight: float, b_t: float, pre_a_t: float, post_b_t: float) -> Quaternion: pass

  ## W component of the quaternion. This is the "real" part.
  var w: float

  ## X component of the quaternion. This is the value along the "imaginary" `i` axis.
  var x: float

  ## Y component of the quaternion. This is the value along the "imaginary" `j` axis.
  var y: float

  ## Z component of the quaternion. This is the value along the "imaginary" `k` axis.
  var z: float

  ## The identity quaternion, representing no rotation. This has the same rotation as `Basis.IDENTITY`.
  const IDENTITY = Quaternion(0, 0, 0, 1)
