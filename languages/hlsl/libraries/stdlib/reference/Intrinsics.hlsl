/// Swizzles and scales components of the 4D vector xto compensate for the lack of UBYTE4 support in some hardware. Minimum shader model: 1¹.
int4 D3DCOLORtoUBYTE4(in float4 x);

/// Returns the number of render-target samples. Minimum shader model: 4.
uint GetRenderTargetSampleCount();

/// Returns a sample position (x,y) for a given sample index. Minimum shader model: 4.
float2 GetRenderTargetSamplePosition(in int s);

/// Terminates the current draw or dispatch call being executed. Minimum shader model: 4.
void abort();

/// Absolute value (per component). Minimum shader model: 1¹. The result matches argument 1.
T1 abs(in numeric x);

/// Returns the arccosine of each component of x. Minimum shader model: 1¹. The result matches argument 1.
T1 acos(in float_like x);

/// Test if all components of x are nonzero. Minimum shader model: 1¹.
bool all(in any x);

/// Blocks execution of all threads in a group until all memory accesses have been completed. Minimum shader model: 5.
void AllMemoryBarrier();

/// Blocks execution of all threads in a group until all memory accesses have been completed and all threads in the group have reached this call. Minimum shader model: 5.
void AllMemoryBarrierWithGroupSync();

/// Test if any component of x is nonzero. Minimum shader model: 1¹.
bool any(in any x);

/// Reinterprets a cast value into a double. Minimum shader model: 5.
double asdouble(in uint x, in uint y);

/// Convert the input type to a float. Minimum shader model: 4.
float asfloat(in numeric32_only x);

/// Use `asfloat16(in numeric16_only x)` to obtain `float16_t`.
float16_t asfloat16(in numeric16_only x);

/// Use `asint16(in numeric16_only x)` to obtain `int16_t`.
int16_t asint16(in numeric16_only x);

/// Returns the arcsine of each component of x. Minimum shader model: 1¹. The result matches argument 1.
T1 asin(in float_like x);

/// Convert the input type to an integer. Minimum shader model: 4.
int asint(in numeric32_only x);

/// Convert the input type to an unsigned integer. Minimum shader model: 4.
void asuint(in double d, out uint x, out uint y);

/// Convert the input type to an unsigned integer. Minimum shader model: 4.
uint asuint(in numeric32_only x);

/// Use `asuint16(in numeric16_only x)` to obtain `uint16_t`.
uint16_t asuint16(in numeric16_only x);

/// Returns the arctangent of x. Minimum shader model: 1¹. The result matches argument 1.
T1 atan(in float_like x);

/// Returns the arctangent of two values (x,y). Minimum shader model: 1¹. The result matches argument 1.
T1 atan2(in float_like x, in T1 y);

/// Returns the smallest integer which is greater than or equal to x. Minimum shader model: 1¹. The result matches argument 1.
T1 ceil(in float_like x);

/// Clamps x to the range \[min, max\]. Minimum shader model: 1¹. The result matches argument 1.
T1 clamp(in numeric x, in T1 min, in T1 max);

/// Discards the current pixel, if any component of x is less than zero. Minimum shader model: 1¹.
void clip(in float x);

/// Returns the cosine of x. Minimum shader model: 1¹. The result matches argument 1.
T1 cos(in float_like x);

/// Returns the hyperbolic cosine of x. Minimum shader model: 1¹. The result matches argument 1.
T1 cosh(in float_like x);

/// Counts the number of bits (per component) in the input integer. Minimum shader model: 5.
uint countbits(in any_int x);

/// Returns the cross product of two 3D vectors. Minimum shader model: 1¹. The result matches argument 1.
T1 cross(in float_like3 a, in T1 b);

/// Returns the partial derivative of x with respect to the screen-space x-coordinate. Minimum shader model: 2¹. The result matches argument 1.
T1 ddx(in float_like x);

/// Use `ddx_coarse(in float_like x)` to obtain `T1`. The result matches argument 1.
T1 ddx_coarse(in float_like x);

/// Use `ddx_fine(in float_like x)` to obtain `T1`. The result matches argument 1.
T1 ddx_fine(in float_like x);

/// Returns the partial derivative of x with respect to the screen-space y-coordinate. Minimum shader model: 2¹. The result matches argument 1.
T1 ddy(in float_like x);

/// Use `ddy_coarse(in float_like x)` to obtain `T1`. The result matches argument 1.
T1 ddy_coarse(in float_like x);

/// Use `ddy_fine(in float_like x)` to obtain `T1`. The result matches argument 1.
T1 ddy_fine(in float_like x);

/// Use `DebugBreak()` for its side effects.
void DebugBreak();

