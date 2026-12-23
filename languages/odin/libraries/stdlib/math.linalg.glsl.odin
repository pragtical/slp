import "core:math/linalg/glsl"

// Use `import "core:math/linalg/glsl"` for glsl support. The module provides `adjugate_matrix1x1`, `adjugate_matrix2x2`, `adjugate_matrix3x3` and `adjugate_matrix4x4`.
package math_linalg_glsl
  // Adjugate matrix1x1 for `math.linalg.glsl`. Usage: `math_linalg_glsl.adjugate_matrix1x1(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1985)
  adjugate_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Adjugate matrix2x2 for `math.linalg.glsl`. Usage: `math_linalg_glsl.adjugate_matrix2x2(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1991)
  adjugate_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Adjugate matrix3x3 for `math.linalg.glsl`. Usage: `math_linalg_glsl.adjugate_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2000)
  adjugate_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Adjugate matrix4x4 for `math.linalg.glsl`. Usage: `math_linalg_glsl.adjugate_matrix4x4(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2014)
  adjugate_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Cofactor matrix1x1 for `math.linalg.glsl`. Usage: `math_linalg_glsl.cofactor_matrix1x1(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2026)
  cofactor_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Cofactor matrix2x2 for `math.linalg.glsl`. Usage: `math_linalg_glsl.cofactor_matrix2x2(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2032)
  cofactor_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Cofactor matrix3x3 for `math.linalg.glsl`. Usage: `math_linalg_glsl.cofactor_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2041)
  cofactor_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Cofactor matrix4x4 for `math.linalg.glsl`. Usage: `math_linalg_glsl.cofactor_matrix4x4(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L2056)
  cofactor_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Returns `m[0, 0]`.
  determinant_matrix1x1 :: proc(m: $M/matrix[1, 1]$T) -> (det: T)
  // Returns `m[0, 0]*m[1, 1] - m[0, 1]*m[1, 0]`.
  determinant_matrix2x2 :: proc(m: $M/matrix[2, 2]$T) -> (det: T)
  // Determinant matrix3x3 for `math.linalg.glsl`. Usage: `math_linalg_glsl.determinant_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1966)
  determinant_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (det: T)
  // Determinant matrix4x4 for `math.linalg.glsl`. Usage: `math_linalg_glsl.determinant_matrix4x4(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1973)
  determinant_matrix4x4 :: proc(m: $M/matrix[4, 4]$T) -> (det: T)
  // Dmat4 from dquat for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4FromDquat(q)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1613)
  dmat4FromDquat :: proc(q: dquat) -> (m: dmat4)
  // Dmat4 look at for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4LookAt(eye, centre, up)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1541)
  dmat4LookAt :: proc(eye, centre, up: dvec3) -> (m: dmat4)
  // Dmat4 orientation for `math.linalg.glsl`. When `normal == up`, returns `1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1596)
  dmat4Orientation :: proc(normal, up: dvec3) -> dmat4
  // Dmat4 ortho3d for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4Ortho3d(left, right, bottom, top, near, far)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1530)
  dmat4Ortho3d :: proc(left, right, bottom, top, near, far: f64) -> (m: dmat4)
  // Dmat4 perspective for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4Perspective(fovy, aspect, near, far)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1510)
  dmat4Perspective :: proc(fovy, aspect, near, far: f64) -> (m: dmat4)
  // Dmat4 perspective infinite for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4PerspectiveInfinite(fovy, aspect, near)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1520)
  dmat4PerspectiveInfinite :: proc(fovy, aspect, near: f64) -> (m: dmat4)
  // Dmat4 rotate for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4Rotate(v, radians)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1555)
  dmat4Rotate :: proc(v: dvec3, radians: f64) -> (rot: dmat4)
  // Dmat4 scale for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4Scale(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1588)
  dmat4Scale :: proc(v: dvec3) -> (m: dmat4)
  // Dmat4 translate for `math.linalg.glsl`. Usage: `math_linalg_glsl.dmat4Translate(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1582)
  dmat4Translate :: proc(v: dvec3) -> (m: dmat4)
  // Dquat axis angle for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1764)
  dquatAxisAngle :: proc(axis: dvec3, radians: f64) -> (q: dquat)
  // Returns `dquatFromdMat3(dmat3(m))`.
  dquatFromDmat4 :: proc(m: dmat4) -> (q: dquat)
  // Dquat fromd mat3 for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1814)
  dquatFromdMat3 :: proc(m: dmat3) -> (q: dquat)
  // Dquat mul dvec3 for `math.linalg.glsl`. Usage: `math_linalg_glsl.dquatMulDvec3(q, v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1869)
  dquatMulDvec3 :: proc(q: dquat, v: dvec3) -> dvec3
  // Dquat nlerp for `math.linalg.glsl`. Updates `c.w`, `c.x` and `c.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1774)
  dquatNlerp :: proc(a, b: dquat, t: f64) -> (c: dquat)
  // Dquat slerp for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1787)
  dquatSlerp :: proc(x, y: dquat, t: f64) -> (q: dquat)
  // Return the fractional part relative to the floor of the input.
  fract_f32 :: proc(x: f32) -> f32
  // Return the fractional part relative to the floor of the input.
  fract_f64 :: proc(x: f64) -> f64
  // Conjugate the entries and transpose the matrix to obtain its Hermitian adjoint. Returns `conj(transpose(m))`.
  hermitian_adjoint :: proc(m: $M/matrix[$N, N]$T) -> M where intrinsics.type_is_complex(T), N >= 1
  // Invert the square matrix using inverse matrix1x1 decomposition. The matrix must be nonsingular.
  inverse_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Invert the square matrix using inverse matrix2x2 decomposition. The matrix must be nonsingular.
  inverse_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Invert the square matrix using inverse matrix3x3 decomposition. The matrix must be nonsingular.
  inverse_matrix3x3 :: proc(x: $M/matrix[3, 3]$T) -> (y: M)
  // Invert the square matrix using inverse matrix4x4 decomposition. The matrix must be nonsingular.
  inverse_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Invert the square matrix using inverse transpose matrix1x1 decomposition. The matrix must be nonsingular.
  inverse_transpose_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Invert the square matrix using inverse transpose matrix2x2 decomposition. The matrix must be nonsingular.
  inverse_transpose_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Invert the square matrix using inverse transpose matrix3x3 decomposition. The matrix must be nonsingular.
  inverse_transpose_matrix3x3 :: proc(x: $M/matrix[3, 3]$T) -> (y: M)
  // Invert the square matrix using inverse transpose matrix4x4 decomposition. The matrix must be nonsingular.
  inverse_transpose_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Mat4 from quat for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4FromQuat(q)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1480)
  mat4FromQuat :: proc(q: quat) -> (m: mat4)
  // Mat4 look at for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4LookAt(eye, centre, up)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1408)
  mat4LookAt :: proc(eye, centre, up: vec3) -> (m: mat4)
  // Mat4 orientation for `math.linalg.glsl`. When `normal == up`, returns `1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1463)
  mat4Orientation :: proc(normal, up: vec3) -> mat4
  // Mat4 ortho3d for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4Ortho3d(left, right, bottom, top, near, far)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1397)
  mat4Ortho3d :: proc(left, right, bottom, top, near, far: f32) -> (m: mat4)
  // Mat4 perspective for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4Perspective(fovy, aspect, near, far)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1377)
  mat4Perspective :: proc(fovy, aspect, near, far: f32) -> (m: mat4)
  // Mat4 perspective infinite for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4PerspectiveInfinite(fovy, aspect, near)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1387)
  mat4PerspectiveInfinite :: proc(fovy, aspect, near: f32) -> (m: mat4)
  // Mat4 rotate for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4Rotate(v, radians)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1422)
  mat4Rotate :: proc(v: vec3, radians: f32) -> (rot: mat4)
  // Mat4 scale for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4Scale(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1455)
  mat4Scale :: proc(v: vec3) -> (m: mat4)
  // Mat4 translate for `math.linalg.glsl`. Usage: `math_linalg_glsl.mat4Translate(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1449)
  mat4Translate :: proc(v: vec3) -> (m: mat4)
  // Matrix minor for `math.linalg.glsl`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1941)
  matrix_minor :: proc(m: $M/matrix[$N, N]$T, #any_int row, column: int) -> (minor: T) where N > 1
  // Quat axis angle for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1652)
  quatAxisAngle :: proc(axis: vec3, radians: f32) -> (q: quat)
  // Quat from mat3 for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1702)
  quatFromMat3 :: proc(m: mat3) -> (q: quat)
  // Returns `quatFromMat3(mat3(m))`.
  quatFromMat4 :: proc(m: mat4) -> (q: quat)
  // Quat mul vec3 for `math.linalg.glsl`. Usage: `math_linalg_glsl.quatMulVec3(q, v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1757)
  quatMulVec3 :: proc(q: quat, v: vec3) -> vec3
  // Quat nlerp for `math.linalg.glsl`. Updates `c.w`, `c.x` and `c.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1662)
  quatNlerp :: proc(a, b: quat, t: f32) -> (c: quat)
  // Quat slerp for `math.linalg.glsl`. Updates `q.w`, `q.x` and `q.y`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/glsl/linalg_glsl.odin#L1675)
  quatSlerp :: proc(x, y: quat, t: f32) -> (q: quat)
  // Sum the diagonal entries of the matrix.
  trace :: proc(m: $M/matrix[$N, N]$T) -> (trace: T)
