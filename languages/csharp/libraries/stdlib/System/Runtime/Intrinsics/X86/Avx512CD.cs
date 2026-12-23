using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to X86 AVX512CD hardware instructions via intrinsics.</summary>
public class Avx512CD : Avx512F {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>__m512i _mm512_conflict_epi32 (__m512i a) VPCONFLICTD zmm1 {k1}{z}, zmm2/m512/m32bcst</summary>
  public static Vector512<int> DetectConflicts(Vector512<int> value);

  /// <summary>__m512i _mm512_conflict_epi64 (__m512i a) VPCONFLICTQ zmm1 {k1}{z}, zmm2/m512/m64bcst</summary>
  public static Vector512<long> DetectConflicts(Vector512<long> value);

  /// <summary>__m512i _mm512_conflict_epi32 (__m512i a) VPCONFLICTD zmm1 {k1}{z}, zmm2/m512/m32bcst</summary>
  public static Vector512<uint> DetectConflicts(Vector512<uint> value);

  /// <summary>__m512i _mm512_conflict_epi64 (__m512i a) VPCONFLICTQ zmm1 {k1}{z}, zmm2/m512/m64bcst</summary>
  public static Vector512<ulong> DetectConflicts(Vector512<ulong> value);

  /// <summary>__m512i _mm512_lzcnt_epi32 (__m512i a) VPLZCNTD zmm1 {k1}{z}, zmm2/m512/m32bcst</summary>
  public static Vector512<int> LeadingZeroCount(Vector512<int> value);

  /// <summary>__m512i _mm512_lzcnt_epi64 (__m512i a) VPLZCNTQ zmm1 {k1}{z}, zmm2/m512/m64bcst</summary>
  public static Vector512<long> LeadingZeroCount(Vector512<long> value);

  /// <summary>__m512i _mm512_lzcnt_epi32 (__m512i a) VPLZCNTD zmm1 {k1}{z}, zmm2/m512/m32bcst</summary>
  public static Vector512<uint> LeadingZeroCount(Vector512<uint> value);

  /// <summary>__m512i _mm512_lzcnt_epi64 (__m512i a) VPLZCNTQ zmm1 {k1}{z}, zmm2/m512/m64bcst</summary>
  public static Vector512<ulong> LeadingZeroCount(Vector512<ulong> value);

  /// <summary>Provides access to the x86 AVX512CD+VL hardware instructions via intrinsics.</summary>
  public class VL : VL {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>__m128i _mm_conflict_epi32 (__m128i a) VPCONFLICTD xmm1 {k1}{z}, xmm2/m128/m32bcst</summary>
    public static Vector128<int> DetectConflicts(Vector128<int> value);

    /// <summary>__m128i _mm_conflict_epi64 (__m128i a) VPCONFLICTQ xmm1 {k1}{z}, xmm2/m128/m64bcst</summary>
    public static Vector128<long> DetectConflicts(Vector128<long> value);

    /// <summary>__m128i _mm_conflict_epi32 (__m128i a) VPCONFLICTD xmm1 {k1}{z}, xmm2/m128/m32bcst</summary>
    public static Vector128<uint> DetectConflicts(Vector128<uint> value);

    /// <summary>__m128i _mm_conflict_epi64 (__m128i a) VPCONFLICTQ xmm1 {k1}{z}, xmm2/m128/m64bcst</summary>
    public static Vector128<ulong> DetectConflicts(Vector128<ulong> value);

    /// <summary>__m256i _mm256_conflict_epi32 (__m256i a) VPCONFLICTD ymm1 {k1}{z}, ymm2/m256/m32bcst</summary>
    public static Vector256<int> DetectConflicts(Vector256<int> value);

    /// <summary>__m256i _mm256_conflict_epi64 (__m256i a) VPCONFLICTQ ymm1 {k1}{z}, ymm2/m256/m64bcst</summary>
    public static Vector256<long> DetectConflicts(Vector256<long> value);

    /// <summary>__m256i _mm256_conflict_epi32 (__m256i a) VPCONFLICTD ymm1 {k1}{z}, ymm2/m256/m32bcst</summary>
    public static Vector256<uint> DetectConflicts(Vector256<uint> value);

    /// <summary>__m256i _mm256_conflict_epi64 (__m256i a) VPCONFLICTQ ymm1 {k1}{z}, ymm2/m256/m64bcst</summary>
    public static Vector256<ulong> DetectConflicts(Vector256<ulong> value);

    /// <summary>__m128i _mm_lzcnt_epi32 (__m128i a) VPLZCNTD xmm1 {k1}{z}, xmm2/m128/m32bcst</summary>
    public static Vector128<int> LeadingZeroCount(Vector128<int> value);

    /// <summary>__m128i _mm_lzcnt_epi64 (__m128i a) VPLZCNTQ xmm1 {k1}{z}, xmm2/m128/m64bcst</summary>
    public static Vector128<long> LeadingZeroCount(Vector128<long> value);

    /// <summary>__m128i _mm_lzcnt_epi32 (__m128i a) VPLZCNTD xmm1 {k1}{z}, xmm2/m128/m32bcst</summary>
    public static Vector128<uint> LeadingZeroCount(Vector128<uint> value);

    /// <summary>__m128i _mm_lzcnt_epi64 (__m128i a) VPLZCNTQ xmm1 {k1}{z}, xmm2/m128/m64bcst</summary>
    public static Vector128<ulong> LeadingZeroCount(Vector128<ulong> value);

    /// <summary>__m256i _mm256_lzcnt_epi32 (__m256i a) VPLZCNTD ymm1 {k1}{z}, ymm2/m256/m32bcst</summary>
    public static Vector256<int> LeadingZeroCount(Vector256<int> value);

    /// <summary>__m256i _mm256_lzcnt_epi64 (__m256i a) VPLZCNTQ ymm1 {k1}{z}, ymm2/m256/m64bcst</summary>
    public static Vector256<long> LeadingZeroCount(Vector256<long> value);

    /// <summary>__m256i _mm256_lzcnt_epi32 (__m256i a) VPLZCNTD ymm1 {k1}{z}, ymm2/m256/m32bcst</summary>
    public static Vector256<uint> LeadingZeroCount(Vector256<uint> value);

    /// <summary>__m256i _mm256_lzcnt_epi64 (__m256i a) VPLZCNTQ ymm1 {k1}{z}, ymm2/m256/m64bcst</summary>
    public static Vector256<ulong> LeadingZeroCount(Vector256<ulong> value);
  }

  /// <summary>Provides access to the x86 AVX512CD hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }
}
