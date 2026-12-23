import "core:math/linalg"


// Linear algebra procedures useful for 3D spatial transformations.
package linalg
  // Return the magnitude, removing the sign of a negative value.
  abs :: proc(a: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Compute the inverse cosine and return the angle in radians.
  acos :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Reduce the Boolean components to one result. `all` requires every component and `any` requires at least one.
  all :: proc(x: $A/[$N]bool) -> (out: bool)
  // Convert quaternion to angle axis. Supply angles in radians.
  angle_axis_from_quaternion_f16 :: proc(q: Quaternionf16) -> (angle: f16, axis: Vector3f16)
  // Convert quaternion to angle axis. Supply angles in radians.
  angle_axis_from_quaternion_f32 :: proc(q: Quaternionf32) -> (angle: f32, axis: Vector3f32)
  // Convert quaternion to angle axis. Supply angles in radians.
  angle_axis_from_quaternion_f64 :: proc(q: Quaternionf64) -> (angle: f64, axis: Vector3f64)
  // Convert quaternion to angle. Supply angles in radians.
  angle_from_quaternion_f16 :: proc(q: Quaternionf16) -> f16
  // Convert quaternion to angle. Supply angles in radians.
  angle_from_quaternion_f32 :: proc(q: Quaternionf32) -> f32
  // Convert quaternion to angle. Supply angles in radians.
  angle_from_quaternion_f64 :: proc(q: Quaternionf64) -> f64
  // Reduce the Boolean components to one result. `all` requires every component and `any` requires at least one.
  any :: proc(x: $A/[$N]bool) -> (out: bool)
  // Convert each element to the destination scalar type while preserving the dimensions.
  array_cast :: proc(v: $A/[$N]$T, $Elem_Type: typeid) -> [N]Elem_Type
  // Compute the inverse sine and return the angle in radians.
  asin :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the inverse tangent and return the angle in radians.
  atan :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2 :: proc(y, x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Convert quaternion to axis.
  axis_from_quaternion_f16 :: proc(q: Quaternionf16) -> Vector3f16
  // Convert quaternion to axis.
  axis_from_quaternion_f32 :: proc(q: Quaternionf32) -> Vector3f32
  // Convert quaternion to axis.
  axis_from_quaternion_f64 :: proc(q: Quaternionf64) -> Vector3f64

  // Uniform cubic B-spline. Good for animations, camera paths. C2 continuity.
  b_spline :: proc(v1, v2, v3, v4: $T/[$N]$E, s: E) -> T

  // Good for shapes, fonts, vector graphics. C1 continuity.
  bezier :: proc(v1, v2, v3, v4: $T/[$N]$E, s: E) -> T

  // Catmull rom with configurable smoothing tension. Straight when scale=0.
  cardinal :: proc(v1, v2, v3, v4: $T/[$N]$E, s: E, scale: E) -> T
  // Interpolate along a Catmull–Rom spline using the adjacent control points to determine the endpoint tangents.
  catmull_rom :: proc(v1, v2, v3, v4: $T/[$N]$E, s: E) -> T
  // Round toward positive infinity to the least integer greater than or equal to the input.
  ceil :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Limit the input to the inclusive interval between the lower and upper bounds.
  clamp :: proc(x, a, b: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Limit a vector’s length while retaining its direction for nonzero vectors.
  clamp_length :: proc(v: $T/[$N]$E, a: E) -> T where IS_FLOAT(E)
  // Apply the classify operation component by component and retain the input dimensions.
  classify_array :: proc(x: $A/[$N]$T) -> (out: [N]math.Float_Class) where IS_FLOAT(T)
  // Classify single for `math.linalg`. Usage: `linalg.classify_single(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L509)
  classify_single :: proc(x: $T) -> math.Float_Class where IS_FLOAT(T)
  // Compute the cosine of the angle supplied in radians.
  cos :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))

  // Evaluates a cubic polynomial. Parameters are coefficients, not spline control points.
  cubic :: proc(v1, v2, v3, v4: $T/[$N]$E, s: E) -> T
  // Return the Euclidean distance between the two points.
  distance :: proc(p0, p1: $V/[$N]$E) -> E where IS_NUMERIC(E)
  // Apply the equal operation component by component and retain the input dimensions.
  equal_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))
  // Euclidean from polar f16 for `math.linalg`. Usage: `linalg.euclidean_from_polar_f16(polar)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2895)
  euclidean_from_polar_f16 :: proc(polar: Vector2f16) -> Vector3f16
  // Euclidean from polar f32 for `math.linalg`. Usage: `linalg.euclidean_from_polar_f32(polar)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2907)
  euclidean_from_polar_f32 :: proc(polar: Vector2f32) -> Vector3f32
  // Euclidean from polar f64 for `math.linalg`. Usage: `linalg.euclidean_from_polar_f64(polar)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2919)
  euclidean_from_polar_f64 :: proc(polar: Vector2f64) -> Vector3f64
  // Convert matrix3 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix3_f16 :: proc(m: Matrix3f16, order: Euler_Angle_Order) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix3_f32 :: proc(m: Matrix3f32, order: Euler_Angle_Order) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix3_f64 :: proc(m: Matrix3f64, order: Euler_Angle_Order) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix4_f16 :: proc(m: Matrix4f16, order: Euler_Angle_Order) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix4_f32 :: proc(m: Matrix4f32, order: Euler_Angle_Order) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_matrix4_f64 :: proc(m: Matrix4f64, order: Euler_Angle_Order) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_quaternion_f16 :: proc(m: Quaternionf16, order: Euler_Angle_Order) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_quaternion_f32 :: proc(m: Quaternionf32, order: Euler_Angle_Order) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles. The selected axis order determines the rotation sequence.
  euler_angles_from_quaternion_f64 :: proc(m: Quaternionf64, order: Euler_Angle_Order) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles xyx. Apply rotations in XYX order.
  euler_angles_xyx_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles xyz. Apply rotations in XYZ order.
  euler_angles_xyz_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles xzx. Apply rotations in XZX order.
  euler_angles_xzx_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles xzy. Apply rotations in XZY order.
  euler_angles_xzy_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles yxy. Apply rotations in YXY order.
  euler_angles_yxy_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles yxz. Apply rotations in YXZ order.
  euler_angles_yxz_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles yzx. Apply rotations in YZX order.
  euler_angles_yzx_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles yzy. Apply rotations in YZY order.
  euler_angles_yzy_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles zxy. Apply rotations in ZXY order.
  euler_angles_zxy_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles zxz. Apply rotations in ZXZ order.
  euler_angles_zxz_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles zyx. Apply rotations in ZYX order.
  euler_angles_zyx_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Convert matrix3 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix3_f16 :: proc(m: Matrix3f16) -> (t1, t2, t3: f16)
  // Convert matrix3 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix3_f32 :: proc(m: Matrix3f32) -> (t1, t2, t3: f32)
  // Convert matrix3 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix3_f64 :: proc(m: Matrix3f64) -> (t1, t2, t3: f64)
  // Convert matrix4 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix4_f16 :: proc(m: Matrix4f16) -> (t1, t2, t3: f16)
  // Convert matrix4 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix4_f32 :: proc(m: Matrix4f32) -> (t1, t2, t3: f32)
  // Convert matrix4 to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_matrix4_f64 :: proc(m: Matrix4f64) -> (t1, t2, t3: f64)
  // Convert quaternion to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_quaternion_f16 :: proc(q: Quaternionf16) -> (t1, t2, t3: f16)
  // Convert quaternion to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_quaternion_f32 :: proc(q: Quaternionf32) -> (t1, t2, t3: f32)
  // Convert quaternion to euler angles zyz. Apply rotations in ZYZ order.
  euler_angles_zyz_from_quaternion_f64 :: proc(q: Quaternionf64) -> (t1, t2, t3: f64)
  // Compute `e` raised to the input power.
  exp :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute ten raised to the given power.
  exp10 :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute two raised to the given power.
  exp2 :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Choose the orientation of the normal according to the dot product of the reference normal and incident vector.
  face_forward :: proc(N, I, N_ref: $T) -> (out: T) where IS_ARRAY(T), IS_FLOAT(ELEM_TYPE(T))
  // Round toward negative infinity to the greatest integer less than or equal to the input.
  floor :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Return the fractional part relative to the floor of the input.
  fract :: proc(x: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Apply the greater than operation component by component and retain the input dimensions.
  greater_than_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))
  // Apply the greater than equal operation component by component and retain the input dimensions.
  greater_than_equal_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))

  // Good for animation, physics sim, interpolation. C1 continuity.
  hermite :: proc(v1, t1, v2, t2: $T/[$N]$E, s: E) -> T
  // Conjugate the entries and transpose the matrix to obtain its Hermitian adjoint. Returns `conj(transpose(m))`.
  hermitian_adjoint :: proc(m: $M/matrix[$N, N]$T) -> M where intrinsics.type_is_complex(T), N >= 1
  // Construct the identity matrix with ones on the main diagonal and zeros elsewhere.
  identity_array_based_matrix :: proc($T: typeid/[$N][N]$E) -> (m: T)
  // Construct the identity matrix with ones on the main diagonal and zeros elsewhere.
  identity_matrix :: proc($T: typeid/matrix[$N, N]$E) -> T
  // Return the reciprocal of the square root. Use a strictly positive real argument for a finite real result.
  inverse_sqrt :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Check for infinite values. The result reports the test separately for each component.
  is_inf_array :: proc(x: $A/[$N]$T) -> (out: [N]bool) where IS_FLOAT(T)
  // Check for infinite values.
  is_inf_single :: proc(x: $T) -> bool where IS_FLOAT(T)
  // Check for NaN values. The result reports the test separately for each component.
  is_nan_array :: proc(x: $A/[$N]$T) -> (out: [N]bool) where IS_FLOAT(T)
  // Check for NaN values.
  is_nan_single :: proc(x: $T) -> bool where IS_FLOAT(T)
  // Interpolate linearly between the endpoints. A factor of zero selects the first and one selects the second.
  lerp :: proc(a, b, t: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Apply the less than operation component by component and retain the input dimensions.
  less_than_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))
  // Apply the less than equal operation component by component and retain the input dimensions.
  less_than_equal_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))
  // Compute the natural logarithm of the input.
  ln :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the logarithm in the requested base.
  log :: proc(x, b: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the decimal logarithm. Positive powers of ten map to their exponents.
  log10 :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the logarithm to base two. Exact powers of two have integer logarithms.
  log2 :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix1x1_adjugate :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix1x1_cofactor :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix1x1_determinant :: proc(m: $M/matrix[1, 1]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix1x1_inverse :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix1x1_inverse_transpose :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Matrix2 adjoint f16 for `math.linalg`. Usage: `linalg.matrix2_adjoint_f16(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1273)
  matrix2_adjoint_f16 :: proc(m: Matrix2f16) -> (c: Matrix2f16)
  // Matrix2 adjoint f32 for `math.linalg`. Usage: `linalg.matrix2_adjoint_f32(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1281)
  matrix2_adjoint_f32 :: proc(m: Matrix2f32) -> (c: Matrix2f32)
  // Matrix2 adjoint f64 for `math.linalg`. Usage: `linalg.matrix2_adjoint_f64(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1289)
  matrix2_adjoint_f64 :: proc(m: Matrix2f64) -> (c: Matrix2f64)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix2_determinant_f16 :: proc(m: Matrix2f16) -> f16
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix2_determinant_f32 :: proc(m: Matrix2f32) -> f32
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix2_determinant_f64 :: proc(m: Matrix2f64) -> f64
  // Convert matrix3 to matrix2.
  matrix2_from_matrix3_f16 :: proc(m: Matrix3f16) -> (r: Matrix2f16)
  // Convert matrix3 to matrix2.
  matrix2_from_matrix3_f32 :: proc(m: Matrix3f32) -> (r: Matrix2f32)
  // Convert matrix3 to matrix2.
  matrix2_from_matrix3_f64 :: proc(m: Matrix3f64) -> (r: Matrix2f64)
  // Convert matrix4 to matrix2.
  matrix2_from_matrix4_f16 :: proc(m: Matrix4f16) -> (r: Matrix2f16)
  // Convert matrix4 to matrix2.
  matrix2_from_matrix4_f32 :: proc(m: Matrix4f32) -> (r: Matrix2f32)
  // Convert matrix4 to matrix2.
  matrix2_from_matrix4_f64 :: proc(m: Matrix4f64) -> (r: Matrix2f64)
  // Convert scalar to matrix2.
  matrix2_from_scalar_f16 :: proc(f: f16) -> (m: Matrix2f16)
  // Convert scalar to matrix2.
  matrix2_from_scalar_f32 :: proc(f: f32) -> (m: Matrix2f32)
  // Convert scalar to matrix2.
  matrix2_from_scalar_f64 :: proc(f: f64) -> (m: Matrix2f64)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix2_inverse_f16 :: proc(m: Matrix2f16) -> (c: Matrix2f16)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix2_inverse_f32 :: proc(m: Matrix2f32) -> (c: Matrix2f32)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix2_inverse_f64 :: proc(m: Matrix2f64) -> (c: Matrix2f64)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix2_inverse_transpose_f16 :: proc(m: Matrix2f16) -> (c: Matrix2f16)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix2_inverse_transpose_f32 :: proc(m: Matrix2f32) -> (c: Matrix2f32)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix2_inverse_transpose_f64 :: proc(m: Matrix2f64) -> (c: Matrix2f64)
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix2_orthonormalize_f16 :: proc(m: Matrix2f16) -> (r: Matrix2f16)
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix2_orthonormalize_f32 :: proc(m: Matrix2f32) -> (r: Matrix2f32)
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix2_orthonormalize_f64 :: proc(m: Matrix2f64) -> (r: Matrix2f64)
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix2_rotate_f16 :: proc(angle_radians: f16) -> Matrix2f16
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix2_rotate_f32 :: proc(angle_radians: f32) -> Matrix2f32
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix2_rotate_f64 :: proc(angle_radians: f64) -> Matrix2f64
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix2x2_adjugate :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix2x2_cofactor :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix2x2_determinant :: proc(m: $M/matrix[2, 2]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix2x2_inverse :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix2x2_inverse_transpose :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Matrix3 adjoint f16 for `math.linalg`. Usage: `linalg.matrix3_adjoint_f16(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1470)
  matrix3_adjoint_f16 :: proc(m: Matrix3f16) -> (adjoint: Matrix3f16)
  // Matrix3 adjoint f32 for `math.linalg`. Usage: `linalg.matrix3_adjoint_f32(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1483)
  matrix3_adjoint_f32 :: proc(m: Matrix3f32) -> (adjoint: Matrix3f32)
  // Matrix3 adjoint f64 for `math.linalg`. Usage: `linalg.matrix3_adjoint_f64(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1496)
  matrix3_adjoint_f64 :: proc(m: Matrix3f64) -> (adjoint: Matrix3f64)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix3_determinant_f16 :: proc(m: Matrix3f16) -> f16
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix3_determinant_f32 :: proc(m: Matrix3f32) -> f32
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix3_determinant_f64 :: proc(m: Matrix3f64) -> f64
  // Convert derived euler angle x to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_x_f16 :: proc(angle_x: f16, angular_velocity_x: f16) -> (m: Matrix3f16)
  // Convert derived euler angle x to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_x_f32 :: proc(angle_x: f32, angular_velocity_x: f32) -> (m: Matrix3f32)
  // Convert derived euler angle x to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_x_f64 :: proc(angle_x: f64, angular_velocity_x: f64) -> (m: Matrix3f64)
  // Convert derived euler angle y to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_y_f16 :: proc(angle_y: f16, angular_velocity_y: f16) -> (m: Matrix3f16)
  // Convert derived euler angle y to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_y_f32 :: proc(angle_y: f32, angular_velocity_y: f32) -> (m: Matrix3f32)
  // Convert derived euler angle y to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_y_f64 :: proc(angle_y: f64, angular_velocity_y: f64) -> (m: Matrix3f64)
  // Convert derived euler angle z to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_z_f16 :: proc(angle_z: f16, angular_velocity_z: f16) -> (m: Matrix3f16)
  // Convert derived euler angle z to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_z_f32 :: proc(angle_z: f32, angular_velocity_z: f32) -> (m: Matrix3f32)
  // Convert derived euler angle z to matrix3. Supply angles in radians.
  matrix3_from_derived_euler_angle_z_f64 :: proc(angle_z: f64, angular_velocity_z: f64) -> (m: Matrix3f64)
  // Convert euler angle x to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_x_f16 :: proc(angle_x: f16) -> (m: Matrix3f16)
  // Convert euler angle x to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_x_f32 :: proc(angle_x: f32) -> (m: Matrix3f32)
  // Convert euler angle x to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_x_f64 :: proc(angle_x: f64) -> (m: Matrix3f64)
  // Convert euler angle y to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_y_f16 :: proc(angle_y: f16) -> (m: Matrix3f16)
  // Convert euler angle y to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_y_f32 :: proc(angle_y: f32) -> (m: Matrix3f32)
  // Convert euler angle y to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_y_f64 :: proc(angle_y: f64) -> (m: Matrix3f64)
  // Convert euler angle z to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_z_f16 :: proc(angle_z: f16) -> (m: Matrix3f16)
  // Convert euler angle z to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_z_f32 :: proc(angle_z: f32) -> (m: Matrix3f32)
  // Convert euler angle z to matrix3. Supply angles in radians.
  matrix3_from_euler_angle_z_f64 :: proc(angle_z: f64) -> (m: Matrix3f64)
  // Convert euler angles to matrix3. The selected axis order determines the rotation sequence.
  matrix3_from_euler_angles_f16 :: proc(t1, t2, t3: f16, order: Euler_Angle_Order) -> (m: Matrix3f16)
  // Convert euler angles to matrix3. The selected axis order determines the rotation sequence.
  matrix3_from_euler_angles_f32 :: proc(t1, t2, t3: f32, order: Euler_Angle_Order) -> (m: Matrix3f32)
  // Convert euler angles to matrix3. The selected axis order determines the rotation sequence.
  matrix3_from_euler_angles_f64 :: proc(t1, t2, t3: f64, order: Euler_Angle_Order) -> (m: Matrix3f64)
  // Convert euler angles xy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xy_f16 :: proc(angle_x, angle_y: f16) -> (m: Matrix3f16)
  // Convert euler angles xy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xy_f32 :: proc(angle_x, angle_y: f32) -> (m: Matrix3f32)
  // Convert euler angles xy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xy_f64 :: proc(angle_x, angle_y: f64) -> (m: Matrix3f64)
  // Convert euler angles xyx to matrix3. Apply rotations in XYX order.
  matrix3_from_euler_angles_xyx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles xyx to matrix3. Apply rotations in XYX order.
  matrix3_from_euler_angles_xyx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles xyx to matrix3. Apply rotations in XYX order.
  matrix3_from_euler_angles_xyx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles xyz to matrix3. Apply rotations in XYZ order.
  matrix3_from_euler_angles_xyz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles xyz to matrix3. Apply rotations in XYZ order.
  matrix3_from_euler_angles_xyz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles xyz to matrix3. Apply rotations in XYZ order.
  matrix3_from_euler_angles_xyz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles xz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xz_f16 :: proc(angle_x, angle_z: f16) -> (m: Matrix3f16)
  // Convert euler angles xz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xz_f32 :: proc(angle_x, angle_z: f32) -> (m: Matrix3f32)
  // Convert euler angles xz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_xz_f64 :: proc(angle_x, angle_z: f64) -> (m: Matrix3f64)
  // Convert euler angles xzx to matrix3. Apply rotations in XZX order.
  matrix3_from_euler_angles_xzx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles xzx to matrix3. Apply rotations in XZX order.
  matrix3_from_euler_angles_xzx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles xzx to matrix3. Apply rotations in XZX order.
  matrix3_from_euler_angles_xzx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles xzy to matrix3. Apply rotations in XZY order.
  matrix3_from_euler_angles_xzy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles xzy to matrix3. Apply rotations in XZY order.
  matrix3_from_euler_angles_xzy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles xzy to matrix3. Apply rotations in XZY order.
  matrix3_from_euler_angles_xzy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles yx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yx_f16 :: proc(angle_y, angle_x: f16) -> (m: Matrix3f16)
  // Convert euler angles yx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yx_f32 :: proc(angle_y, angle_x: f32) -> (m: Matrix3f32)
  // Convert euler angles yx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yx_f64 :: proc(angle_y, angle_x: f64) -> (m: Matrix3f64)
  // Convert euler angles yxy to matrix3. Apply rotations in YXY order.
  matrix3_from_euler_angles_yxy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles yxy to matrix3. Apply rotations in YXY order.
  matrix3_from_euler_angles_yxy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles yxy to matrix3. Apply rotations in YXY order.
  matrix3_from_euler_angles_yxy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles yxz to matrix3. Apply rotations in YXZ order.
  matrix3_from_euler_angles_yxz_f16 :: proc(yaw, pitch, roll: f16) -> (m: Matrix3f16)
  // Convert euler angles yxz to matrix3. Apply rotations in YXZ order.
  matrix3_from_euler_angles_yxz_f32 :: proc(yaw, pitch, roll: f32) -> (m: Matrix3f32)
  // Convert euler angles yxz to matrix3. Apply rotations in YXZ order.
  matrix3_from_euler_angles_yxz_f64 :: proc(yaw, pitch, roll: f64) -> (m: Matrix3f64)
  // Convert euler angles yz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yz_f16 :: proc(angle_y, angle_z: f16) -> (m: Matrix3f16)
  // Convert euler angles yz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yz_f32 :: proc(angle_y, angle_z: f32) -> (m: Matrix3f32)
  // Convert euler angles yz to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_yz_f64 :: proc(angle_y, angle_z: f64) -> (m: Matrix3f64)
  // Convert euler angles yzx to matrix3. Apply rotations in YZX order.
  matrix3_from_euler_angles_yzx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles yzx to matrix3. Apply rotations in YZX order.
  matrix3_from_euler_angles_yzx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles yzx to matrix3. Apply rotations in YZX order.
  matrix3_from_euler_angles_yzx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles yzy to matrix3. Apply rotations in YZY order.
  matrix3_from_euler_angles_yzy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles yzy to matrix3. Apply rotations in YZY order.
  matrix3_from_euler_angles_yzy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles yzy to matrix3. Apply rotations in YZY order.
  matrix3_from_euler_angles_yzy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles zx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zx_f16 :: proc(angle_z, angle_x: f16) -> (m: Matrix3f16)
  // Convert euler angles zx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zx_f32 :: proc(angle_z, angle_x: f32) -> (m: Matrix3f32)
  // Convert euler angles zx to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zx_f64 :: proc(angle_z, angle_x: f64) -> (m: Matrix3f64)
  // Convert euler angles zxy to matrix3. Apply rotations in ZXY order.
  matrix3_from_euler_angles_zxy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles zxy to matrix3. Apply rotations in ZXY order.
  matrix3_from_euler_angles_zxy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles zxy to matrix3. Apply rotations in ZXY order.
  matrix3_from_euler_angles_zxy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles zxz to matrix3. Apply rotations in ZXZ order.
  matrix3_from_euler_angles_zxz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles zxz to matrix3. Apply rotations in ZXZ order.
  matrix3_from_euler_angles_zxz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles zxz to matrix3. Apply rotations in ZXZ order.
  matrix3_from_euler_angles_zxz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles zy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zy_f16 :: proc(angle_z, angle_y: f16) -> (m: Matrix3f16)
  // Convert euler angles zy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zy_f32 :: proc(angle_z, angle_y: f32) -> (m: Matrix3f32)
  // Convert euler angles zy to matrix3. Supply angles in radians.
  matrix3_from_euler_angles_zy_f64 :: proc(angle_z, angle_y: f64) -> (m: Matrix3f64)
  // Convert euler angles zyx to matrix3. Apply rotations in ZYX order.
  matrix3_from_euler_angles_zyx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles zyx to matrix3. Apply rotations in ZYX order.
  matrix3_from_euler_angles_zyx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles zyx to matrix3. Apply rotations in ZYX order.
  matrix3_from_euler_angles_zyx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert euler angles zyz to matrix3. Apply rotations in ZYZ order.
  matrix3_from_euler_angles_zyz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix3f16)
  // Convert euler angles zyz to matrix3. Apply rotations in ZYZ order.
  matrix3_from_euler_angles_zyz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix3f32)
  // Convert euler angles zyz to matrix3. Apply rotations in ZYZ order.
  matrix3_from_euler_angles_zyz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix3f64)
  // Convert matrix2 to matrix3.
  matrix3_from_matrix2_f16 :: proc(m: Matrix2f16) -> (r: Matrix3f16)
  // Convert matrix2 to matrix3.
  matrix3_from_matrix2_f32 :: proc(m: Matrix2f32) -> (r: Matrix3f32)
  // Convert matrix2 to matrix3.
  matrix3_from_matrix2_f64 :: proc(m: Matrix2f64) -> (r: Matrix3f64)
  // Convert matrix4 to matrix3.
  matrix3_from_matrix4_f16 :: proc(m: Matrix4f16) -> (r: Matrix3f16)
  // Convert matrix4 to matrix3.
  matrix3_from_matrix4_f32 :: proc(m: Matrix4f32) -> (r: Matrix3f32)
  // Convert matrix4 to matrix3.
  matrix3_from_matrix4_f64 :: proc(m: Matrix4f64) -> (r: Matrix3f64)
  // Convert quaternion to matrix3.
  matrix3_from_quaternion_f16 :: proc(q: Quaternionf16) -> (m: Matrix3f16)
  // Convert quaternion to matrix3.
  matrix3_from_quaternion_f32 :: proc(q: Quaternionf32) -> (m: Matrix3f32)
  // Convert quaternion to matrix3.
  matrix3_from_quaternion_f64 :: proc(q: Quaternionf64) -> (m: Matrix3f64)
  // Convert scalar to matrix3.
  matrix3_from_scalar_f16 :: proc(f: f16) -> (m: Matrix3f16)
  // Convert scalar to matrix3.
  matrix3_from_scalar_f32 :: proc(f: f32) -> (m: Matrix3f32)
  // Convert scalar to matrix3.
  matrix3_from_scalar_f64 :: proc(f: f64) -> (m: Matrix3f64)
  // Convert yaw pitch roll to matrix3.
  matrix3_from_yaw_pitch_roll_f16 :: proc(yaw, pitch, roll: f16) -> (m: Matrix3f16)
  // Convert yaw pitch roll to matrix3.
  matrix3_from_yaw_pitch_roll_f32 :: proc(yaw, pitch, roll: f32) -> (m: Matrix3f32)
  // Convert yaw pitch roll to matrix3.
  matrix3_from_yaw_pitch_roll_f64 :: proc(yaw, pitch, roll: f64) -> (m: Matrix3f64)
  // Orthogonalize the basis using the Gram–Schmidt process. Start with linearly independent vectors.
  matrix3_gram_schmidt :: proc(m: matrix[3, 3]$E, $A, $B, $C: int) -> (r: matrix[3, 3]E)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix3_inverse_f16 :: proc(m: Matrix3f16) -> Matrix3f16
  // Compute the multiplicative inverse. The input must be invertible.
  matrix3_inverse_f32 :: proc(m: Matrix3f32) -> Matrix3f32
  // Compute the multiplicative inverse. The input must be invertible.
  matrix3_inverse_f64 :: proc(m: Matrix3f64) -> Matrix3f64
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix3_inverse_transpose_f16 :: proc(m: Matrix3f16) -> (p: Matrix3f16)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix3_inverse_transpose_f32 :: proc(m: Matrix3f32) -> (p: Matrix3f32)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix3_inverse_transpose_f64 :: proc(m: Matrix3f64) -> (p: Matrix3f64)
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix3_look_at_f16 :: proc(eye, centre, up: Vector3f16) -> Matrix3f16
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix3_look_at_f32 :: proc(eye, centre, up: Vector3f32) -> Matrix3f32
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix3_look_at_f64 :: proc(eye, centre, up: Vector3f64) -> Matrix3f64
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix3_orthonormalize_f16 :: proc(m: Matrix3f16) -> Matrix3f16
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix3_orthonormalize_f32 :: proc(m: Matrix3f32) -> Matrix3f32
  // Convert the basis to mutually perpendicular unit vectors. The original directions must be linearly independent.
  matrix3_orthonormalize_f64 :: proc(m: Matrix3f64) -> Matrix3f64
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix3_rotate_f16 :: proc(angle_radians: f16, v: Vector3f16) -> (rot: Matrix3f16)
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix3_rotate_f32 :: proc(angle_radians: f32, v: Vector3f32) -> (rot: Matrix3f32)
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix3_rotate_f64 :: proc(angle_radians: f64, v: Vector3f64) -> (rot: Matrix3f64)
  // Apply a scale factor along each coordinate axis.
  matrix3_scale_f16 :: proc(s: Vector3f16) -> (m: Matrix3f16)
  // Apply a scale factor along each coordinate axis.
  matrix3_scale_f32 :: proc(s: Vector3f32) -> (m: Matrix3f32)
  // Apply a scale factor along each coordinate axis.
  matrix3_scale_f64 :: proc(s: Vector3f64) -> (m: Matrix3f64)
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix3x3_adjugate :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix3x3_cofactor :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix3x3_determinant :: proc(m: $M/matrix[3, 3]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix3x3_inverse :: proc(x: $M/matrix[3, 3]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix3x3_inverse_transpose :: proc(x: $M/matrix[3, 3]$T) -> (y: M)
  // Matrix4 adjoint f16 for `math.linalg`. Usage: `linalg.matrix4_adjoint_f16(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1887)
  matrix4_adjoint_f16 :: proc(m: Matrix4f16) -> (adjoint: Matrix4f16)
  // Matrix4 adjoint f32 for `math.linalg`. Usage: `linalg.matrix4_adjoint_f32(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1896)
  matrix4_adjoint_f32 :: proc(m: Matrix4f32) -> (adjoint: Matrix4f32)
  // Matrix4 adjoint f64 for `math.linalg`. Usage: `linalg.matrix4_adjoint_f64(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1905)
  matrix4_adjoint_f64 :: proc(m: Matrix4f64) -> (adjoint: Matrix4f64)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix4_cofactor_f16 :: proc(m: Matrix4f16, c, r: int) -> f16
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix4_cofactor_f32 :: proc(m: Matrix4f32, c, r: int) -> f32
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix4_cofactor_f64 :: proc(m: Matrix4f64, c, r: int) -> f64
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix4_determinant_f16 :: proc(m: Matrix4f16) -> (determinant: f16)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix4_determinant_f32 :: proc(m: Matrix4f32) -> (determinant: f32)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix4_determinant_f64 :: proc(m: Matrix4f64) -> (determinant: f64)
  // Convert derived euler angle x to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_x_f16 :: proc(angle_x: f16, angular_velocity_x: f16) -> (m: Matrix4f16)
  // Convert derived euler angle x to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_x_f32 :: proc(angle_x: f32, angular_velocity_x: f32) -> (m: Matrix4f32)
  // Convert derived euler angle x to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_x_f64 :: proc(angle_x: f64, angular_velocity_x: f64) -> (m: Matrix4f64)
  // Convert derived euler angle y to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_y_f16 :: proc(angle_y: f16, angular_velocity_y: f16) -> (m: Matrix4f16)
  // Convert derived euler angle y to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_y_f32 :: proc(angle_y: f32, angular_velocity_y: f32) -> (m: Matrix4f32)
  // Convert derived euler angle y to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_y_f64 :: proc(angle_y: f64, angular_velocity_y: f64) -> (m: Matrix4f64)
  // Convert derived euler angle z to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_z_f16 :: proc(angle_z: f16, angular_velocity_z: f16) -> (m: Matrix4f16)
  // Convert derived euler angle z to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_z_f32 :: proc(angle_z: f32, angular_velocity_z: f32) -> (m: Matrix4f32)
  // Convert derived euler angle z to matrix4. Supply angles in radians.
  matrix4_from_derived_euler_angle_z_f64 :: proc(angle_z: f64, angular_velocity_z: f64) -> (m: Matrix4f64)
  // Convert euler angle x to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_x_f16 :: proc(angle_x: f16) -> (m: Matrix4f16)
  // Convert euler angle x to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_x_f32 :: proc(angle_x: f32) -> (m: Matrix4f32)
  // Convert euler angle x to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_x_f64 :: proc(angle_x: f64) -> (m: Matrix4f64)
  // Convert euler angle y to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_y_f16 :: proc(angle_y: f16) -> (m: Matrix4f16)
  // Convert euler angle y to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_y_f32 :: proc(angle_y: f32) -> (m: Matrix4f32)
  // Convert euler angle y to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_y_f64 :: proc(angle_y: f64) -> (m: Matrix4f64)
  // Convert euler angle z to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_z_f16 :: proc(angle_z: f16) -> (m: Matrix4f16)
  // Convert euler angle z to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_z_f32 :: proc(angle_z: f32) -> (m: Matrix4f32)
  // Convert euler angle z to matrix4. Supply angles in radians.
  matrix4_from_euler_angle_z_f64 :: proc(angle_z: f64) -> (m: Matrix4f64)
  // Convert euler angles to matrix4. The selected axis order determines the rotation sequence.
  matrix4_from_euler_angles_f16 :: proc(t1, t2, t3: f16, order: Euler_Angle_Order) -> (m: Matrix4f16)
  // Convert euler angles to matrix4. The selected axis order determines the rotation sequence.
  matrix4_from_euler_angles_f32 :: proc(t1, t2, t3: f32, order: Euler_Angle_Order) -> (m: Matrix4f32)
  // Convert euler angles to matrix4. The selected axis order determines the rotation sequence.
  matrix4_from_euler_angles_f64 :: proc(t1, t2, t3: f64, order: Euler_Angle_Order) -> (m: Matrix4f64)
  // Convert euler angles xy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xy_f16 :: proc(angle_x, angle_y: f16) -> (m: Matrix4f16)
  // Convert euler angles xy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xy_f32 :: proc(angle_x, angle_y: f32) -> (m: Matrix4f32)
  // Convert euler angles xy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xy_f64 :: proc(angle_x, angle_y: f64) -> (m: Matrix4f64)
  // Convert euler angles xyx to matrix4. Apply rotations in XYX order.
  matrix4_from_euler_angles_xyx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles xyx to matrix4. Apply rotations in XYX order.
  matrix4_from_euler_angles_xyx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles xyx to matrix4. Apply rotations in XYX order.
  matrix4_from_euler_angles_xyx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles xyz to matrix4. Apply rotations in XYZ order.
  matrix4_from_euler_angles_xyz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles xyz to matrix4. Apply rotations in XYZ order.
  matrix4_from_euler_angles_xyz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles xyz to matrix4. Apply rotations in XYZ order.
  matrix4_from_euler_angles_xyz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles xz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xz_f16 :: proc(angle_x, angle_z: f16) -> (m: Matrix4f16)
  // Convert euler angles xz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xz_f32 :: proc(angle_x, angle_z: f32) -> (m: Matrix4f32)
  // Convert euler angles xz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_xz_f64 :: proc(angle_x, angle_z: f64) -> (m: Matrix4f64)
  // Convert euler angles xzx to matrix4. Apply rotations in XZX order.
  matrix4_from_euler_angles_xzx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles xzx to matrix4. Apply rotations in XZX order.
  matrix4_from_euler_angles_xzx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles xzx to matrix4. Apply rotations in XZX order.
  matrix4_from_euler_angles_xzx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles xzy to matrix4. Apply rotations in XZY order.
  matrix4_from_euler_angles_xzy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles xzy to matrix4. Apply rotations in XZY order.
  matrix4_from_euler_angles_xzy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles xzy to matrix4. Apply rotations in XZY order.
  matrix4_from_euler_angles_xzy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles yx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yx_f16 :: proc(angle_y, angle_x: f16) -> (m: Matrix4f16)
  // Convert euler angles yx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yx_f32 :: proc(angle_y, angle_x: f32) -> (m: Matrix4f32)
  // Convert euler angles yx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yx_f64 :: proc(angle_y, angle_x: f64) -> (m: Matrix4f64)
  // Convert euler angles yxy to matrix4. Apply rotations in YXY order.
  matrix4_from_euler_angles_yxy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles yxy to matrix4. Apply rotations in YXY order.
  matrix4_from_euler_angles_yxy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles yxy to matrix4. Apply rotations in YXY order.
  matrix4_from_euler_angles_yxy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles yxz to matrix4. Apply rotations in YXZ order.
  matrix4_from_euler_angles_yxz_f16 :: proc(yaw, pitch, roll: f16) -> (m: Matrix4f16)
  // Convert euler angles yxz to matrix4. Apply rotations in YXZ order.
  matrix4_from_euler_angles_yxz_f32 :: proc(yaw, pitch, roll: f32) -> (m: Matrix4f32)
  // Convert euler angles yxz to matrix4. Apply rotations in YXZ order.
  matrix4_from_euler_angles_yxz_f64 :: proc(yaw, pitch, roll: f64) -> (m: Matrix4f64)
  // Convert euler angles yz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yz_f16 :: proc(angle_y, angle_z: f16) -> (m: Matrix4f16)
  // Convert euler angles yz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yz_f32 :: proc(angle_y, angle_z: f32) -> (m: Matrix4f32)
  // Convert euler angles yz to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_yz_f64 :: proc(angle_y, angle_z: f64) -> (m: Matrix4f64)
  // Convert euler angles yzx to matrix4. Apply rotations in YZX order.
  matrix4_from_euler_angles_yzx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles yzx to matrix4. Apply rotations in YZX order.
  matrix4_from_euler_angles_yzx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles yzx to matrix4. Apply rotations in YZX order.
  matrix4_from_euler_angles_yzx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles yzy to matrix4. Apply rotations in YZY order.
  matrix4_from_euler_angles_yzy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles yzy to matrix4. Apply rotations in YZY order.
  matrix4_from_euler_angles_yzy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles yzy to matrix4. Apply rotations in YZY order.
  matrix4_from_euler_angles_yzy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles zx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zx_f16 :: proc(angle_z, angle_x: f16) -> (m: Matrix4f16)
  // Convert euler angles zx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zx_f32 :: proc(angle_z, angle_x: f32) -> (m: Matrix4f32)
  // Convert euler angles zx to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zx_f64 :: proc(angle_z, angle_x: f64) -> (m: Matrix4f64)
  // Convert euler angles zxy to matrix4. Apply rotations in ZXY order.
  matrix4_from_euler_angles_zxy_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles zxy to matrix4. Apply rotations in ZXY order.
  matrix4_from_euler_angles_zxy_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles zxy to matrix4. Apply rotations in ZXY order.
  matrix4_from_euler_angles_zxy_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles zxz to matrix4. Apply rotations in ZXZ order.
  matrix4_from_euler_angles_zxz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles zxz to matrix4. Apply rotations in ZXZ order.
  matrix4_from_euler_angles_zxz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles zxz to matrix4. Apply rotations in ZXZ order.
  matrix4_from_euler_angles_zxz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles zy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zy_f16 :: proc(angle_z, angle_y: f16) -> (m: Matrix4f16)
  // Convert euler angles zy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zy_f32 :: proc(angle_z, angle_y: f32) -> (m: Matrix4f32)
  // Convert euler angles zy to matrix4. Supply angles in radians.
  matrix4_from_euler_angles_zy_f64 :: proc(angle_z, angle_y: f64) -> (m: Matrix4f64)
  // Convert euler angles zyx to matrix4. Apply rotations in ZYX order.
  matrix4_from_euler_angles_zyx_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles zyx to matrix4. Apply rotations in ZYX order.
  matrix4_from_euler_angles_zyx_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles zyx to matrix4. Apply rotations in ZYX order.
  matrix4_from_euler_angles_zyx_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert euler angles zyz to matrix4. Apply rotations in ZYZ order.
  matrix4_from_euler_angles_zyz_f16 :: proc(t1, t2, t3: f16) -> (m: Matrix4f16)
  // Convert euler angles zyz to matrix4. Apply rotations in ZYZ order.
  matrix4_from_euler_angles_zyz_f32 :: proc(t1, t2, t3: f32) -> (m: Matrix4f32)
  // Convert euler angles zyz to matrix4. Apply rotations in ZYZ order.
  matrix4_from_euler_angles_zyz_f64 :: proc(t1, t2, t3: f64) -> (m: Matrix4f64)
  // Convert matrix2 to matrix4.
  matrix4_from_matrix2_f16 :: proc(m: Matrix2f16) -> (r: Matrix4f16)
  // Convert matrix2 to matrix4.
  matrix4_from_matrix2_f32 :: proc(m: Matrix2f32) -> (r: Matrix4f32)
  // Convert matrix2 to matrix4.
  matrix4_from_matrix2_f64 :: proc(m: Matrix2f64) -> (r: Matrix4f64)
  // Convert matrix3 to matrix4.
  matrix4_from_matrix3_f16 :: proc(m: Matrix3f16) -> (r: Matrix4f16)
  // Convert matrix3 to matrix4.
  matrix4_from_matrix3_f32 :: proc(m: Matrix3f32) -> (r: Matrix4f32)
  // Convert matrix3 to matrix4.
  matrix4_from_matrix3_f64 :: proc(m: Matrix3f64) -> (r: Matrix4f64)
  // Convert quaternion to matrix4.
  matrix4_from_quaternion_f16 :: proc(q: Quaternionf16) -> (m: Matrix4f16)
  // Convert quaternion to matrix4.
  matrix4_from_quaternion_f32 :: proc(q: Quaternionf32) -> (m: Matrix4f32)
  // Convert quaternion to matrix4.
  matrix4_from_quaternion_f64 :: proc(q: Quaternionf64) -> (m: Matrix4f64)
  // Convert scalar to matrix4.
  matrix4_from_scalar_f16 :: proc(f: f16) -> (m: Matrix4f16)
  // Convert scalar to matrix4.
  matrix4_from_scalar_f32 :: proc(f: f32) -> (m: Matrix4f32)
  // Convert scalar to matrix4.
  matrix4_from_scalar_f64 :: proc(f: f64) -> (m: Matrix4f64)
  // Convert trs to matrix4.
  matrix4_from_trs_f16 :: proc(t: Vector3f16, r: Quaternionf16, s: Vector3f16) -> Matrix4f16
  // Convert trs to matrix4.
  matrix4_from_trs_f32 :: proc(t: Vector3f32, r: Quaternionf32, s: Vector3f32) -> Matrix4f32
  // Convert trs to matrix4.
  matrix4_from_trs_f64 :: proc(t: Vector3f64, r: Quaternionf64, s: Vector3f64) -> Matrix4f64
  // Convert yaw pitch roll to matrix4.
  matrix4_from_yaw_pitch_roll_f16 :: proc(yaw, pitch, roll: f16) -> (m: Matrix4f16)
  // Convert yaw pitch roll to matrix4.
  matrix4_from_yaw_pitch_roll_f32 :: proc(yaw, pitch, roll: f32) -> (m: Matrix4f32)
  // Convert yaw pitch roll to matrix4.
  matrix4_from_yaw_pitch_roll_f64 :: proc(yaw, pitch, roll: f64) -> (m: Matrix4f64)
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_infinite_perspective_f16 :: proc(fovy, aspect, near: f16, flip_z_axis := true) -> (m: Matrix4f16)
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_infinite_perspective_f32 :: proc(fovy, aspect, near: f32, flip_z_axis := true) -> (m: Matrix4f32)
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_infinite_perspective_f64 :: proc(fovy, aspect, near: f64, flip_z_axis := true) -> (m: Matrix4f64)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix4_inverse_f16 :: proc(m: Matrix4f16) -> Matrix4f16
  // Compute the multiplicative inverse. The input must be invertible.
  matrix4_inverse_f32 :: proc(m: Matrix4f32) -> Matrix4f32
  // Compute the multiplicative inverse. The input must be invertible.
  matrix4_inverse_f64 :: proc(m: Matrix4f64) -> Matrix4f64
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix4_inverse_transpose_f16 :: proc(m: Matrix4f16) -> (inverse_transpose: Matrix4f16)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix4_inverse_transpose_f32 :: proc(m: Matrix4f32) -> (inverse_transpose: Matrix4f32)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix4_inverse_transpose_f64 :: proc(m: Matrix4f64) -> (inverse_transpose: Matrix4f64)
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix4_look_at_f16 :: proc(eye, centre, up: Vector3f16, flip_z_axis := true) -> (m: Matrix4f16)
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix4_look_at_f32 :: proc(eye, centre, up: Vector3f32, flip_z_axis := true) -> (m: Matrix4f32)
  // Build a view transform from the eye position, target and up direction. Avoid a viewing direction parallel to the up vector.
  matrix4_look_at_f64 :: proc(eye, centre, up: Vector3f64, flip_z_axis := true) -> (m: Matrix4f64)
  // Convert fru to matrix4 look at.
  matrix4_look_at_from_fru_f16 :: proc(eye, f, r, u: Vector3f16, flip_z_axis := true) -> (m: Matrix4f16)
  // Convert fru to matrix4 look at.
  matrix4_look_at_from_fru_f32 :: proc(eye, f, r, u: Vector3f32, flip_z_axis := true) -> (m: Matrix4f32)
  // Convert fru to matrix4 look at.
  matrix4_look_at_from_fru_f64 :: proc(eye, f, r, u: Vector3f64, flip_z_axis := true) -> (m: Matrix4f64)
  // Matrix4 minor f16 for `math.linalg`. Usage: `linalg.matrix4_minor_f16(m, c, r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1816)
  matrix4_minor_f16 :: proc(m: Matrix4f16, c, r: int) -> f16
  // Matrix4 minor f32 for `math.linalg`. Usage: `linalg.matrix4_minor_f32(m, c, r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1828)
  matrix4_minor_f32 :: proc(m: Matrix4f32, c, r: int) -> f32
  // Matrix4 minor f64 for `math.linalg`. Usage: `linalg.matrix4_minor_f64(m, c, r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1840)
  matrix4_minor_f64 :: proc(m: Matrix4f64, c, r: int) -> f64
  // Matrix4 orientation f16 for `math.linalg`. Usage: `linalg.matrix4_orientation_f16(normal, up)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2855)
  matrix4_orientation_f16 :: proc(normal, up: Vector3f16) -> Matrix4f16
  // Matrix4 orientation f32 for `math.linalg`. Usage: `linalg.matrix4_orientation_f32(normal, up)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2866)
  matrix4_orientation_f32 :: proc(normal, up: Vector3f32) -> Matrix4f32
  // Matrix4 orientation f64 for `math.linalg`. Usage: `linalg.matrix4_orientation_f64(normal, up)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2877)
  matrix4_orientation_f64 :: proc(normal, up: Vector3f64) -> Matrix4f64
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_perspective_f16 :: proc(fovy, aspect, near, far: f16, flip_z_axis := true) -> (m: Matrix4f16)
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_perspective_f32 :: proc(fovy, aspect, near, far: f32, flip_z_axis := true) -> (m: Matrix4f32)
  // Build a perspective projection from a field of view, aspect ratio and clipping parameters.
  matrix4_perspective_f64 :: proc(fovy, aspect, near, far: f64, flip_z_axis := true) -> (m: Matrix4f64)
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix4_rotate_f16 :: proc(angle_radians: f16, v: Vector3f16) -> Matrix4f16
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix4_rotate_f32 :: proc(angle_radians: f32, v: Vector3f32) -> Matrix4f32
  // Construct a rotation about the specified axis. Supply the rotation angle in radians.
  matrix4_rotate_f64 :: proc(angle_radians: f64, v: Vector3f64) -> Matrix4f64
  // Apply a scale factor along each coordinate axis.
  matrix4_scale_f16 :: proc(v: Vector3f16) -> (m: Matrix4f16)
  // Apply a scale factor along each coordinate axis.
  matrix4_scale_f32 :: proc(v: Vector3f32) -> (m: Matrix4f32)
  // Apply a scale factor along each coordinate axis.
  matrix4_scale_f64 :: proc(v: Vector3f64) -> (m: Matrix4f64)
  // Apply a positional offset without changing the orientation of the coordinate axes.
  matrix4_translate_f16 :: proc(v: Vector3f16) -> Matrix4f16
  // Apply a positional offset without changing the orientation of the coordinate axes.
  matrix4_translate_f32 :: proc(v: Vector3f32) -> Matrix4f32
  // Apply a positional offset without changing the orientation of the coordinate axes.
  matrix4_translate_f64 :: proc(v: Vector3f64) -> Matrix4f64
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix4x4_adjugate :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix4x4_cofactor :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix4x4_determinant :: proc(m: $M/matrix[4, 4]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix4x4_inverse :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix4x4_inverse_transpose :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix5x5_adjugate :: proc(x: $M/matrix[5, 5]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix5x5_cofactor :: proc(x: $M/matrix[5, 5]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix5x5_determinant :: proc(m: $M/matrix[5, 5]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix5x5_inverse :: proc(x: $M/matrix[5, 5]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix5x5_inverse_transpose :: proc(x: $M/matrix[5, 5]$T) -> (y: M)
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix6x6_adjugate :: proc(x: $M/matrix[6, 6]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix6x6_cofactor :: proc(x: $M/matrix[6, 6]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix6x6_determinant :: proc(m: $M/matrix[6, 6]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix6x6_inverse :: proc(x: $M/matrix[6, 6]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix6x6_inverse_transpose :: proc(x: $M/matrix[6, 6]$T) -> (y: M)
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix7x7_adjugate :: proc(x: $M/matrix[7, 7]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix7x7_cofactor :: proc(x: $M/matrix[7, 7]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix7x7_determinant :: proc(m: $M/matrix[7, 7]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix7x7_inverse :: proc(x: $M/matrix[7, 7]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix7x7_inverse_transpose :: proc(x: $M/matrix[7, 7]$T) -> (y: M)
  // Form the transpose of the cofactor matrix. Dividing by a nonzero determinant yields the inverse.
  matrix8x8_adjugate :: proc(x: $M/matrix[8, 8]$T) -> (y: M)
  // Compute the signed minors of the matrix, using alternating signs by row and column.
  matrix8x8_cofactor :: proc(x: $M/matrix[8, 8]$T) -> (y: M)
  // Compute the determinant of the square matrix. A zero determinant means the matrix is singular.
  matrix8x8_determinant :: proc(m: $M/matrix[8, 8]$T) -> (det: T)
  // Compute the multiplicative inverse. The input must be invertible.
  matrix8x8_inverse :: proc(x: $M/matrix[8, 8]$T) -> (y: M)
  // Compute the transpose of the inverse matrix. Useful for transforming surface normals under nonuniform scale.
  matrix8x8_inverse_transpose :: proc(x: $M/matrix[8, 8]$T) -> (y: M)
  // Matrix adjugate general for `math.linalg`. Usage: `linalg.matrix_adjugate_general(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L755)
  matrix_adjugate_general :: proc(x: $M/matrix[$N, N]$T) -> (y: M) where N >= 2
  // Convert each element to the destination scalar type while preserving the dimensions.
  matrix_cast :: proc(v: $A/matrix[$M, $N]$T, $Elem_Type: typeid) -> (w: matrix[M, N]Elem_Type)
  // Matrix cofactor general for `math.linalg`. Usage: `linalg.matrix_cofactor_general(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L878)
  matrix_cofactor_general :: proc(x: $M/matrix[$N, N]$T) -> (y: M) where N >= 2
  // Multiply corresponding matrix entries independently. Both operands must have the same dimensions.
  matrix_comp_mul :: proc(a, b: $M/matrix[$I, $J]$E) -> (c: M)
  // Matrix determinant generic for `math.linalg`. When `pivot_val == 0`, returns `0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L614)
  matrix_determinant_generic :: proc(a: $M/matrix[$N, N]$T) -> T
  // Invert the square matrix using gauss jordan decomposition. The matrix must be nonsingular.
  matrix_inverse_gauss_jordan :: proc(A: $M/matrix[$N, N]$T) -> (b: M, non_singular: bool)
  // Invert the square matrix using lu decomposition decomposition. The matrix must be nonsingular.
  matrix_inverse_lu_decomposition :: proc(A: $M/matrix[$N, N]$T) -> (b: M, non_singular: bool)
  // Matrix minor for `math.linalg`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L542)
  matrix_minor :: proc(m: $M/matrix[$N, N]$T, #any_int row, column: int) -> (minor: T) where N > 1
  // Multiply using row-by-column products. The inner dimensions of the operands must agree.
  matrix_mul :: proc(a, b: $M/matrix[$N, N]$E) -> (c: M)
  // Multiply using row-by-column products. The inner dimensions of the operands must agree.
  matrix_mul_differ :: proc(a: $A/matrix[$I, $J]$E, b: $B/matrix[J, $K]E) -> (c: matrix[I, K]E)
  // Multiply using row-by-column products. The inner dimensions of the operands must agree.
  matrix_mul_vector :: proc(a: $A/matrix[$I, $J]$E, b: $B/[J]E) -> (c: B)
  // Matrix ortho3d f16 for `math.linalg`. Usage: `linalg.matrix_ortho3d_f16(left, right, bottom, top, near, far, flip_z_axis)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2317)
  matrix_ortho3d_f16 :: proc(left, right, bottom, top, near, far: f16, flip_z_axis := true) -> (m: Matrix4f16)
  // Matrix ortho3d f32 for `math.linalg`. Usage: `linalg.matrix_ortho3d_f32(left, right, bottom, top, near, far, flip_z_axis)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2333)
  matrix_ortho3d_f32 :: proc(left, right, bottom, top, near, far: f32, flip_z_axis := true) -> (m: Matrix4f32)
  // Matrix ortho3d f64 for `math.linalg`. Usage: `linalg.matrix_ortho3d_f64(left, right, bottom, top, near, far, flip_z_axis)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2349)
  matrix_ortho3d_f64 :: proc(left, right, bottom, top, near, far: f64, flip_z_axis := true) -> (m: Matrix4f64)

  // Moore-Penrose Pseudo-Inverse
  matrix_pseudo_inverse :: proc(A: $M/matrix[$R, $C]$T) -> (B: matrix[C, R]T, not_singular: bool)
  // Convert matrix to pointer. Returns `&m[0, 0]`.
  matrix_to_ptr :: proc(m: ^$A/matrix[$I, $J]$E) -> ^E where IS_NUMERIC(E), I > 0, J > 0
  // Maximum double for `math.linalg`. Usage: `linalg.max_double(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L72)
  max_double :: proc(a, b: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Maximum single for `math.linalg`. Usage: `linalg.max_single(a)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L84)
  max_single :: proc(a: $T) -> (out: ELEM_TYPE(T)) where IS_NUMERIC(ELEM_TYPE(T))
  // Returns `max_double(a, max_double(b, c))`.
  max_triple :: proc(a, b, c: $T) -> T where IS_NUMERIC(ELEM_TYPE(T))
  // Minimum double for `math.linalg`. Usage: `linalg.min_double(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L32)
  min_double :: proc(a, b: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Minimum single for `math.linalg`. Usage: `linalg.min_single(a)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L44)
  min_single :: proc(a: $T) -> (out: ELEM_TYPE(T)) where IS_NUMERIC(ELEM_TYPE(T))
  // Returns `min_double(a, min_double(b, c))`.
  min_triple :: proc(a, b, c: $T) -> T where IS_NUMERIC(ELEM_TYPE(T))
  // Mix for `math.linalg`. Usage: `linalg.mix(a, b, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L167)
  mix :: proc(a, b, t: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Mod for `math.linalg`. Usage: `linalg.mod(x, m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L449)
  mod :: proc(x, m: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Not for `math.linalg`. Usage: `linalg.not(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L602)
  not :: proc(x: $A/[$N]bool) -> (out: A)
  // Apply the not equal operation component by component and retain the input dimensions.
  not_equal_array :: proc(x, y: $A/[$N]$T) -> (out: [N]bool) where IS_ARRAY(A), IS_FLOAT(ELEM_TYPE(A))
  // Convert quaternion to pitch.
  pitch_from_quaternion_f16 :: proc(q: Quaternionf16) -> f16
  // Convert quaternion to pitch.
  pitch_from_quaternion_f32 :: proc(q: Quaternionf32) -> f32
  // Convert quaternion to pitch.
  pitch_from_quaternion_f64 :: proc(q: Quaternionf64) -> f64
  // Convert quaternion to pitch yaw roll.
  pitch_yaw_roll_from_quaternion_f16 :: proc(q: Quaternionf16) -> (pitch, yaw, roll: f16)
  // Convert quaternion to pitch yaw roll.
  pitch_yaw_roll_from_quaternion_f32 :: proc(q: Quaternionf32) -> (pitch, yaw, roll: f32)
  // Convert quaternion to pitch yaw roll.
  pitch_yaw_roll_from_quaternion_f64 :: proc(q: Quaternionf64) -> (pitch, yaw, roll: f64)
  // Polar from euclidean f16 for `math.linalg`. Usage: `linalg.polar_from_euclidean_f16(euclidean)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2938)
  polar_from_euclidean_f16 :: proc(euclidean: Vector3f16) -> Vector3f16
  // Polar from euclidean f32 for `math.linalg`. Usage: `linalg.polar_from_euclidean_f32(euclidean)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2949)
  polar_from_euclidean_f32 :: proc(euclidean: Vector3f32) -> Vector3f32
  // Polar from euclidean f64 for `math.linalg`. Usage: `linalg.polar_from_euclidean_f64(euclidean)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L2960)
  polar_from_euclidean_f64 :: proc(euclidean: Vector3f64) -> Vector3f64
  // Raise the base to the supplied exponent.
  pow :: proc(x, e: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Projection for `math.linalg`. Usage: `linalg.projection(x, normal)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L205)
  projection :: proc(x, normal: $T/[$N]$E) -> T where IS_NUMERIC(E)
  // Quaternion128 angle between for `math.linalg`. Usage: `linalg.quaternion128_angle_between(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L311)
  quaternion128_angle_between :: proc(a, b: $Q/quaternion128) -> f32
  // Returns `a.w*b.w + a.x*b.x + a.y*b.y + a.z*b.z`.
  quaternion128_dot :: proc(a, b: $T/quaternion128) -> (c: f32)
  // Multiply rotations as quaternions. Changing operand order generally changes the composed rotation.
  quaternion128_mul_vector3 :: proc(q: $Q/quaternion128, v: $V/[3]$F/f32) -> V
  // Quaternion256 angle between for `math.linalg`. Usage: `linalg.quaternion256_angle_between(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L315)
  quaternion256_angle_between :: proc(a, b: $Q/quaternion256) -> f64
  // Returns `a.w*b.w + a.x*b.x + a.y*b.y + a.z*b.z`.
  quaternion256_dot :: proc(a, b: $T/quaternion256) -> (c: f64)
  // Multiply rotations as quaternions. Changing operand order generally changes the composed rotation.
  quaternion256_mul_vector3 :: proc(q: $Q/quaternion256, v: $V/[3]$F/f64) -> V
  // Quaternion64 angle between for `math.linalg`. Usage: `linalg.quaternion64_angle_between(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L307)
  quaternion64_angle_between :: proc(a, b: $Q/quaternion64) -> f16
  // Returns `a.w*b.w + a.x*b.x + a.y*b.y + a.z*b.z`.
  quaternion64_dot :: proc(a, b: $T/quaternion64) -> (c: f16)
  // Multiply rotations as quaternions. Changing operand order generally changes the composed rotation.
  quaternion64_mul_vector3 :: proc(q: $Q/quaternion64, v: $V/[3]$F/f16) -> V
  // Quaternion angle axis f16 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L477)
  quaternion_angle_axis_f16 :: proc(angle_radians: f16, axis: Vector3f16) -> (q: Quaternionf16)
  // Quaternion angle axis f32 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L487)
  quaternion_angle_axis_f32 :: proc(angle_radians: f32, axis: Vector3f32) -> (q: Quaternionf32)
  // Quaternion angle axis f64 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L497)
  quaternion_angle_axis_f64 :: proc(angle_radians: f64, axis: Vector3f64) -> (q: Quaternionf64)
  // Quaternion between two vector3 f16 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1107)
  quaternion_between_two_vector3_f16 :: proc(from, to: Vector3f16) -> (q: Quaternionf16)
  // Quaternion between two vector3 f32 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1129)
  quaternion_between_two_vector3_f32 :: proc(from, to: Vector3f32) -> (q: Quaternionf32)
  // Quaternion between two vector3 f64 for `math.linalg`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L1151)
  quaternion_between_two_vector3_f64 :: proc(from, to: Vector3f64) -> (q: Quaternionf64)
  // Quaternion cross for `math.linalg`. Updates `q3.w`, `q3.x` and `q3.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L109)
  quaternion_cross :: proc(q1, q2: $Q) -> (q3: Q) where IS_QUATERNION(Q)
  // Convert euler angle x to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_x_f16 :: proc(angle_x: f16) -> (q: Quaternionf16)
  // Convert euler angle x to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_x_f32 :: proc(angle_x: f32) -> (q: Quaternionf32)
  // Convert euler angle x to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_x_f64 :: proc(angle_x: f64) -> (q: Quaternionf64)
  // Convert euler angle y to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_y_f16 :: proc(angle_y: f16) -> (q: Quaternionf16)
  // Convert euler angle y to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_y_f32 :: proc(angle_y: f32) -> (q: Quaternionf32)
  // Convert euler angle y to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_y_f64 :: proc(angle_y: f64) -> (q: Quaternionf64)
  // Convert euler angle z to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_z_f16 :: proc(angle_z: f16) -> (q: Quaternionf16)
  // Convert euler angle z to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_z_f32 :: proc(angle_z: f32) -> (q: Quaternionf32)
  // Convert euler angle z to quaternion. Supply angles in radians.
  quaternion_from_euler_angle_z_f64 :: proc(angle_z: f64) -> (q: Quaternionf64)
  // Convert euler angles to quaternion. The selected axis order determines the rotation sequence.
  quaternion_from_euler_angles_f16 :: proc(t1, t2, t3: f16, order: Euler_Angle_Order) -> Quaternionf16
  // Convert euler angles to quaternion. The selected axis order determines the rotation sequence.
  quaternion_from_euler_angles_f32 :: proc(t1, t2, t3: f32, order: Euler_Angle_Order) -> Quaternionf32
  // Convert euler angles to quaternion. The selected axis order determines the rotation sequence.
  quaternion_from_euler_angles_f64 :: proc(t1, t2, t3: f64, order: Euler_Angle_Order) -> Quaternionf64
  // Convert forward and up to quaternion.
  quaternion_from_forward_and_up_f16 :: proc(forward, up: Vector3f16) -> Quaternionf16
  // Convert forward and up to quaternion.
  quaternion_from_forward_and_up_f32 :: proc(forward, up: Vector3f32) -> Quaternionf32
  // Convert forward and up to quaternion.
  quaternion_from_forward_and_up_f64 :: proc(forward, up: Vector3f64) -> Quaternionf64
  // Convert matrix3 to quaternion.
  quaternion_from_matrix3_f16 :: proc(m: Matrix3f16) -> (q: Quaternionf16)
  // Convert matrix3 to quaternion.
  quaternion_from_matrix3_f32 :: proc(m: Matrix3f32) -> (q: Quaternionf32)
  // Convert matrix3 to quaternion.
  quaternion_from_matrix3_f64 :: proc(m: Matrix3f64) -> (q: Quaternionf64)
  // Convert matrix4 to quaternion.
  quaternion_from_matrix4_f16 :: proc(m: Matrix4f16) -> (q: Quaternionf16)
  // Convert matrix4 to quaternion.
  quaternion_from_matrix4_f32 :: proc(m: Matrix4f32) -> (q: Quaternionf32)
  // Convert matrix4 to quaternion.
  quaternion_from_matrix4_f64 :: proc(m: Matrix4f64) -> (q: Quaternionf64)
  // Convert pitch yaw roll to quaternion.
  quaternion_from_pitch_yaw_roll_f16 :: proc(pitch, yaw, roll: f16) -> Quaternionf16
  // Convert pitch yaw roll to quaternion.
  quaternion_from_pitch_yaw_roll_f32 :: proc(pitch, yaw, roll: f32) -> Quaternionf32
  // Convert pitch yaw roll to quaternion.
  quaternion_from_pitch_yaw_roll_f64 :: proc(pitch, yaw, roll: f64) -> Quaternionf64
  // Convert scalar to quaternion.
  quaternion_from_scalar_f16 :: proc(f: f16) -> (q: Quaternionf16)
  // Convert scalar to quaternion.
  quaternion_from_scalar_f32 :: proc(f: f32) -> (q: Quaternionf32)
  // Convert scalar to quaternion.
  quaternion_from_scalar_f64 :: proc(f: f64) -> (q: Quaternionf64)
  // Invert the square matrix using quaternion inverse decomposition. The matrix must be nonsingular.
  quaternion_inverse :: proc(q: $Q) -> Q where IS_QUATERNION(Q)
  // Returns `math.sqrt(dot(q, q))`.
  quaternion_length :: proc(q: $Q) -> intrinsics.type_elem_type(Q) where IS_QUATERNION(Q)
  // Returns `dot(q, q)`.
  quaternion_length2 :: proc(q: $Q) -> intrinsics.type_elem_type(Q) where IS_QUATERNION(Q)
  // Returns `quaternion_from_matrix3(matrix3_look_at(eye, centre, up))`.
  quaternion_look_at_f16 :: proc(eye, centre: Vector3f16, up: Vector3f16) -> Quaternionf16
  // Returns `quaternion_from_matrix3(matrix3_look_at(eye, centre, up))`.
  quaternion_look_at_f32 :: proc(eye, centre: Vector3f32, up: Vector3f32) -> Quaternionf32
  // Returns `quaternion_from_matrix3(matrix3_look_at(eye, centre, up))`.
  quaternion_look_at_f64 :: proc(eye, centre: Vector3f64, up: Vector3f64) -> Quaternionf64
  // Multiply rotations as quaternions. Changing operand order generally changes the composed rotation.
  quaternion_mul_quaternion :: proc(q1, q2: $Q) -> Q where IS_QUATERNION(Q)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_nlerp_f16 :: proc(a, b: Quaternionf16, t: f16) -> (c: Quaternionf16)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_nlerp_f32 :: proc(a, b: Quaternionf32, t: f32) -> (c: Quaternionf32)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_nlerp_f64 :: proc(a, b: Quaternionf64, t: f64) -> (c: Quaternionf64)
  // Divide by the length to obtain a unit value. Check for zero length before normalizing.
  quaternion_normalize :: proc(q: $Q) -> Q  where IS_QUATERNION(Q)
  // Returns `q / Q(length(q))`.
  quaternion_normalize_unchecked :: proc(q: $Q) -> Q where IS_QUATERNION(Q)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_slerp_f16 :: proc(x, y: Quaternionf16, t: f16) -> (q: Quaternionf16)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_slerp_f32 :: proc(x, y: Quaternionf32, t: f32) -> (q: Quaternionf32)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  quaternion_slerp_f64 :: proc(x, y: Quaternionf64, t: f64) -> (q: Quaternionf64)
  // Quaternion squad f16 for `math.linalg`. Usage: `linalg.quaternion_squad_f16(q1, q2, s1, s2, h)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L897)
  quaternion_squad_f16 :: proc(q1, q2, s1, s2: Quaternionf16, h: f16) -> Quaternionf16
  // Quaternion squad f32 for `math.linalg`. Usage: `linalg.quaternion_squad_f32(q1, q2, s1, s2, h)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L902)
  quaternion_squad_f32 :: proc(q1, q2, s1, s2: Quaternionf32, h: f32) -> Quaternionf32
  // Quaternion squad f64 for `math.linalg`. Usage: `linalg.quaternion_squad_f64(q1, q2, s1, s2, h)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/specific.odin#L907)
  quaternion_squad_f64 :: proc(q1, q2, s1, s2: Quaternionf64, h: f64) -> Quaternionf64
  // Compute a reflected direction from the incident direction and a unit surface normal.
  reflect :: proc(I, N: $T) -> (out: T) where IS_ARRAY(T), IS_FLOAT(ELEM_TYPE(T))
  // Compute the transmitted direction using the surface normal and the ratio of refractive indices.
  refract :: proc(I, Normal: $V/[$N]$E, eta: E) -> (out: V) where IS_ARRAY(V), IS_FLOAT(ELEM_TYPE(V))
  // Convert quaternion to roll.
  roll_from_quaternion_f16 :: proc(q: Quaternionf16) -> f16
  // Convert quaternion to roll.
  roll_from_quaternion_f32 :: proc(q: Quaternionf32) -> f32
  // Convert quaternion to roll.
  roll_from_quaternion_f64 :: proc(q: Quaternionf64) -> f64
  // Round the input to a nearest integer value.
  round :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Returns `clamp(x, 0.0, 1.0)`.
  saturate :: proc(x: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Returns `a * b`.
  scalar_cross :: proc(a, b: $T) -> T where IS_FLOAT(T), !IS_ARRAY(T)
  // Returns `a * b`.
  scalar_dot :: proc(a, b: $T) -> T where IS_FLOAT(T), !IS_ARRAY(T)
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f32_swizzle1 :: proc(f: f32, c0: Scalar_Components) -> f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f32_swizzle2 :: proc(f: f32, c0, c1: Scalar_Components) -> Vector2f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f32_swizzle3 :: proc(f: f32, c0, c1, c2: Scalar_Components) -> Vector3f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f32_swizzle4 :: proc(f: f32, c0, c1, c2, c3: Scalar_Components) -> Vector4f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f64_swizzle1 :: proc(f: f64, c0: Scalar_Components) -> f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f64_swizzle2 :: proc(f: f64, c0, c1: Scalar_Components) -> Vector2f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f64_swizzle3 :: proc(f: f64, c0, c1, c2: Scalar_Components) -> Vector3f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  scalar_f64_swizzle4 :: proc(f: f64, c0, c1, c2, c3: Scalar_Components) -> Vector4f64
  // Compute the signed volume spanned by the three input vectors.
  scalar_triple_product :: proc(a, b, c: $T/[$N]$E) -> E where IS_NUMERIC(E)
  // Sign for `math.linalg`. Usage: `linalg.sign(a)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/extended.odin#L126)
  sign :: proc(a: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Compute the sine of the angle supplied in radians.
  sin :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Interpolate smoothly between the endpoints while keeping values outside the interval clamped.
  smootherstep :: proc(e0, e1, x: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Interpolate smoothly between the endpoints while keeping values outside the interval clamped.
  smoothstep :: proc(e0, e1, x: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Compute the principal square root. A negative real input has no real square root.
  sqrt :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Return zero below the edge and one at or above the edge.
  step :: proc(e, x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Compute the tangent of the angle supplied in radians.
  tan :: proc(x: $T) -> (out: T) where IS_FLOAT(ELEM_TYPE(T))
  // Convert radians to degrees. A half turn maps from π to 180.
  to_degrees :: proc(radians: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Convert degrees to radians. A half turn maps from 180 to π.
  to_radians :: proc(degrees: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Sum the diagonal entries of the matrix.
  trace :: proc(m: $M/matrix[$N, N]$T) -> (trace: T)
  // Discard the fractional part, rounding toward zero.
  trunc :: proc(x: $T) -> (out: T) where IS_NUMERIC(ELEM_TYPE(T))
  // Returns `(x - a) / (b - a)`.
  unlerp :: proc(a, b, x: $T) -> T where IS_FLOAT(ELEM_TYPE(T))
  // Construct a perpendicular direction to the given vector. A zero input does not define a direction.
  vector2_orthogonal :: proc(v: $V/[2]$E) -> V where !IS_ARRAY(E), IS_FLOAT(E)
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f32_swizzle1 :: proc(v: Vector2f32, c0: Vector2_Components) -> f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f32_swizzle2 :: proc(v: Vector2f32, c0, c1: Vector2_Components) -> Vector2f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f32_swizzle3 :: proc(v: Vector2f32, c0, c1, c2: Vector2_Components) -> Vector3f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f32_swizzle4 :: proc(v: Vector2f32, c0, c1, c2, c3: Vector2_Components) -> Vector4f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f64_swizzle1 :: proc(v: Vector2f64, c0: Vector2_Components) -> f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f64_swizzle2 :: proc(v: Vector2f64, c0, c1: Vector2_Components) -> Vector2f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f64_swizzle3 :: proc(v: Vector2f64, c0, c1, c2: Vector2_Components) -> Vector3f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector2f64_swizzle4 :: proc(v: Vector2f64, c0, c1, c2, c3: Vector2_Components) -> Vector4f64
  // Convert vector3 linear to srgb f16.
  vector3_linear_to_srgb_f16 :: proc(col: Vector3f16) -> Vector3f16
  // Convert vector3 linear to srgb f32.
  vector3_linear_to_srgb_f32 :: proc(col: Vector3f32) -> Vector3f32
  // Convert vector3 linear to srgb f64.
  vector3_linear_to_srgb_f64 :: proc(col: Vector3f64) -> Vector3f64
  // Construct a perpendicular direction to the given vector. A zero input does not define a direction.
  vector3_orthogonal :: proc(v: $V/[3]$E) -> V where !IS_ARRAY(E), IS_FLOAT(E)
  // Returns `normalize(x - y * dot(y, x))`.
  vector3_orthonormalize_f16 :: proc(x, y: Vector3f16) -> (z: Vector3f16)
  // Returns `normalize(x - y * dot(y, x))`.
  vector3_orthonormalize_f32 :: proc(x, y: Vector3f32) -> (z: Vector3f32)
  // Returns `normalize(x - y * dot(y, x))`.
  vector3_orthonormalize_f64 :: proc(x, y: Vector3f64) -> (z: Vector3f64)
  // Convert vector3 srgb to linear f16.
  vector3_srgb_to_linear_f16 :: proc(col: Vector3f16) -> Vector3f16
  // Convert vector3 srgb to linear f32.
  vector3_srgb_to_linear_f32 :: proc(col: Vector3f32) -> Vector3f32
  // Convert vector3 srgb to linear f64.
  vector3_srgb_to_linear_f64 :: proc(col: Vector3f64) -> Vector3f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f32_swizzle1 :: proc(v: Vector3f32, c0: Vector3_Components) -> f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f32_swizzle2 :: proc(v: Vector3f32, c0, c1: Vector3_Components) -> Vector2f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f32_swizzle3 :: proc(v: Vector3f32, c0, c1, c2: Vector3_Components) -> Vector3f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f32_swizzle4 :: proc(v: Vector3f32, c0, c1, c2, c3: Vector3_Components) -> Vector4f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f64_swizzle1 :: proc(v: Vector3f64, c0: Vector3_Components) -> f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f64_swizzle2 :: proc(v: Vector3f64, c0, c1: Vector3_Components) -> Vector2f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f64_swizzle3 :: proc(v: Vector3f64, c0, c1, c2: Vector3_Components) -> Vector3f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector3f64_swizzle4 :: proc(v: Vector3f64, c0, c1, c2, c3: Vector3_Components) -> Vector4f64
  // Convert vector4 hsl to RGB f16.
  vector4_hsl_to_rgb_f16 :: proc(h, s, l: f16, a: f16 = 1) -> Vector4f16
  // Convert vector4 hsl to RGB f32.
  vector4_hsl_to_rgb_f32 :: proc(h, s, l: f32, a: f32 = 1) -> Vector4f32
  // Convert vector4 hsl to RGB f64.
  vector4_hsl_to_rgb_f64 :: proc(h, s, l: f64, a: f64 = 1) -> Vector4f64
  // Convert vector4 linear to srgb f16.
  vector4_linear_to_srgb_f16 :: proc(col: Vector4f16) -> Vector4f16
  // Convert vector4 linear to srgb f32.
  vector4_linear_to_srgb_f32 :: proc(col: Vector4f32) -> Vector4f32
  // Convert vector4 linear to srgb f64.
  vector4_linear_to_srgb_f64 :: proc(col: Vector4f64) -> Vector4f64
  // Convert vector4 RGB to hsl f16.
  vector4_rgb_to_hsl_f16 :: proc(col: Vector4f16) -> Vector4f16
  // Convert vector4 RGB to hsl f32.
  vector4_rgb_to_hsl_f32 :: proc(col: Vector4f32) -> Vector4f32
  // Convert vector4 RGB to hsl f64.
  vector4_rgb_to_hsl_f64 :: proc(col: Vector4f64) -> Vector4f64
  // Convert vector4 srgb to linear f16.
  vector4_srgb_to_linear_f16 :: proc(col: Vector4f16) -> Vector4f16
  // Convert vector4 srgb to linear f32.
  vector4_srgb_to_linear_f32 :: proc(col: Vector4f32) -> Vector4f32
  // Convert vector4 srgb to linear f64.
  vector4_srgb_to_linear_f64 :: proc(col: Vector4f64) -> Vector4f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f32_swizzle1 :: proc(v: Vector4f32, c0: Vector4_Components) -> f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f32_swizzle2 :: proc(v: Vector4f32, c0, c1: Vector4_Components) -> Vector2f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f32_swizzle3 :: proc(v: Vector4f32, c0, c1, c2: Vector4_Components) -> Vector3f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f32_swizzle4 :: proc(v: Vector4f32, c0, c1, c2, c3: Vector4_Components) -> Vector4f32
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f64_swizzle1 :: proc(v: Vector4f64, c0: Vector4_Components) -> f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f64_swizzle2 :: proc(v: Vector4f64, c0, c1: Vector4_Components) -> Vector2f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f64_swizzle3 :: proc(v: Vector4f64, c0, c1, c2: Vector4_Components) -> Vector3f64
  // Select vector components by index in the requested order. Indices may repeat to duplicate a component.
  vector4f64_swizzle4 :: proc(v: Vector4f64, c0, c1, c2, c3: Vector4_Components) -> Vector4f64
  // Return the angle between two nonzero vectors in radians.
  vector_angle_between :: proc(a, b: $V/[$N]$E) -> E
  // Returns `a[0]*b[1] - b[0]*a[1]`.
  vector_cross2 :: proc(a, b: $T/[2]$E) -> E where IS_NUMERIC(E)
  // Returns `a.yzx*b.zxy - b.yzx*a.zxy`.
  vector_cross3 :: proc(a, b: $T/[3]$E) -> (c: T) where IS_NUMERIC(E)
  // Compute the sum of corresponding component products. A zero result indicates perpendicular nonzero vectors.
  vector_dot :: proc(a, b: $T/[$N]$E) -> (c: E) where IS_NUMERIC(E)
  // Return the magnitude or squared magnitude respectively. Use squared magnitudes for distance comparisons.
  vector_length :: proc(v: $T/[$N]$E) -> E where IS_FLOAT(E)
  // Return the magnitude or squared magnitude respectively. Use squared magnitudes for distance comparisons.
  vector_length2 :: proc(v: $T/[$N]$E) -> E where IS_NUMERIC(E)
  // Divide by the length to obtain a unit value. Check for zero length before normalizing.
  vector_normalize :: proc(v: $T/[$N]$E) -> T where IS_FLOAT(E)
  // Returns `v / length(v)`.
  vector_normalize_unchecked :: proc(v: $T/[$N]$E) -> T where IS_FLOAT(E)
  // Interpolate between two orientations. Spherical interpolation follows the rotation arc while normalized linear interpolation renormalizes a linear blend.
  vector_slerp :: proc(x, y: $T/[$N]$E, a: E) -> T
  // Convert vector to pointer. Returns `&v[0]`.
  vector_to_ptr :: proc(v: ^$V/[$N]$E) -> ^E where IS_NUMERIC(E), N > 0
  // Vector triple product for `math.linalg`. Usage: `linalg.vector_triple_product(a, b, c)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/general.odin#L182)
  vector_triple_product :: proc(a, b, c: $T/[$N]$E) -> T where IS_NUMERIC(E)
  // Convert quaternion to yaw.
  yaw_from_quaternion_f16 :: proc(q: Quaternionf16) -> f16
  // Convert quaternion to yaw.
  yaw_from_quaternion_f32 :: proc(q: Quaternionf32) -> f32
  // Convert quaternion to yaw.
  yaw_from_quaternion_f64 :: proc(q: Quaternionf64) -> f64
