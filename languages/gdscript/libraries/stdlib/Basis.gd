## A 3×3 matrix for representing 3D rotation and scale.
class Basis:

  ## Returns the [url=https://en.wikipedia.org/wiki/Determinant]determinant[/url] of this basis's matrix. For advanced math, this number can be used to determine a few attributes:
  func determinant() -> float: pass

  ## Constructs a new `Basis` that only represents rotation from the given `Vector3` of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians.
  static func from_euler(euler: Vector3, order: int = 2) -> Basis: pass

  ## Constructs a new `Basis` that only represents scale, with no rotation or shear, from the given `scale` vector.
  static func from_scale(scale: Vector3) -> Basis: pass

  ## Returns this basis's rotation as a `Vector3` of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians. For the returned value:
  func get_euler(order: int = 2) -> Vector3: pass

  ## Returns this basis's rotation as a `Quaternion`.
  func get_rotation_quaternion() -> Quaternion: pass

  ## Returns the length of each axis of this basis, as a `Vector3`. If the basis is not sheared, this value is the scaling factor. It is not affected by rotation.
  func get_scale() -> Vector3: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Invertible_matrix]inverse of this basis's matrix[/url].
  func inverse() -> Basis: pass

  ## Returns `true` if this basis is conformal. A conformal basis is both orthogonal (the axes are perpendicular to each other) and uniform (the axes share the same length). This method can be especially useful during physics calculations.
  func is_conformal() -> bool: pass

  ## Returns `true` if this basis and `b` are approximately equal, by calling [method @GlobalScope.is_equal_approx] on all vector components.
  func is_equal_approx(b: Basis) -> bool: pass

  ## Returns `true` if this basis is finite, by calling [method @GlobalScope.is_finite] on all vector components.
  func is_finite() -> bool: pass

  ## Returns `true` if this basis is orthonormal. An orthonormal basis is both orthogonal (the axes are perpendicular to each other) and normalized (the length of every axis is `1.0`). This method can be especially useful during physics calculations.
  func is_orthonormal() -> bool: pass

  ## Creates a new `Basis` with a rotation such that the forward axis (-Z) points towards the `target` position.
  static func looking_at(target: Vector3, up: Vector3 = Vector3(0, 1, 0), use_model_front: bool = false) -> Basis: pass

  ## Returns the orthonormalized version of this basis. An orthonormal basis is both orthogonal (the axes are perpendicular to each other) and normalized (the axes have a length of `1.0`), which also means it can only represent a rotation.
  func orthonormalized() -> Basis: pass

  ## Returns a copy of this basis rotated around the given `axis` by the given `angle` (in radians).
  func rotated(axis: Vector3, angle: float) -> Basis: pass

  ## Returns this basis with each axis's components scaled by the given `scale`'s components.
  func scaled(scale: Vector3) -> Basis: pass

  ## Returns this basis with each axis scaled by the corresponding component in the given `scale`.
  func scaled_local(scale: Vector3) -> Basis: pass

  ## Performs a spherical-linear interpolation with the `to` basis, given a `weight`. Both this basis and `to` should represent a rotation.
  func slerp(to: Basis, weight: float) -> Basis: pass

  ## Returns the transposed dot product between `with` and the `x` axis (see `transposed`).
  func tdotx(with: Vector3) -> float: pass

  ## Returns the transposed dot product between `with` and the `y` axis (see `transposed`).
  func tdoty(with: Vector3) -> float: pass

  ## Returns the transposed dot product between `with` and the `z` axis (see `transposed`).
  func tdotz(with: Vector3) -> float: pass

  ## Returns the transposed version of this basis. This turns the basis matrix's columns into rows, and its rows into columns.
  func transposed() -> Basis: pass

  ## The basis's X axis, and the column `0` of the matrix.
  var x: Vector3

  ## The basis's Y axis, and the column `1` of the matrix.
  var y: Vector3

  ## The basis's Z axis, and the column `2` of the matrix.
  var z: Vector3

  ## The identity `Basis`. This is an orthonormal basis with no rotation, no shear, and a scale of `Vector3.ONE`. This also means that:
  const IDENTITY = Basis(1, 0, 0, 0, 1, 0, 0, 0, 1)

  ## When any basis is multiplied by `FLIP_X`, it negates all components of the `x` axis (the X column).
  const FLIP_X = Basis(-1, 0, 0, 0, 1, 0, 0, 0, 1)

  ## When any basis is multiplied by `FLIP_Y`, it negates all components of the `y` axis (the Y column).
  const FLIP_Y = Basis(1, 0, 0, 0, -1, 0, 0, 0, 1)

  ## When any basis is multiplied by `FLIP_Z`, it negates all components of the `z` axis (the Z column).
  const FLIP_Z = Basis(1, 0, 0, 0, 1, 0, 0, 0, -1)