/// Converts x from radians to degrees. Minimum shader model: 1¹. The result matches argument 1.
T1 degrees(in float_like x);

/// Returns the determinant of the square matrix m. Minimum shader model: 1¹.
float_like determinant(in float_like<r, r> x);

/// Blocks execution of all threads in a group until all device memory accesses have been completed. Minimum shader model: 5.
void DeviceMemoryBarrier();

/// Blocks execution of all threads in a group until all device memory accesses have been completed and all threads in the group have reached this call. Minimum shader model: 5.
void DeviceMemoryBarrierWithGroupSync();

/// Returns the distance between two points. Minimum shader model: 1¹.
float_like distance(in float_like<c> a, in T1 b);

/// Returns the dot product of two vectors. Minimum shader model: 1.
numeric dot(in numeric<c> a, in T1 b);

/// Calculates a distance vector. Minimum shader model: 5. The result matches argument 1.
T1 dst(in numeric4 a, in T1 b);

/// Evaluates at the indexed sample location. Minimum shader model: 5. The result matches argument 1.
T1 EvaluateAttributeAtSample(in numeric value, in uint index);

/// Evaluates at the pixel centroid. Minimum shader model: 5. The result matches argument 1.
T1 EvaluateAttributeCentroid(in numeric value);

/// Evaluates at the pixel centroid with an offset. Minimum shader model: 5. The result matches argument 1.
T1 EvaluateAttributeSnapped(in numeric value, in int2 offset);

/// Use `GetAttributeAtVertex(in numeric value, in uint VertexID)` to obtain `T1`. The result matches argument 1.
T1 GetAttributeAtVertex(in numeric value, in uint VertexID);

/// Returns the base-e exponent. Minimum shader model: 1¹. The result matches argument 1.
T1 exp(in float_like x);

/// Base 2 exponent (per component). Minimum shader model: 1¹. The result matches argument 1.
T1 exp2(in float_like x);

/// Converts the float16 stored in the low-half of the uint to a float. Minimum shader model: 5.
float f16tof32(in uint x);

/// Converts an input into a float16 type. Minimum shader model: 5.
uint f32tof16(in float x);

/// Returns -n \* sign(dot(i, ng)). Minimum shader model: 1¹. The result matches argument 1.
T1 faceforward(in float_like<c> N, in T1 I, in T1 Ng);

/// Gets the location of the first set bit starting from the highest order bit and working downward, per component. Minimum shader model: 5.
uint firstbithigh(in any_int x);

/// Returns the location of the first set bit starting from the lowest order bit and working upward, per component. Minimum shader model: 5.
uint firstbitlow(in any_int x);

/// Returns the greatest integer which is less than or equal to x. Minimum shader model: 1¹. The result matches argument 1.
T1 floor(in float_like x);

/// Returns the double-precision fused multiply-addition of a \* b + c. Minimum shader model: 5. The result matches argument 1.
T1 fma(in double_only a, in T1 b, in T1 c);

/// Returns the floating point remainder of x/y. Minimum shader model: 1¹. The result matches argument 1.
T1 fmod(in float_like a, in T1 b);

/// Returns the fractional part of x. Minimum shader model: 1¹. The result matches argument 1.
T1 frac(in float_like x);

/// Returns the mantissa and exponent of x. Minimum shader model: 2¹. The result matches argument 1.
T1 frexp(in float x, out T1 exp);

/// Returns abs(ddx(x)) + abs(ddy(x)) Minimum shader model: 2¹. The result matches argument 1.
T1 fwidth(in float_like x);

/// Blocks execution of all threads in a group until all group shared accesses have been completed. Minimum shader model: 5.
void GroupMemoryBarrier();

/// Blocks execution of all threads in a group until all group shared accesses have been completed and all threads in the group have reached this call. Minimum shader model: 5.
void GroupMemoryBarrierWithGroupSync();

/// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
void InterlockedAdd(ref int64_only result, in u64 value);

/// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
void InterlockedAdd(ref int64_only result, in u64 value, out any_int64 original);

/// Performs a guaranteed atomic min. Minimum shader model: 5.
void InterlockedMin(ref int64_only result, in any_int64 value);

/// Performs a guaranteed atomic min. Minimum shader model: 5.
void InterlockedMin(ref int64_only result, in any_int64 value, out any_int64 original);

/// Performs a guaranteed atomic max. Minimum shader model: 5.
void InterlockedMax(ref int64_only result, in any_int64 value);

/// Performs a guaranteed atomic max. Minimum shader model: 5.
void InterlockedMax(ref int64_only result, in any_int64 value, out any_int64 original);

/// Performs a guaranteed atomic and. Minimum shader model: 5.
void InterlockedAnd(ref int64_only result, in u64 value);

