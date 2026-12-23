import "core:math/noise"

// Use `import "core:math/noise"` for noise support. The module provides `fast_floor`, `fast_round`, `grad_2d` and `grad_3d`.
package math_noise
  // Fast floor for `math.noise`. Usage: `math_noise.fast_floor(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/noise/internal.odin#L725)
  fast_floor :: proc(x: f64) -> (floored: i64)
  // Returns `x < 0 ? i64(x - 0.5) : i64(x + 0.5)`.
  fast_round :: proc(x: f64) -> (rounded: i64)

  // Utility functions
  grad_2d :: proc(seed: i64, svp: [2]i64, delta: [2]f32) -> (value: f32)
  // Grad 3d for `math.noise`. Usage: `math_noise.grad_3d(seed, rvp, delta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/noise/internal.odin#L703)
  grad_3d :: proc(seed: i64, rvp: [3]i64, delta: [3]f32) -> (value: f32)
  // Grad 4d for `math.noise`. Usage: `math_noise.grad_4d(seed, svp, delta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/noise/internal.odin#L713)
  grad_4d :: proc(seed: i64, svp: [4]i64, delta: [4]f32) -> (value: f32)

  // 2D Simplex noise, standard lattice orientation.
  noise_2d :: proc(seed: i64, coord: Vec2) -> (value: f32)

  // 2D Simplex noise, with Y pointing down the main diagonal. Might be better for a 2D sandbox style game, where Y is vertical. Probably slightly less optimal for heightmaps or continent maps, unless your map is centered around an equator. It's a subtle difference, but the option is here to make it an easy choice.
  noise_2d_improve_x :: proc(seed: i64, coord: Vec2) -> (value: f32)

  // 3D OpenSimplex2 noise, fallback rotation option Use `noise_3d_improve_xy` or `noise_3d_improve_xz` instead, wherever appropriate. They have less diagonal bias. This function's best use is as a fallback.
  noise_3d_fallback :: proc(seed: i64, coord: Vec3) -> (value: f32)

  // 3D OpenSimplex2 noise, with better visual isotropy in (X, Y). Recommended for 3D terrain and time-varied animations. The Z coordinate should always be the "different" coordinate in whatever your use case is. If Y is vertical in world coordinates, call `noise_3d_improve_xz(x, z, Y)` or use `noise_3d_xz_before_y`. If Z is vertical in world coordinates, call `noise_3d_improve_xz(x, y, Z)`. For a time varied animation, call `noise_3d_improve_xz(x, y, T)`.
  noise_3d_improve_xy :: proc(seed: i64, coord: Vec3) -> (value: f32)

  // 3D OpenSimplex2 noise, with better visual isotropy in (X, Z). Recommended for 3D terrain and time-varied animations. The Y coordinate should always be the "different" coordinate in whatever your use case is. If Y is vertical in world coordinates, call `noise_3d_improve_xz(x, Y, z)`. If Z is vertical in world coordinates, call `noise_3d_improve_xz(x, Z, y)` or use `noise_3d_improve_xy`. For a time varied animation, call `noise_3d_improve_xz(x, T, y)` or use `noise_3d_improve_xy`.
  noise_3d_improve_xz :: proc(seed: i64, coord: Vec3) -> (value: f32)

  // 4D OpenSimplex2 noise, fallback lattice orientation.
  noise_4d_fallback :: proc(seed: i64, coord: Vec4) -> (value: f32)
  // Noise 4d improve xy improve zw for `math.noise`. Usage: `math_noise.noise_4d_improve_xy_improve_zw(seed, coord)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/noise/opensimplex2.odin#L173)
  noise_4d_improve_xy_improve_zw :: proc(seed: i64, coord: Vec4) -> (value: f32)

  // 4D OpenSimplex2 noise, with XYZ oriented like `noise_3d_fallback` and W for an extra degree of freedom. W repeats eventually. Recommended for time-varied animations which texture a 3D object (W=time) where there isn't a clear distinction between horizontal and vertical
  noise_4d_improve_xyz :: proc(seed: i64, coord: Vec4) -> (value: f32)

  // 4D OpenSimplex2 noise, with XYZ oriented like `noise_3d_improve_xy` and W for an extra degree of freedom. W repeats eventually. Recommended for time-varied animations which texture a 3D object (W=time) in a space where Z is vertical.
  noise_4d_improve_xyz_improve_xy :: proc(seed: i64, coord: Vec4) -> (value: f32)

  // 4D OpenSimplex2 noise, with XYZ oriented like `noise_3d_improve_xz` and W for an extra degree of freedom. W repeats eventually. Recommended for time-varied animations which texture a 3D object (W=time) in a space where Y is vertical.
  noise_4d_improve_xyz_improve_xz :: proc(seed: i64, coord: Vec4) -> (value: f32)
