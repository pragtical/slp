import "core:math/linalg/hlsl"

// Use `import "core:math/linalg/hlsl"` for hlsl support. The module provides `adjugate_matrix1x1`, `adjugate_matrix2x2`, `adjugate_matrix3x3` and `adjugate_matrix4x4`.
package math_linalg_hlsl
  // Adjugate matrix1x1 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.adjugate_matrix1x1(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2063)
  adjugate_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Adjugate matrix2x2 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.adjugate_matrix2x2(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2069)
  adjugate_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Adjugate matrix3x3 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.adjugate_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2078)
  adjugate_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Adjugate matrix4x4 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.adjugate_matrix4x4(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2092)
  adjugate_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Asuint double for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.asuint_double(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2495)
  asuint_double :: proc(v: double) -> (lowbits, highbits: uint)
  // Asuint double2 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.asuint_double2(v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2500)
  asuint_double2 :: proc(v: double2) -> (lowbits, highbits: uint2)
  // Cofactor matrix1x1 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.cofactor_matrix1x1(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2104)
  cofactor_matrix1x1 :: proc(x: $M/matrix[1, 1]$T) -> (y: M)
  // Cofactor matrix2x2 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.cofactor_matrix2x2(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2110)
  cofactor_matrix2x2 :: proc(x: $M/matrix[2, 2]$T) -> (y: M)
  // Cofactor matrix3x3 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.cofactor_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2119)
  cofactor_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (y: M)
  // Cofactor matrix4x4 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.cofactor_matrix4x4(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2134)
  cofactor_matrix4x4 :: proc(x: $M/matrix[4, 4]$T) -> (y: M)
  // Returns `m[0, 0]`.
  determinant_matrix1x1 :: proc(m: $M/matrix[1, 1]$T) -> (det: T)
  // Returns `m[0, 0]*m[1, 1] - m[0, 1]*m[1, 0]`.
  determinant_matrix2x2 :: proc(m: $M/matrix[2, 2]$T) -> (det: T)
  // Determinant matrix3x3 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.determinant_matrix3x3(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2044)
  determinant_matrix3x3 :: proc(m: $M/matrix[3, 3]$T) -> (det: T)
  // Determinant matrix4x4 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.determinant_matrix4x4(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2051)
  determinant_matrix4x4 :: proc(m: $M/matrix[4, 4]$T) -> (det: T)
  // Frac double for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.frac_double(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L130)
  frac_double :: proc(x: double) -> double
  // Frac float for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.frac_float(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L85)
  frac_float :: proc(x: float) -> float
  // Frac half for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.frac_half(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L41)
  frac_half :: proc(x: half) -> half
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
  // Matrix minor for `math.linalg.hlsl`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L2019)
  matrix_minor :: proc(m: $M/matrix[$N, N]$T, #any_int row, column: int) -> (minor: T) where N > 1
  // Refract double for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_double(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1547)
  refract_double :: proc(i, n, eta: double) -> double
  // Refract double2 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_double2(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1596)
  refract_double2 :: proc(i, n: double2, eta: double) -> double2
  // Refract double3 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_double3(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1603)
  refract_double3 :: proc(i, n: double3, eta: double) -> double3
  // Refract double4 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_double4(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1610)
  refract_double4 :: proc(i, n: double4, eta: double) -> double4
  // Compute the transmitted direction using the surface normal and the ratio of refractive indices.
  refract_float :: proc(i, n, eta: float) -> float
  // Compute the transmitted direction using the surface normal and the ratio of refractive indices.
  refract_float2 :: proc(i, n: float2, eta: float) -> float2
  // Compute the transmitted direction using the surface normal and the ratio of refractive indices.
  refract_float3 :: proc(i, n: float3, eta: float) -> float3
  // Compute the transmitted direction using the surface normal and the ratio of refractive indices.
  refract_float4 :: proc(i, n: float4, eta: float) -> float4
  // Refract half for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_half(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1533)
  refract_half :: proc(i, n, eta: half) -> half
  // Refract half2 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_half2(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1554)
  refract_half2 :: proc(i, n: half2, eta: half) -> half2
  // Refract half3 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_half3(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1561)
  refract_half3 :: proc(i, n: half3, eta: half) -> half3
  // Refract half4 for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.refract_half4(i, n, eta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl.odin#L1568)
  refract_half4 :: proc(i, n: half4, eta: half) -> half4
  // Round double for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.round_double(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L119)
  round_double :: proc(x: double) -> double
  // Round float for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.round_float(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L74)
  round_float :: proc(x: float) -> float
  // Round half for `math.linalg.hlsl`. Usage: `math_linalg_hlsl.round_half(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/linalg/hlsl/linalg_hlsl_math.odin#L30)
  round_half :: proc(x: half) -> half
  // Sum the diagonal entries of the matrix.
  trace :: proc(m: $M/matrix[$N, N]$T) -> (trace: T)