/// Performs a guaranteed atomic and. Minimum shader model: 5.
void InterlockedAnd(ref int64_only result, in u64 value, out any_int64 original);

/// Performs a guaranteed atomic or. Minimum shader model: 5.
void InterlockedOr(ref int64_only result, in u64 value);

/// Performs a guaranteed atomic or. Minimum shader model: 5.
void InterlockedOr(ref int64_only result, in u64 value, out any_int64 original);

/// Performs a guaranteed atomic xor. Minimum shader model: 5.
void InterlockedXor(ref int64_only result, in u64 value);

/// Performs a guaranteed atomic xor. Minimum shader model: 5.
void InterlockedXor(ref int64_only result, in u64 value, out any_int64 original);

/// Atomically compares the input to the comparison value. Minimum shader model: 5.
void InterlockedCompareStore(ref int64_only result, in u64 compare, in u64 value);

/// Assigns value to dest and returns the original value. Minimum shader model: 5.
void InterlockedExchange(ref int64_only result, in any_int64 value, out any_int64 original);

/// Atomically compares the input to the comparison value and exchanges the result. Minimum shader model: 5.
void InterlockedCompareExchange(ref int64_only result, in u64 compare, in u64 value, out any_int64 original);

/// Assigns value to dest and returns the original value. Minimum shader model: 5.
void InterlockedExchange(ref float32_only result, in float value, out float original);

/// Use `InterlockedCompareStoreFloatBitwise(ref float32_only result, in float compare, in float value)` for its side effects.
void InterlockedCompareStoreFloatBitwise(ref float32_only result, in float compare, in float value);

/// Use `InterlockedCompareExchangeFloatBitwise(ref float32_only result, in float compare, in float value, out float original)` for its side effects.
void InterlockedCompareExchangeFloatBitwise(ref float32_only result, in float compare, in float value, out float original);

/// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
void InterlockedAdd(ref int32_only result, in uint value);

/// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
void InterlockedAdd(ref int32_only result, in uint value, out any_int32 original);

/// Performs a guaranteed atomic min. Minimum shader model: 5.
void InterlockedMin(ref int32_only result, in any_int32 value);

/// Performs a guaranteed atomic min. Minimum shader model: 5.
void InterlockedMin(ref int32_only result, in any_int32 value, out any_int32 original);

/// Performs a guaranteed atomic max. Minimum shader model: 5.
void InterlockedMax(ref int32_only result, in any_int32 value);

/// Performs a guaranteed atomic max. Minimum shader model: 5.
void InterlockedMax(ref int32_only result, in any_int32 value, out any_int32 original);

/// Performs a guaranteed atomic and. Minimum shader model: 5.
void InterlockedAnd(ref int32_only result, in uint value);

/// Performs a guaranteed atomic and. Minimum shader model: 5.
void InterlockedAnd(ref int32_only result, in uint value, out any_int32 original);

/// Performs a guaranteed atomic or. Minimum shader model: 5.
void InterlockedOr(ref int32_only result, in uint value);

/// Performs a guaranteed atomic or. Minimum shader model: 5.
void InterlockedOr(ref int32_only result, in uint value, out any_int32 original);

/// Performs a guaranteed atomic xor. Minimum shader model: 5.
void InterlockedXor(ref int32_only result, in uint value);

/// Performs a guaranteed atomic xor. Minimum shader model: 5.
void InterlockedXor(ref int32_only result, in uint value, out any_int32 original);

/// Atomically compares the input to the comparison value. Minimum shader model: 5.
void InterlockedCompareStore(ref int32_only result, in uint compare, in uint value);

/// Assigns value to dest and returns the original value. Minimum shader model: 5.
void InterlockedExchange(ref int32_only result, in uint value, out any_int32 original);

/// Atomically compares the input to the comparison value and exchanges the result. Minimum shader model: 5.
void InterlockedCompareExchange(ref int32_only result, in uint compare, in uint value, out any_int32 original);

/// Returns true if x is finite, false otherwise. Minimum shader model: 1¹.
bool isfinite(in float_like x);

/// Returns true if x is +INF or -INF, false otherwise. Minimum shader model: 1¹.
bool isinf(in float_like x);

/// Returns true if x is NAN or QNAN, false otherwise. Minimum shader model: 1¹.
bool isnan(in float_like x);

/// Use `isnormal(in float_like x)` to obtain `bool`.
bool isnormal(in float_like x);

/// Returns x \* 2exp Minimum shader model: 1¹. The result matches argument 1.
T1 ldexp(in float_like x, in T1 exp);

/// Returns the length of the vector v. Minimum shader model: 1¹.
float_like length(in float_like<c> x);

