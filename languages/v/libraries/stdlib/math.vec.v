// Use `import math.vec` for vec support. The module provides `vec2`, `vec3`, `vec4` and `Vec2`.
module vec

  // Use `vec.vec_epsilon` for the declared value `10e-7`.
  pub const vec_epsilon

  // abs sets `x` and `y` field values to their absolute values.
  pub fn (s Vec2) abs()

  // add returns the resulting vector of the addition of `v` + `u`.
  pub fn (s Vec2) add(u Vec2[T]) Vec2[T]

  // add_scalar returns the resulting vector of the addition of the `scalar` value.
  pub fn (s Vec2) add_scalar(scalar U) Vec2[T]

  // angle returns the angle in radians of the vector.
  // example:
  // ```v
  // v := vec2[f32](3.0, 4.0)
  // a := v.angle()
  // assert a == 0.64 (approximate value in radians)
  // w := vec2[f32](0.0, 1.0)
  // b := w.angle()
  // assert b == 1.57 (approximate value in radians)
  // ```
  pub fn (s Vec2) angle() T

  // angle_between returns the angle in radians to the vector `u`.
  pub fn (s Vec2) angle_between(u Vec2[T]) T

  // angle_towards returns the angle in radians between the horizontal axis,
  // and a line passing through the first and second point, as if the first point
  // was at the center of the coordinate system.
  pub fn (s Vec2) angle_towards(p2 Vec2[T]) T

  // as_vec3 returns a Vec3 with `x` and `y` fields set from `v`, `z` is set to 0.
  pub fn (s Vec2) as_vec3() Vec3[T]

  // as_vec4 returns a Vec4 with `x` and `y` fields set from `v`, `z` and `w` is set to 0.
  pub fn (s Vec2) as_vec4() Vec4[T]

  // clean returns a vector with all fields of this vector set to zero (0) if they fall within `tolerance`.
  pub fn (s Vec2) clean(tolerance U) Vec2[T]

  // clean_tolerance sets all fields to zero (0) if they fall within `tolerance`.
  pub fn (s Vec2) clean_tolerance(tolerance U)

  // copy returns a copy of this vector.
  pub fn (s Vec2) copy() Vec2[T]

  // cross returns the cross product of `v` and `u`.
  pub fn (s Vec2) cross(u Vec2[T]) T

  // distance returns the distance to the vector `u`.
  pub fn (s Vec2) distance(u Vec2[T]) T

  // div returns the resulting vector of the division of `v` / `u`.
  pub fn (s Vec2) div(u Vec2[T]) Vec2[T]

  // div_scalar returns the resulting vector of the division by the `scalar` value.
  pub fn (s Vec2) div_scalar(scalar U) Vec2[T]

  // divide divides the vector by `u`.
  pub fn (s Vec2) divide(u Vec2[T])

  // divide_scalar divides the vector by `scalar`.
  pub fn (s Vec2) divide_scalar(scalar U)

  // dot returns the dot product of `v` and `u`.
  // The dot product is a scalar value that represents the magnitude of one vector
  // projected onto another vector.
  // It is calculated by multiplying the corresponding components of the vectors
  // and summing the results.
  // example:
  // ```v
  // v := vec2[f32](3, 4) //magnitude = 5
  // u := vec2[f32](5, 6) //magnitude = 7.81
  // dot := v.dot(u) // 3*5 + 4*6 = 15 + 24 = 39
  // 	(dot) // Output: 39
  // ```
  pub fn (s Vec2) dot(u Vec2[T]) T

  // eq returns a bool indicating if the two vectors are equal.
  pub fn (s Vec2) eq(u Vec2[T]) bool

  // eq_approx returns whether these vectors are approximately equal within `tolerance`.
  pub fn (s Vec2) eq_approx(u Vec2[T], tolerance U) bool

  // eq_epsilon returns a bool indicating if the two vectors are equal within the module `vec_epsilon` const.
  pub fn (s Vec2) eq_epsilon(u Vec2[T]) bool

  // eq_scalar returns a bool indicating if the `x` and `y` fields both equals `scalar`.
  pub fn (s Vec2) eq_scalar(scalar U) bool

  // from sets the `x` and `y` fields from `u`.
  pub fn (s Vec2) from(u Vec2[T])

  // from_vec3 sets the `x` and `y` fields from `u`.
  pub fn (s Vec2) from_vec3(u Vec3[U])

  // from_vec4 sets the `x` and `y` fields from `u`.
  pub fn (s Vec2) from_vec4(u Vec4[U])

  // inv returns the inverse, or reciprocal, of the vector.
  // If a field is zero, its inverse is also set to zero to avoid division by zero.
  // the direction the vector points is generally not preserved, but
  // the magnitude of each field is inverted.
  // example:
  // ```v
  // v := vec2[f32](2.0, 4.0)
  // inv_v := v.inv() // inv_v == vec2[f32](0.5, 0.25)
  // ```
  pub fn (s Vec2) inv() Vec2[T]

  // is_approx_zero returns whether this vector is equal to zero within `tolerance`.
  pub fn (s Vec2) is_approx_zero(tolerance T) bool

  // magnitude returns the magnitude, also known as the length, of the vector.
  pub fn (s Vec2) magnitude() T

  // magnitude_x returns the magnitude, also known as the length, of the 1D vector field x, y is ignored.
  pub fn (s Vec2) magnitude_x() T

  // magnitude_x returns the magnitude, also known as the length, of the 1D vector field y, x is ignored.
  pub fn (s Vec2) magnitude_y() T

  // manhattan_distance returns the Manhattan Distance to the vector `u`.
  pub fn (s Vec2) manhattan_distance(u Vec2[T]) T

  // mul returns the resulting vector of the multiplication of `v` * `u`.
  pub fn (s Vec2) mul(u Vec2[T]) Vec2[T]

  // mul_scalar returns the resulting vector of the multiplication of the `scalar` value.
  pub fn (s Vec2) mul_scalar(scalar U) Vec2[T]

  // multiply multiplies the vector with `u`.
  pub fn (s Vec2) multiply(u Vec2[T])

  // multiply_scalar multiplies the vector with `scalar`.
  pub fn (s Vec2) multiply_scalar(scalar U)

  // normalize normalizes the vector.
  // A normalized vector has the same direction as the original vector but a magnitude of 1.
  // If the vector has a magnitude of 0, a zero vector is returned since we cannot find the direction of a zero-length vector.
  // example:
  // ```v
  // v := vec2[f32](3.0, 4.0)//magnitude = 5.0
  // n := v.normalize() // n == vec2[f32](0.6, 0.8) // magnitude = 1.0
  // ```
  pub fn (s Vec2) normalize() Vec2[T]

  // one sets the `x` and `y` fields to 1.
  pub fn (s Vec2) one()

  // perp_ccw returns the counter-clockwise, or "right-hand", perpendicular vector of this vector.
  pub fn (s Vec2) perp_ccw() Vec2[T]

  // perp_cw returns the clockwise, or "left-hand", perpendicular vector of this vector.
  pub fn (s Vec2) perp_cw() Vec2[T]

  // perpendicular returns the `v` projected perpendicular vector to the 'u' vector.
  pub fn (s Vec2) perpendicular(u Vec2[T]) Vec2[T]

  // plus adds vector `u` to the vector.
  pub fn (s Vec2) plus(u Vec2[T])

  // plus_scalar adds the scalar `scalar` to the vector.
  pub fn (s Vec2) plus_scalar(scalar U)

  // project returns the projected vector.
  // The projection of vector `v` onto vector `u` is the orthogonal projection
  // of `v` onto a straight line parallel to `u` that passes through the origin.
  // This is equivalent to the vector projection of `v` onto the unit vector in the direction of `u`.
  // and is given by the formula: proj_v(u) = (v · u / |u|^2) * u
  // where "·" denotes the dot product and |u| is the magnitude of vector `u`.
  // If `v` is a zero vector, the result will also be a zero vector.
  // example:
  // ```v
  // v := vec2[f32](3, 4)
  // u := vec2[f32](5, 6)
  // proj := v.project(u)
  // println(proj) // Output: vec2[f32](3.1967213, 3.8360658)
  // ```
  pub fn (s Vec2) project(u Vec2[T]) Vec2[T]

  // rotate_around_ccw returns the vector `v` rotated *counter-clockwise* `radians` around an origin vector `o` in Cartesian space.
  pub fn (s Vec2) rotate_around_ccw(o Vec2[T], radians f64) Vec2[T]

  // rotate_around_cw returns the vector `v` rotated *clockwise* `radians` around an origin vector `o` in Cartesian space.
  pub fn (s Vec2) rotate_around_cw(o Vec2[T], radians f64) Vec2[T]

  // sub returns the resulting vector of the subtraction of `v` - `u`.
  pub fn (s Vec2) sub(u Vec2[T]) Vec2[T]

  // sub_scalar returns the resulting vector of the subtraction of the `scalar` value.
  pub fn (s Vec2) sub_scalar(scalar U) Vec2[T]

  // subtract subtracts vector `u` from the vector.
  pub fn (s Vec2) subtract(u Vec2[T])

  // subtract_scalar subtracts the scalar `scalar` from the vector.
  pub fn (s Vec2) subtract_scalar(scalar U)

  // sum returns a sum of all the fields.
  // example:
  // ```v
  // v := vec2[f32](3.0, 4.0)
  // s := v.sum()
  // assert s == 7.0
  // ```
  pub fn (s Vec2) sum() T

  // unit returns the unit vector.
  // unit vectors always have a magnitude, or length, of exactly 1.
  pub fn (s Vec2) unit() Vec2[T]

  // zero sets the `x` and `y` fields to 0.
  pub fn (s Vec2) zero()

  // abs sets `x`, `y` and `z` field values to their absolute values.
  pub fn (s Vec3) abs()

  // add returns the resulting vector of the addition of `v` + `u`.
  pub fn (s Vec3) add(u Vec3[T]) Vec3[T]

  // add_scalar returns the resulting vector of the addition of the `scalar` value.
  pub fn (s Vec3) add_scalar(scalar U) Vec3[T]

  // add_vec2 returns the resulting vector of the addition of the
  // `x` and `y` fields of `u`, `z` is left untouched.
  pub fn (s Vec3) add_vec2(u Vec2[U]) Vec3[T]

  // angle_between returns the angle in radians to the vector `u`.
  pub fn (s Vec3) angle_between(u Vec3[T]) T

  // as_vec2 returns a Vec2 with `x` and `y` fields set from `v`.
  pub fn (s Vec3) as_vec2() Vec2[T]

  // as_vec4 returns a Vec4 with `x`,`y` and `z` fields set from `v`, `w` is set to 0.
  pub fn (s Vec3) as_vec4() Vec4[T]

  // clean returns a vector with all fields of this vector set to zero (0) if they fall within `tolerance`.
  pub fn (s Vec3) clean(tolerance U) Vec3[T]

  // clean_tolerance sets all fields to zero (0) if they fall within `tolerance`.
  pub fn (s Vec3) clean_tolerance(tolerance U)

  // copy returns a copy of this vector.
  pub fn (s Vec3) copy() Vec3[T]

  // cross returns the cross product of `v` and `u`.
  pub fn (s Vec3) cross(u Vec3[T]) Vec3[T]

  // distance returns the distance to the vector `u`.
  pub fn (s Vec3) distance(u Vec3[T]) f64

  // div returns the resulting vector of the division of `v` / `u`.
  pub fn (s Vec3) div(u Vec3[T]) Vec3[T]

  // div_scalar returns the resulting vector of the division by the `scalar` value.
  pub fn (s Vec3) div_scalar(scalar U) Vec3[T]

  // divide divides the vector by `u`.
  pub fn (s Vec3) divide(u Vec3[T])

  // divide_scalar divides the vector by `scalar`.
  pub fn (s Vec3) divide_scalar(scalar U)

  // dot returns the dot product of `v` and `u`.
  pub fn (s Vec3) dot(u Vec3[T]) T

  // eq returns a bool indicating if the two vectors are equal.
  pub fn (s Vec3) eq(u Vec3[T]) bool

  // eq_approx returns whether these vectors are approximately equal within `tolerance`.
  pub fn (s Vec3) eq_approx(u Vec3[T], tolerance U) bool

  // eq_epsilon returns a bool indicating if the two vectors are equal within the module `vec_epsilon` const.
  pub fn (s Vec3) eq_epsilon(u Vec3[T]) bool

  // eq_scalar returns a bool indicating if the `x`,`y` and `z` fields all equals `scalar`.
  pub fn (s Vec3) eq_scalar(scalar U) bool

  // from sets the `x`,`y` and `z` fields from `u`.
  pub fn (s Vec3) from(u Vec3[T])

  // from_vec2 sets the `x` and `y` fields from `u`.
  pub fn (s Vec3) from_vec2(u Vec2[U])

  // from_vec4 sets the `x`,`y` and `z` fields from `u`.
  pub fn (s Vec3) from_vec4(u Vec4[U])

  // inv returns the inverse, or reciprocal, of the vector.
  pub fn (s Vec3) inv() Vec3[T]

  // is_approx_zero returns whether this vector is equal to zero within `tolerance`.
  pub fn (s Vec3) is_approx_zero(tolerance f64) bool

  // magnitude returns the magnitude, also known as the length, of the vector.
  pub fn (s Vec3) magnitude() T

  // manhattan_distance returns the Manhattan distance to the vector `u`.
  pub fn (s Vec3) manhattan_distance(u Vec3[T]) f64

  // mul returns the resulting vector of the multiplication of `v` * `u`.
  pub fn (s Vec3) mul(u Vec3[T]) Vec3[T]

  // mul_scalar returns the resulting vector of the multiplication of the `scalar` value.
  pub fn (s Vec3) mul_scalar(scalar U) Vec3[T]

  // multiply multiplies the vector with `u`.
  pub fn (s Vec3) multiply(u Vec3[T])

  // multiply_scalar multiplies the vector with `scalar`.
  pub fn (s Vec3) multiply_scalar(scalar U)

  // normalize normalizes the vector.
  pub fn (s Vec3) normalize() Vec3[T]

  // one sets the `x`,`y` and `z` fields to 1.
  pub fn (s Vec3) one()

  // perpendicular returns the `v` projected perpendicular vector to the 'u' vector.
  pub fn (s Vec3) perpendicular(u Vec3[T]) Vec3[T]

  // plus adds vector `u` to the vector.
  pub fn (s Vec3) plus(u Vec3[T])

  // plus_scalar adds the scalar `scalar` to the vector.
  pub fn (s Vec3) plus_scalar(scalar U)

  // plus_vec2 adds `x` and `y` fields of vector `u` to the vector, `z` is left untouched.
  pub fn (s Vec3) plus_vec2(u Vec2[U])

  // project returns the projected vector.
  // The projection of vector `v` onto vector `u` is the orthogonal projection
  // of `v` onto a straight line parallel to `u` that passes through the origin.
  // This is equivalent to the vector projection of `v` onto the unit vector in the direction of `u`.
  // and is given by the formula: proj_v(u) = (v · u / |u|^2) * u
  // where "·" denotes the dot product and |u| is the magnitude of vector `u`.
  // If `v` is a zero vector, the result will also be a zero vector.
  // example:
  // TODO: add examples
  pub fn (s Vec3) project(u Vec3[T]) Vec3[T]

  // sub returns the resulting vector of the subtraction of `v` - `u`.
  pub fn (s Vec3) sub(u Vec3[T]) Vec3[T]

  // sub_scalar returns the resulting vector of the subtraction of the `scalar` value.
  pub fn (s Vec3) sub_scalar(scalar U) Vec3[T]

  // subtract subtracts vector `u` from the vector.
  pub fn (s Vec3) subtract(u Vec3[T])

  // subtract_scalar subtracts the scalar `scalar` from the vector.
  pub fn (s Vec3) subtract_scalar(scalar U)

  // sum returns a sum of all the fields.
  pub fn (s Vec3) sum() T

  // unit returns the unit vector. unit vectors always have a magnitude, or length, of exactly 1.
  pub fn (s Vec3) unit() Vec3[T]

  // zero sets the `x`,`y` and `z` fields to 0.
  pub fn (s Vec3) zero()

  // abs sets `x`, `y`, `z` and `w` field values to their absolute values.
  pub fn (s Vec4) abs()

  // add returns the resulting vector of the addition of `v` + `u`.
  pub fn (s Vec4) add(u Vec4[T]) Vec4[T]

  // add_scalar returns the resulting vector of the addition of the `scalar` value.
  pub fn (s Vec4) add_scalar(scalar U) Vec4[T]

  // add_vec2 returns the resulting vector of the addition of the
  // `x` and `y` fields of `u`, `z` is left untouched.
  pub fn (s Vec4) add_vec2(u Vec2[U]) Vec4[T]

  // add_vec3 returns the resulting vector of the addition of the
  // `x`,`y` and `z` fields of `u`, `w` is left untouched.
  pub fn (s Vec4) add_vec3(u Vec3[U]) Vec4[T]

  // as_vec2 returns a Vec2 with `x` and `y` fields set from `v`.
  pub fn (s Vec4) as_vec2() Vec2[U]

  // as_vec3 returns a Vec3 with `x`,`y` and `z` fields set from `v`.
  pub fn (s Vec4) as_vec3() Vec3[U]

  // clean returns a vector with all fields of this vector set to zero (0) if they fall within `tolerance`.
  pub fn (s Vec4) clean(tolerance U) Vec4[T]

  // clean_tolerance sets all fields to zero (0) if they fall within `tolerance`.
  pub fn (s Vec4) clean_tolerance(tolerance U)

  // copy returns a copy of this vector.
  pub fn (s Vec4) copy() Vec4[T]

  // cross_xyz returns the cross product of `v` and `u`'s `x`,`y` and `z` fields.
  pub fn (s Vec4) cross_xyz(u Vec4[T]) Vec4[T]

  // distance returns the distance to the vector `u`.
  pub fn (s Vec4) distance(u Vec4[T]) f64

  // div returns the resulting vector of the division of `v` / `u`.
  pub fn (s Vec4) div(u Vec4[T]) Vec4[T]

  // div_scalar returns the resulting vector of the division by the `scalar` value.
  pub fn (s Vec4) div_scalar(scalar U) Vec4[T]

  // divide divides the vector by `u`.
  pub fn (s Vec4) divide(u Vec4[T])

  // divide_scalar divides the vector by `scalar`.
  pub fn (s Vec4) divide_scalar(scalar U)

  // dot returns the dot product of `v` and `u`.
  pub fn (s Vec4) dot(u Vec4[T]) T

  // eq returns a bool indicating if the two vectors are equal.
  pub fn (s Vec4) eq(u Vec4[T]) bool

  // eq_approx returns whether these vectors are approximately equal within `tolerance`.
  pub fn (s Vec4) eq_approx(u Vec4[T], tolerance U) bool

  // eq_epsilon returns a bool indicating if the two vectors are equal within the module `vec_epsilon` const.
  pub fn (s Vec4) eq_epsilon(u Vec4[T]) bool

  // eq_scalar returns a bool indicating if the `x`,`y`,`z` and `w` fields all equals `scalar`.
  pub fn (s Vec4) eq_scalar(scalar U) bool

  // from sets the `x`,`y`,`z` and `w` fields from `u`.
  pub fn (s Vec4) from(u Vec4[T])

  // from_vec2 sets the `x` and `y` fields from `u`.
  pub fn (s Vec4) from_vec2(u Vec2[T])

  // from_vec3 sets the `x`,`y` and `z` fields from `u`.
  pub fn (s Vec4) from_vec3(u Vec3[U])

  // inv returns the inverse, or reciprocal, of the vector.
  pub fn (s Vec4) inv() Vec4[T]

  // is_approx_zero returns whether this vector is equal to zero within `tolerance`.
  pub fn (s Vec4) is_approx_zero(tolerance f64) bool

  // magnitude returns the magnitude, also known as the length, of the vector.
  pub fn (s Vec4) magnitude() T

  // manhattan_distance returns the Manhattan distance to the vector `u`.
  pub fn (s Vec4) manhattan_distance(u Vec4[T]) f64

  // mul returns the resulting vector of the multiplication of `v` * `u`.
  pub fn (s Vec4) mul(u Vec4[T]) Vec4[T]

  // mul_scalar returns the resulting vector of the multiplication of the `scalar` value.
  pub fn (s Vec4) mul_scalar(scalar U) Vec4[T]

  // multiply multiplies the vector with `u`.
  pub fn (s Vec4) multiply(u Vec4[T])

  // multiply_scalar multiplies the vector with `scalar`.
  pub fn (s Vec4) multiply_scalar(scalar U)

  // normalize normalizes the vector.
  pub fn (s Vec4) normalize() Vec4[T]

  // one sets the `x`,`y`,`z` and `w` fields to 1.
  pub fn (s Vec4) one()

  // perpendicular returns the `v` projected perpendicular vector to the 'u' vector.
  pub fn (s Vec4) perpendicular(u Vec4[T]) Vec4[T]

  // plus adds vector `u` to the vector.
  pub fn (s Vec4) plus(u Vec4[T])

  // plus_scalar adds the scalar `scalar` to the vector.
  pub fn (s Vec4) plus_scalar(scalar U)

  // project returns the projected vector.
  // The projection of vector `v` onto vector `u` is the orthogonal projection
  // of `v` onto a straight line parallel to `u` that passes through the origin.
  // This is equivalent to the vector projection of `v` onto the unit vector in the direction of `u`.
  // and is given by the formula: proj_v(u) = (v · u / |u|^2) * u
  // where "·" denotes the dot product and |u| is the magnitude of vector `u`.
  // If `v` is a zero vector, the result will also be a zero vector.
  // example:
  // TODO: add examples
  pub fn (s Vec4) project(u Vec4[T]) Vec4[T]

  // sub returns the resulting vector of the subtraction of `v` - `u`.
  pub fn (s Vec4) sub(u Vec4[T]) Vec4[T]

  // sub_scalar returns the resulting vector of the subtraction of the `scalar` value.
  pub fn (s Vec4) sub_scalar(scalar U) Vec4[T]

  // subtract subtracts vector `u` from the vector.
  pub fn (s Vec4) subtract(u Vec4[T])

  // subtract_scalar subtracts the scalar `scalar` from the vector.
  pub fn (s Vec4) subtract_scalar(scalar U)

  // sum returns a sum of all the fields.
  pub fn (s Vec4) sum() T

  // unit returns the unit vector.
  // unit vectors always have a magnitude, or length, of exactly 1.
  pub fn (s Vec4) unit() Vec4[T]

  // zero sets the `x`,`y`,`z` and `w` fields to 0.
  pub fn (s Vec4) zero()

  // vec2[T] returns a `Vec2` of type `T`, with `x` and `y` fields set.
  pub fn vec2(x T, y T) Vec2[T]

  // vec3[T] returns a `Vec3` of type `T`, with `x`,`y` and `z` fields set.
  pub fn vec3(x T, y T, z T) Vec3[T]

  // vec4[T] returns a `Vec4` of type `T`, with `x`,`y`,`z` and `w` fields set.
  pub fn vec4(x T, y T, z T, w T) Vec4[T]

  // Vec2[T] is a generic struct representing a vector in 2D space.
  pub struct Vec2 {
  pub:
    // Component 1 of the vector. Use `v.x` to access it by coordinate. Used by `zero()` and `one()`.
    x T
    // Component 2 of the vector. Use `v.y` to access it by coordinate. Used by `zero()` and `one()`.
    y T
  }

  // Vec3[T] is a generic struct representing a vector in 3D space.
  pub struct Vec3 {
  pub:
    // Component 1 of the vector. Use `v.x` to access it by coordinate. Used by `zero()` and `one()`.
    x T
    // Component 2 of the vector. Use `v.y` to access it by coordinate. Used by `zero()` and `one()`.
    y T
    // Component 3 of the vector. Use `v.z` to access it by coordinate. Used by `zero()` and `one()`.
    z T
  }

  // Vec4[T] is a generic struct representing a vector in 4D space.
  pub struct Vec4 {
  pub:
    // Component 4 of the vector. Use `v.w` to access it by coordinate. Used by `zero()` and `one()`.
    w T
    // Component 1 of the vector. Use `v.x` to access it by coordinate. Used by `zero()` and `one()`.
    x T
    // Component 2 of the vector. Use `v.y` to access it by coordinate. Used by `zero()` and `one()`.
    y T
    // Component 3 of the vector. Use `v.z` to access it by coordinate. Used by `zero()` and `one()`.
    z T
  }
