## Abstract base class for noise generators.
class Noise extends Resource:

  ## Returns an `Image` containing 2D noise values.
  func get_image(width: int, height: int, invert: bool = false, in_3d_space: bool = false, normalize: bool = true) -> Image: pass

  ## Returns an `Array` of `Image`s containing 3D noise values for use with `ImageTexture3D.create`.
  func get_image_3d(width: int, height: int, depth: int, invert: bool = false, normalize: bool = true) -> Image[]: pass

  ## Returns the 1D noise value at the given (x) coordinate.
  func get_noise_1d(x: float) -> float: pass

  ## Returns the 2D noise value at the given position.
  func get_noise_2d(x: float, y: float) -> float: pass

  ## Returns the 2D noise value at the given position.
  func get_noise_2dv(v: Vector2) -> float: pass

  ## Returns the 3D noise value at the given position.
  func get_noise_3d(x: float, y: float, z: float) -> float: pass

  ## Returns the 3D noise value at the given position.
  func get_noise_3dv(v: Vector3) -> float: pass

  ## Returns an `Image` containing seamless 2D noise values.
  func get_seamless_image(width: int, height: int, invert: bool = false, in_3d_space: bool = false, skirt: float = 0.1, normalize: bool = true) -> Image: pass

  ## Returns an `Array` of `Image`s containing seamless 3D noise values for use with `ImageTexture3D.create`.
  func get_seamless_image_3d(width: int, height: int, depth: int, invert: bool = false, skirt: float = 0.1, normalize: bool = true) -> Image[]: pass