/// Returns x + s(y - x). Minimum shader model: 1¹. The result matches argument 1.
T1 lerp(in float_like a, in T1 b, in T1 s);

/// Returns a lighting vector (ambient, diffuse, specular, 1) Minimum shader model: 1¹.
float_like4 lit(in float_like l, in float_like h, in float_like m);

/// Returns the base-e logarithm of x. Minimum shader model: 1¹. The result matches argument 1.
T1 log(in float_like x);

/// Returns the base-10 logarithm of x. Minimum shader model: 1¹. The result matches argument 1.
T1 log10(in float_like x);

/// Returns the base-2 logarithm of x. Minimum shader model: 1¹. The result matches argument 1.
T1 log2(in float_like x);

/// Performs an arithmetic multiply/add operation on three values. Minimum shader model: 5. The result matches argument 1.
T1 mad(in numeric a, in T1 b, in T1 c);

/// Selects the greater of x and y. Minimum shader model: 1¹. The result matches argument 1.
T1 max(in numeric a, in T1 b);

/// Selects the lesser of x and y. Minimum shader model: 1¹. The result matches argument 1.
T1 min(in numeric a, in T1 b);

/// Splits the value x into fractional and integer parts. Minimum shader model: 1¹. The result matches argument 1.
T1 modf(in float_like x, out T1 ip);

