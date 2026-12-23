## A 3×4 matrix representing a 3D transformation.
class Transform3D:

  ## Returns the inverted version of this transform. Unlike `inverse`, this method works with almost any `basis`, including non-uniform ones, but is slower. See also `Basis.inverse`.
  func affine_inverse() -> Transform3D: pass

  ## Returns the result of the linear interpolation between this transform and `xform` by the given `weight`.
  func interpolate_with(xform: Transform3D, weight: float) -> Transform3D: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Invertible_matrix]inverted version of this transform[/url]. See also `Basis.inverse`.
  func inverse() -> Transform3D: pass

  ## Returns `true` if this transform and `xform` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(xform: Transform3D) -> bool: pass

  ## Returns `true` if this transform is finite, by calling [method @GlobalScope.is_finite] on each component.
  func is_finite() -> bool: pass

  ## Returns a copy of this transform rotated so that the forward axis (-Z) points towards the `target` position.
  func looking_at(target: Vector3, up: Vector3 = Vector3(0, 1, 0), use_model_front: bool = false) -> Transform3D: pass

  ## Returns a copy of this transform with its `basis` orthonormalized. An orthonormal basis is both orthogonal (the axes are perpendicular to each other) and normalized (the axes have a length of `1.0`), which also means it can only represent a rotation. See also `Basis.orthonormalized`.
  func orthonormalized() -> Transform3D: pass

  ## Returns a copy of this transform rotated around the given `axis` by the given `angle` (in radians).
  func rotated(axis: Vector3, angle: float) -> Transform3D: pass

  ## Returns a copy of this transform rotated around the given `axis` by the given `angle` (in radians).
  func rotated_local(axis: Vector3, angle: float) -> Transform3D: pass

  ## Returns a copy of this transform scaled by the given `scale` factor.
  func scaled(scale: Vector3) -> Transform3D: pass

  ## Returns a copy of this transform scaled by the given `scale` factor.
  func scaled_local(scale: Vector3) -> Transform3D: pass

  ## Returns a copy of this transform translated by the given `offset`.
  func translated(offset: Vector3) -> Transform3D: pass

  ## Returns a copy of this transform translated by the given `offset`.
  func translated_local(offset: Vector3) -> Transform3D: pass

  ## The `Basis` of this transform. It is composed by 3 axes (`Basis.x`, `Basis.y`, and `Basis.z`). Together, these represent the transform's rotation, scale, and shear.
  var basis: Basis

  ## The translation offset of this transform. In 3D space, this can be seen as the position.
  var origin: Vector3

  ## The identity `Transform3D`. This is a transform with no translation, no rotation, and a scale of `Vector3.ONE`. Its `basis` is equal to `Basis.IDENTITY`. This also means that:
  const IDENTITY = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)

  ## `Transform3D` with mirroring applied perpendicular to the YZ plane. Its `basis` is equal to `Basis.FLIP_X`.
  const FLIP_X = Transform3D(-1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)

  ## `Transform3D` with mirroring applied perpendicular to the XZ plane. Its `basis` is equal to `Basis.FLIP_Y`.
  const FLIP_Y = Transform3D(1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0)

  ## `Transform3D` with mirroring applied perpendicular to the XY plane. Its `basis` is equal to `Basis.FLIP_Z`.
  const FLIP_Z = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0)
