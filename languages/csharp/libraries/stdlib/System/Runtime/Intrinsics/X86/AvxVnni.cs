using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to the x86 AVXVNNI hardware instructions via intrinsics.</summary>
public class AvxVnni : Avx2 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>__m128i _mm_dpbusd_epi32 (__m128i src, __m128i a, __m128i b) VPDPBUSD xmm, xmm, xmm/m128</summary>
  public static Vector128<int> MultiplyWideningAndAdd(Vector128<int> addend, Vector128<byte> left, Vector128<sbyte> right);

  /// <summary>__m128i _mm_dpwssd_epi32 (__m128i src, __m128i a, __m128i b) VPDPWSSD xmm, xmm, xmm/m128</summary>
  public static Vector128<int> MultiplyWideningAndAdd(Vector128<int> addend, Vector128<short> left, Vector128<short> right);

  /// <summary>__m256i _mm256_dpbusd_epi32 (__m256i src, __m256i a, __m256i b) VPDPBUSD ymm, ymm, ymm/m256</summary>
  public static Vector256<int> MultiplyWideningAndAdd(Vector256<int> addend, Vector256<byte> left, Vector256<sbyte> right);

  /// <summary>__m256i _mm256_dpwssd_epi32 (__m256i src, __m256i a, __m256i b) VPDPWSSD ymm, ymm, ymm/m256</summary>
  public static Vector256<int> MultiplyWideningAndAdd(Vector256<int> addend, Vector256<short> left, Vector256<short> right);

  /// <summary>__m128i _mm_dpbusds_epi32 (__m128i src, __m128i a, __m128i b) VPDPBUSDS xmm, xmm, xmm/m128</summary>
  public static Vector128<int> MultiplyWideningAndAddSaturate(Vector128<int> addend, Vector128<byte> left, Vector128<sbyte> right);

  /// <summary>__m128i _mm_dpwssds_epi32 (__m128i src, __m128i a, __m128i b) VPDPWSSDS xmm, xmm, xmm/m128</summary>
  public static Vector128<int> MultiplyWideningAndAddSaturate(Vector128<int> addend, Vector128<short> left, Vector128<short> right);

  /// <summary>__m256i _mm256_dpbusds_epi32 (__m256i src, __m256i a, __m256i b) VPDPBUSDS ymm, ymm, ymm/m256</summary>
  public static Vector256<int> MultiplyWideningAndAddSaturate(Vector256<int> addend, Vector256<byte> left, Vector256<sbyte> right);

  /// <summary>__m256i _mm256_dpwssds_epi32 (__m256i src, __m256i a, __m256i b) VPDPWSSDS ymm, ymm, ymm/m256</summary>
  public static Vector256<int> MultiplyWideningAndAddSaturate(Vector256<int> addend, Vector256<short> left, Vector256<short> right);

  /// <summary>Provides access to the x86 AVXVNNI hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }

  /// <summary>Use `V512` from `System.Runtime.Intrinsics.X86.AvxVnni.V512`.</summary>
  public class V512 {

    /// <summary>Access the `bool` property `V512.IsSupported`.</summary>
    public static bool IsSupported { get; }

    /// <summary>Call `V512.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAdd(Vector512<int> addend, Vector512<byte> left, Vector512<sbyte> right);

    /// <summary>Call `V512.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAdd(Vector512<int> addend, Vector512<short> left, Vector512<short> right);

    /// <summary>Call `V512.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAddSaturate(Vector512<int> addend, Vector512<byte> left, Vector512<sbyte> right);

    /// <summary>Call `V512.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAddSaturate(Vector512<int> addend, Vector512<short> left, Vector512<short> right);
  }
}