/// Compares a 4-byte reference value and an 8-byte source value and accumulates a vector of 4 sums. Minimum shader model: 5.
uint4 msad4(in uint reference, in uint2 source, in uint4 accum);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric mul(in numeric a, in numeric b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric<c2> mul(in numeric a, in numeric<c2> b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
c2> mul(in numeric a, in numeric<r2, c2> b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric<c> mul(in numeric<c> a, in numeric b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric mul(in numeric<c> a, in numeric<c> b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric<c2> mul(in numeric<c> a, in col_major numeric<c, c2> b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
c> mul(in numeric<r, c> a, in numeric b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
numeric<r> mul(in row_major numeric<r, c> a, in numeric<c> b);

/// Performs matrix multiplication using x and y. Minimum shader model: 1.
c2> mul(in row_major numeric<r, c> a, in col_major numeric<c, c2> b);

/// Returns a normalized vector. Minimum shader model: 1¹. The result matches argument 1.
T1 normalize(in float_like<c> x);

/// Returns x<sup>y</sup>. Minimum shader model: 1¹. The result matches argument 1.
T1 pow(in float_like x, in T1 y);

/// Submits a custom shader message to the information queue. Minimum shader model: 4.
void printf(in string Format, ...);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void Process2DQuadTessFactorsAvg(in float4 RawEdgeFactors, in float2 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void Process2DQuadTessFactorsMax(in float4 RawEdgeFactors, in float2 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void Process2DQuadTessFactorsMin(in float4 RawEdgeFactors, in float2 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the rounded tessellation factors for an isoline. Minimum shader model: 5.
void ProcessIsolineTessFactors(in float1 RawDetailFactor, in float1 RawDensityFactor, out float1 RoundedDetailFactorr, out float1 RoundedDensityFactor);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void ProcessQuadTessFactorsAvg(in float4 RawEdgeFactors, in float1 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void ProcessQuadTessFactorsMax(in float4 RawEdgeFactors, in float1 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the corrected tessellation factors for a quad patch. Minimum shader model: 5.
void ProcessQuadTessFactorsMin(in float4 RawEdgeFactors, in float1 InsideScale, out float4 RoundedEdgeFactors, out float2 RoundedInsideFactors, out float2 UnroundedInsideFactors);

/// Generates the corrected tessellation factors for a tri patch. Minimum shader model: 5.
void ProcessTriTessFactorsAvg(in float3 RawEdgeFactors, in float1 InsideScale, out float3 RoundedEdgeFactors, out float1 RoundedInsideFactor, out float1 UnroundedInsideFactor);

/// Generates the corrected tessellation factors for a tri patch. Minimum shader model: 5.
void ProcessTriTessFactorsMax(in float3 RawEdgeFactors, in float1 InsideScale, out float3 RoundedEdgeFactors, out float1 RoundedInsideFactor, out float1 UnroundedInsideFactor);

/// Generates the corrected tessellation factors for a tri patch. Minimum shader model: 5.
void ProcessTriTessFactorsMin(in float3 RawEdgeFactors, in float1 InsideScale, out float3 RoundedEdgeFactors, out float1 RoundedInsideFactor, out float1 UnroundedInsideFactor);

/// Converts x from degrees to radians. Minimum shader model: 1. The result matches argument 1.
T1 radians(in float_like x);

/// Calculates a fast, approximate, per-component reciprocal. Minimum shader model: 5. The result matches argument 1.
T1 rcp(in any_float x);

/// Returns a reflection vector. Minimum shader model: 1. The result matches argument 1.
T1 reflect(in float_like<c> i, in T1 n);

/// Returns the refraction vector. Minimum shader model: 1¹. The result matches argument 1.
T1 refract(in float_like<c> i, in T1 n, in float_like ri);

/// Reverses the order of the bits, per component. Minimum shader model: 5. The result matches argument 1.
T1 reversebits(in any_int x);

/// Rounds x to the nearest integer Minimum shader model: 1¹. The result matches argument 1.
T1 round(in float_like x);

/// Returns 1 / sqrt(x) Minimum shader model: 1¹. The result matches argument 1.
T1 rsqrt(in float_like x);

/// Clamps x to the range \[0, 1\] Minimum shader model: 1. The result matches argument 1.
T1 saturate(in any_float x);

/// Computes the sign of x. Minimum shader model: 1¹.
int sign(in numeric x);

/// Returns the sine of x Minimum shader model: 1¹. The result matches argument 1.
T1 sin(in float_like x);

/// Returns the sine and cosine of x. Minimum shader model: 1¹.
void sincos(in float_like x, out T1 s, out T1 c);

/// Returns the hyperbolic sine of x Minimum shader model: 1¹. The result matches argument 1.
T1 sinh(in float_like x);

/// Returns a smooth Hermite interpolation between 0 and 1. Minimum shader model: 1¹. The result matches argument 1.
T1 smoothstep(in float_like a, in T1 b, in T1 x);

/// Use `source_mark()` for its side effects.
void source_mark();

/// Square root (per component) Minimum shader model: 1¹. The result matches argument 1.
T1 sqrt(in float_like x);

/// Returns (x >= a) ? 1 : 0 Minimum shader model: 1¹. The result matches argument 1.
T1 step(in float_like a, in T1 x);

/// Returns the tangent of x Minimum shader model: 1¹. The result matches argument 1.
T1 tan(in float_like x);

/// Returns the hyperbolic tangent of x Minimum shader model: 1¹. The result matches argument 1.
T1 tanh(in float_like x);

/// Use `tex1D(in sampler1d s, in float_like x)` to obtain `float_like4`.
float_like4 tex1D(in sampler1d s, in float_like x);

/// Use `tex1D(in sampler1d s, in float_like1 x, in T2 ddx, in T2 ddy)` to obtain `float_like4`.
float_like4 tex1D(in sampler1d s, in float_like1 x, in T2 ddx, in T2 ddy);

/// 1D texture lookup with bias. Minimum shader model: 2¹.
float_like4 tex1Dbias(in sampler1d s, in float_like4 x);

/// 1D texture lookup with a gradient. Minimum shader model: 2¹.
float_like4 tex1Dgrad(in sampler1d s, in float_like1 x, in T2 ddx, in T2 ddy);

/// 1D texture lookup with LOD. Minimum shader model: 3¹.
float_like4 tex1Dlod(in sampler1d s, in float_like4 x);

/// 1D texture lookup with projective divide. Minimum shader model: 2¹.
float_like4 tex1Dproj(in sampler1d s, in float_like4 x);

/// Use `tex2D(in sampler2d s, in float_like2 x)` to obtain `float_like4`.
float_like4 tex2D(in sampler2d s, in float_like2 x);

/// Use `tex2D(in sampler2d s, in float_like2 x, in T2 ddx, in T2 ddy)` to obtain `float_like4`.
float_like4 tex2D(in sampler2d s, in float_like2 x, in T2 ddx, in T2 ddy);

/// 2D texture lookup with bias. Minimum shader model: 2¹.
float_like4 tex2Dbias(in sampler2d s, in float_like4 x);

/// 2D texture lookup with a gradient. Minimum shader model: 2¹.
float_like4 tex2Dgrad(in sampler2d s, in float_like2 x, in T2 ddx, in T2 ddy);

/// 2D texture lookup with LOD. Minimum shader model: 3.
float_like4 tex2Dlod(in sampler2d s, in float_like4 x);

/// 2D texture lookup with projective divide. Minimum shader model: 2¹.
float_like4 tex2Dproj(in sampler2d s, in float_like4 x);

/// Use `tex3D(in sampler3d s, in float_like3 x)` to obtain `float_like4`.
float_like4 tex3D(in sampler3d s, in float_like3 x);

/// Use `tex3D(in sampler3d s, in float_like3 x, in T2 ddx, in T2 ddy)` to obtain `float_like4`.
float_like4 tex3D(in sampler3d s, in float_like3 x, in T2 ddx, in T2 ddy);

/// 3D texture lookup with bias. Minimum shader model: 2¹.
float_like4 tex3Dbias(in sampler3d s, in float_like4 x);

/// 3D texture lookup with a gradient. Minimum shader model: 2¹.
float_like4 tex3Dgrad(in sampler3d s, in float_like3 x, in T2 ddx, in T2 ddy);

/// 3D texture lookup with LOD. Minimum shader model: 3¹.
float_like4 tex3Dlod(in sampler3d s, in float_like4 x);

/// 3D texture lookup with projective divide. Minimum shader model: 2¹.
float_like4 tex3Dproj(in sampler3d s, in float_like4 x);

/// Use `texCUBE(in sampler_cube s, in float_like3 x)` to obtain `float_like4`.
float_like4 texCUBE(in sampler_cube s, in float_like3 x);

/// Use `texCUBE(in sampler_cube s, in float_like3 x, in T2 ddx, in T2 ddy)` to obtain `float_like4`.
float_like4 texCUBE(in sampler_cube s, in float_like3 x, in T2 ddx, in T2 ddy);

/// Cube texture lookup with bias. Minimum shader model: 2¹.
float_like4 texCUBEbias(in sampler_cube s, in float_like4 x);

/// Cube texture lookup with a gradient. Minimum shader model: 2¹.
float_like4 texCUBEgrad(in sampler_cube s, in float_like3 x, in T2 ddx, in T2 ddy);

/// Cube texture lookup with LOD. Minimum shader model: 3¹.
float_like4 texCUBElod(in sampler_cube s, in float_like4 x);

/// Cube texture lookup with projective divide. Minimum shader model: 2¹.
float_like4 texCUBEproj(in sampler_cube s, in float_like4 x);

/// Returns the transpose of the matrix m. Minimum shader model: 1.
r> transpose(in any<r, c> x);

/// Truncates floating-point value(s) to integer value(s) Minimum shader model: 1. The result matches argument 1.
T1 trunc(in float_like x);

/// Determines whether all values from a **Sample** or **Load** operation accessed mapped tiles in a [tiled resource](/windows/desktop/direct3d11/direct3d-11-2-features). Minimum shader model: 5.
bool CheckAccessFullyMapped(in uint status);

/// Use `AddUint64(in uint<c> a, in uint<c> b)` to obtain `uint<c>`.
uint<c> AddUint64(in uint<c> a, in uint<c> b);

/// Use `NonUniformResourceIndex(in any index)` to obtain `T1`. The result matches argument 1.
T1 NonUniformResourceIndex(in any index);

/// Use `WaveIsFirstLane()` to obtain `bool`.
bool WaveIsFirstLane();

/// Use `WaveGetLaneIndex()` to obtain `uint`.
uint WaveGetLaneIndex();

/// Use `WaveGetLaneCount()` to obtain `uint`.
uint WaveGetLaneCount();

/// Use `WaveActiveAnyTrue(in bool cond)` to obtain `bool`.
bool WaveActiveAnyTrue(in bool cond);

/// Use `WaveActiveAllTrue(in bool cond)` to obtain `bool`.
bool WaveActiveAllTrue(in bool cond);

/// Use `WaveActiveAllEqual(in any value)` to obtain `bool`.
bool WaveActiveAllEqual(in any value);

/// Use `WaveActiveBallot(in bool cond)` to obtain `uint4`.
uint4 WaveActiveBallot(in bool cond);

/// Use `WaveReadLaneAt(in any value, in uint lane)` to obtain `T1`. The result matches argument 1.
T1 WaveReadLaneAt(in any value, in uint lane);

/// Use `WaveReadLaneFirst(in any value)` to obtain `T1`. The result matches argument 1.
T1 WaveReadLaneFirst(in any value);

/// Use `WaveActiveCountBits(in bool value)` to obtain `uint`.
uint WaveActiveCountBits(in bool value);

/// Use `WaveActiveSum(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveSum(in numeric value);

/// Use `WaveActiveProduct(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveProduct(in numeric value);

/// Use `WaveActiveBitAnd(in uint value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveBitAnd(in uint value);

/// Use `WaveActiveBitOr(in uint value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveBitOr(in uint value);

/// Use `WaveActiveBitXor(in uint value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveBitXor(in uint value);

/// Use `WaveActiveMin(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveMin(in numeric value);

/// Use `WaveActiveMax(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WaveActiveMax(in numeric value);

/// Use `WavePrefixCountBits(in bool value)` to obtain `uint`.
uint WavePrefixCountBits(in bool value);

/// Use `WavePrefixSum(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WavePrefixSum(in numeric value);

/// Use `WavePrefixProduct(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 WavePrefixProduct(in numeric value);

/// Use `WaveMatch(in numeric value)` to obtain `uint4`.
uint4 WaveMatch(in numeric value);

/// Use `WaveMultiPrefixBitAnd(in any_int value, in uint4 mask)` to obtain `T1`. The result matches argument 1.
T1 WaveMultiPrefixBitAnd(in any_int value, in uint4 mask);

/// Use `WaveMultiPrefixBitOr(in any_int value, in uint4 mask)` to obtain `T1`. The result matches argument 1.
T1 WaveMultiPrefixBitOr(in any_int value, in uint4 mask);

/// Use `WaveMultiPrefixBitXor(in any_int value, in uint4 mask)` to obtain `T1`. The result matches argument 1.
T1 WaveMultiPrefixBitXor(in any_int value, in uint4 mask);

/// Use `WaveMultiPrefixCountBits(in bool value, in uint4 mask)` to obtain `uint`.
uint WaveMultiPrefixCountBits(in bool value, in uint4 mask);

/// Use `WaveMultiPrefixProduct(in numeric value, in uint4 mask)` to obtain `T1`. The result matches argument 1.
T1 WaveMultiPrefixProduct(in numeric value, in uint4 mask);

/// Use `WaveMultiPrefixSum(in numeric value, in uint4 mask)` to obtain `T1`. The result matches argument 1.
T1 WaveMultiPrefixSum(in numeric value, in uint4 mask);

/// Use `QuadReadLaneAt(in numeric value, in uint quadLane)` to obtain `T1`. The result matches argument 1.
T1 QuadReadLaneAt(in numeric value, in uint quadLane);

/// Use `QuadReadAcrossX(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 QuadReadAcrossX(in numeric value);

/// Use `QuadReadAcrossY(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 QuadReadAcrossY(in numeric value);

/// Use `QuadReadAcrossDiagonal(in numeric value)` to obtain `T1`. The result matches argument 1.
T1 QuadReadAcrossDiagonal(in numeric value);

/// Use `QuadAny(in bool cond)` to obtain `bool`.
bool QuadAny(in bool cond);

/// Use `QuadAll(in bool cond)` to obtain `bool`.
bool QuadAll(in bool cond);

/// Use `GetGroupWaveIndex()` to obtain `uint`.
uint GetGroupWaveIndex();

/// Use `GetGroupWaveCount()` to obtain `uint`.
uint GetGroupWaveCount();

/// Use `TraceRay(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in uint RayContributionToHitGroupIndex, in uint MultiplierForGeometryContributionToHitGroupIndex, in uint MissShaderIndex, in ray_desc Ray, inout udt Payload)` for its side effects.
void TraceRay(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in uint RayContributionToHitGroupIndex, in uint MultiplierForGeometryContributionToHitGroupIndex, in uint MissShaderIndex, in ray_desc Ray, inout udt Payload);

/// Use `ReportHit(in float THit, in uint HitKind, in udt Attributes)` to obtain `bool`.
bool ReportHit(in float THit, in uint HitKind, in udt Attributes);

/// Use `CallShader(in uint ShaderIndex, inout udt Parameter)` for its side effects.
void CallShader(in uint ShaderIndex, inout udt Parameter);

/// Use `IgnoreHit()` for its side effects.
void IgnoreHit();

/// Use `AcceptHitAndEndSearch()` for its side effects.
void AcceptHitAndEndSearch();

/// Use `DispatchRaysIndex()` to obtain `uint3`.
uint3 DispatchRaysIndex();

/// Use `DispatchRaysDimensions()` to obtain `uint3`.
uint3 DispatchRaysDimensions();

/// Use `WorldRayOrigin()` to obtain `float3`.
float3 WorldRayOrigin();

/// Use `WorldRayDirection()` to obtain `float3`.
float3 WorldRayDirection();

/// Use `ObjectRayOrigin()` to obtain `float3`.
float3 ObjectRayOrigin();

/// Use `ObjectRayDirection()` to obtain `float3`.
float3 ObjectRayDirection();

/// Use `RayTMin()` to obtain `float`.
float RayTMin();

/// Use `RayTCurrent()` to obtain `float`.
float RayTCurrent();

/// Use `PrimitiveIndex()` to obtain `uint`.
uint PrimitiveIndex();

/// Use `InstanceID()` to obtain `uint`.
uint InstanceID();

/// Use `InstanceIndex()` to obtain `uint`.
uint InstanceIndex();

/// Use `GeometryIndex()` to obtain `uint`.
uint GeometryIndex();

/// Use `HitKind()` to obtain `uint`.
uint HitKind();

/// Use `RayFlags()` to obtain `uint`.
uint RayFlags();

/// Use `ObjectToWorld()` to obtain `float<3,4>`.
float<3,4> ObjectToWorld();

/// Use `WorldToObject()` to obtain `float<3,4>`.
float<3,4> WorldToObject();

/// Use `ObjectToWorld3x4()` to obtain `float<3,4>`.
float<3,4> ObjectToWorld3x4();

/// Use `WorldToObject3x4()` to obtain `float<3,4>`.
float<3,4> WorldToObject3x4();

/// Use `ObjectToWorld4x3()` to obtain `float<4,3>`.
float<4,3> ObjectToWorld4x3();

/// Use `WorldToObject4x3()` to obtain `float<4,3>`.
float<4,3> WorldToObject4x3();

/// Use `ClusterID()` to obtain `uint`.
uint ClusterID();

/// Use `TriangleObjectPositions()` to obtain `triangle_positions`.
triangle_positions TriangleObjectPositions();

/// Use `dot4add_u8packed(in uint a, in T1 b, in uint c)` to obtain `uint`.
uint dot4add_u8packed(in uint a, in T1 b, in uint c);

/// Use `dot4add_i8packed(in uint a, in T1 b, in int c)` to obtain `int`.
int dot4add_i8packed(in uint a, in T1 b, in int c);

/// Use `dot2add(in float16_t2 a, in T1 b, in float c)` to obtain `float`.
float dot2add(in float16_t2 a, in T1 b, in float c);

/// Use `unpack_s8s16(in p32i8 pk)` to obtain `int16_t4`.
int16_t4 unpack_s8s16(in p32i8 pk);

/// Use `unpack_u8u16(in p32u8 pk)` to obtain `uint16_t4`.
uint16_t4 unpack_u8u16(in p32u8 pk);

/// Use `unpack_s8s32(in p32i8 pk)` to obtain `int4`.
int4 unpack_s8s32(in p32i8 pk);

/// Use `unpack_u8u32(in p32u8 pk)` to obtain `uint4`.
uint4 unpack_u8u32(in p32u8 pk);

/// Use `pack_s8(in any_int16or324 v)` to obtain `p32i8`.
p32i8 pack_s8(in any_int16or324 v);

/// Use `pack_u8(in any_int16or324 v)` to obtain `p32u8`.
p32u8 pack_u8(in any_int16or324 v);

/// Use `pack_clamp_s8(in sint16or32_only4 v)` to obtain `p32i8`.
p32i8 pack_clamp_s8(in sint16or32_only4 v);

/// Use `pack_clamp_u8(in sint16or32_only4 v)` to obtain `p32u8`.
p32u8 pack_clamp_u8(in sint16or32_only4 v);

/// Use `SetMeshOutputCounts(in uint numVertices, in uint numPrimitives)` for its side effects.
void SetMeshOutputCounts(in uint numVertices, in uint numPrimitives);

/// Use `DispatchMesh(in uint threadGroupCountX, in uint threadGroupCountY, in uint threadGroupCountZ, in udt meshPayload)` for its side effects.
void DispatchMesh(in uint threadGroupCountX, in uint threadGroupCountY, in uint threadGroupCountZ, in udt meshPayload);

/// Use `IsHelperLane()` to obtain `bool`.
bool IsHelperLane();

/// Use `AllocateRayQuery(in uint flags, in uint rayqueryflags)` to obtain `uint`.
uint AllocateRayQuery(in uint flags, in uint rayqueryflags);

/// Use `CreateResourceFromHeap(in uint index)` to obtain `resource`.
resource CreateResourceFromHeap(in uint index);

/// Use `and(in bool x, in T1 y)` to obtain `bool`.
bool and(in bool x, in T1 y);

/// Use `or(in bool x, in T1 y)` to obtain `bool`.
bool or(in bool x, in T1 y);

/// Use `select(in bool cond, in any t, in T2 f)` to obtain `T2`. The result matches argument 2.
T2 select(in bool cond, in any t, in T2 f);

/// Use `select(in bool cond, in SamplerState t, in T2 f)` to obtain `T2`. The result matches argument 2.
T2 select(in bool cond, in SamplerState t, in T2 f);

/// Use `Barrier(in uint MemoryTypeFlags, in uint SemanticFlags)` for its side effects.
void Barrier(in uint MemoryTypeFlags, in uint SemanticFlags);

/// Use `Barrier(in NodeRecordOrUAV o, in uint SemanticFlags)` for its side effects.
void Barrier(in NodeRecordOrUAV o, in uint SemanticFlags);

/// Use `GetRemainingRecursionLevels()` to obtain `uint`.
uint GetRemainingRecursionLevels();
