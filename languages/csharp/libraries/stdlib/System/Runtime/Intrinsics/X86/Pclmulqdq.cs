using System.Runtime.Intrinsics.X86;

/// <summary>This class provides access to Intel PCLMULQDQ hardware instructions via intrinsics.</summary>
public class Pclmulqdq : Sse2 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>__m128i _mm_clmulepi64_si128 (__m128i a, __m128i b, const int imm8) PCLMULQDQ xmm, xmm/m128, imm8</summary>
  public static Vector128<long> CarrylessMultiply(Vector128<long> left, Vector128<long> right, byte control);

  /// <summary>__m128i _mm_clmulepi64_si128 (__m128i a, __m128i b, const int imm8) PCLMULQDQ xmm, xmm/m128, imm8</summary>
  public static Vector128<ulong> CarrylessMultiply(Vector128<ulong> left, Vector128<ulong> right, byte control);

  /// <summary>Provides access to the x86 CLMUL hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }

  /// <summary>Use `V256` from `System.Runtime.Intrinsics.X86.Pclmulqdq.V256`.</summary>
  public class V256 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>__m256i _mm256_clmulepi64_epi128 (__m256i a, __m256i b, const int imm8) VPCLMULQDQ ymm1, ymm2, ymm3/m256, imm8</summary>
    public static Vector256<long> CarrylessMultiply(Vector256<long> left, Vector256<long> right, byte control);

    /// <summary>__m256i _mm256_clmulepi64_epi128 (__m256i a, __m256i b, const int imm8) VPCLMULQDQ ymm1, ymm2, ymm3/m256, imm8</summary>
    public static Vector256<ulong> CarrylessMultiply(Vector256<ulong> left, Vector256<ulong> right, byte control);
  }

  /// <summary>Use `V512` from `System.Runtime.Intrinsics.X86.Pclmulqdq.V512`.</summary>
  public class V512 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>__m512i _mm512_clmulepi64_epi128 (__m512i a, __m512i b, const int imm8) VPCLMULQDQ zmm1, zmm2, zmm3/m512, imm8</summary>
    public static Vector512<long> CarrylessMultiply(Vector512<long> left, Vector512<long> right, byte control);

    /// <summary>__m512i _mm512_clmulepi64_epi128 (__m512i a, __m512i b, const int imm8) VPCLMULQDQ zmm1, zmm2, zmm3/m512, imm8</summary>
    public static Vector512<ulong> CarrylessMultiply(Vector512<ulong> left, Vector512<ulong> right, byte control);
  }
}
