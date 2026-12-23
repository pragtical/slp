using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to X86 AVX512VBMI2 hardware instructions via intrinsics.</summary>
public class Avx512Vbmi2 : Avx512Vbmi {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>__m512i _mm512_mask_compress_epi8 (__m512i s, __mmask64 k, __m512i a) VPCOMPRESSB zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<byte> Compress(Vector512<byte> merge, Vector512<byte> mask, Vector512<byte> value);

  /// <summary>__m512i _mm512_mask_compress_epi16 (__m512i s, __mmask32 k, __m512i a) VPCOMPRESSW zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<short> Compress(Vector512<short> merge, Vector512<short> mask, Vector512<short> value);

  /// <summary>__m512i _mm512_mask_compress_epi8 (__m512i s, __mmask64 k, __m512i a) VPCOMPRESSB zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<sbyte> Compress(Vector512<sbyte> merge, Vector512<sbyte> mask, Vector512<sbyte> value);

  /// <summary>__m512i _mm512_mask_compress_epi16 (__m512i s, __mmask32 k, __m512i a) VPCOMPRESSW zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<ushort> Compress(Vector512<ushort> merge, Vector512<ushort> mask, Vector512<ushort> value);

  /// <summary>__m512i _mm512_mask_compresstoreu_epi8 (void * s, __mmask64 k, __m512i a) VPCOMPRESSB m512 {k1}{z}, zmm2</summary>
  public static void CompressStore(byte* address, Vector512<byte> mask, Vector512<byte> source);

  /// <summary>__m512i _mm512_mask_compresstoreu_epi16 (void * s, __mmask32 k, __m512i a) VPCOMPRESSW m512 {k1}{z}, zmm2</summary>
  public static void CompressStore(short* address, Vector512<short> mask, Vector512<short> source);

  /// <summary>__m512i _mm512_mask_compresstoreu_epi8 (void * s, __mmask64 k, __m512i a) VPCOMPRESSB m512 {k1}{z}, zmm2</summary>
  public static void CompressStore(sbyte* address, Vector512<sbyte> mask, Vector512<sbyte> source);

  /// <summary>__m512i _mm512_mask_compresstoreu_epi16 (void * s, __mmask32 k, __m512i a) VPCOMPRESSW m512 {k1}{z}, zmm2</summary>
  public static void CompressStore(ushort* address, Vector512<ushort> mask, Vector512<ushort> source);

  /// <summary>__m512i _mm512_mask_expand_epi8 (__m512i s, __mmask64 k, __m512i a) VPEXPANDB zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<byte> Expand(Vector512<byte> merge, Vector512<byte> mask, Vector512<byte> value);

  /// <summary>__m512i _mm512_mask_expand_epi16 (__m512i s, __mmask32 k, __m512i a) VPEXPANDW zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<short> Expand(Vector512<short> merge, Vector512<short> mask, Vector512<short> value);

  /// <summary>__m512i _mm512_mask_expand_epi8 (__m512i s, __mmask64 k, __m512i a) VPEXPANDB zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<sbyte> Expand(Vector512<sbyte> merge, Vector512<sbyte> mask, Vector512<sbyte> value);

  /// <summary>__m512i _mm512_mask_expand_epi16 (__m512i s, __mmask32 k, __m512i a) VPEXPANDW zmm1 {k1}{z}, zmm2</summary>
  public static Vector512<ushort> Expand(Vector512<ushort> merge, Vector512<ushort> mask, Vector512<ushort> value);

  /// <summary>__m512i _mm512_mask_expandloadu_epi8 (__m512i s, __mmask64 k, void * const a) VPEXPANDB zmm1 {k1}{z}, m512</summary>
  public static Vector512<byte> ExpandLoad(byte* address, Vector512<byte> mask, Vector512<byte> merge);

  /// <summary>__m512i _mm512_mask_expandloadu_epi16 (__m512i s, __mmask32 k, void * const a) VPEXPANDW zmm1 {k1}{z}, m512</summary>
  public static Vector512<short> ExpandLoad(short* address, Vector512<short> mask, Vector512<short> merge);

  /// <summary>__m512i _mm512_mask_expandloadu_epi8 (__m512i s, __mmask64 k, void * const a) VPEXPANDB zmm1 {k1}{z}, m512</summary>
  public static Vector512<sbyte> ExpandLoad(sbyte* address, Vector512<sbyte> mask, Vector512<sbyte> merge);

  /// <summary>__m512i _mm512_mask_expandloadu_epi16 (__m512i s, __mmask32 k, void * const a) VPEXPANDW zmm1 {k1}{z}, m512</summary>
  public static Vector512<ushort> ExpandLoad(ushort* address, Vector512<ushort> mask, Vector512<ushort> merge);

  /// <summary>Provides access to the x86 AVX512VBMI2+VL hardware instructions via intrinsics.</summary>
  public class VL : VL {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>__m128i _mm_mask_compress_epi8 (__m128i s, __mmask16 k, __m128i a) VPCOMPRESSB xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<byte> Compress(Vector128<byte> merge, Vector128<byte> mask, Vector128<byte> value);

    /// <summary>__m128i _mm_mask_compress_epi16 (__m128i s, __mmask8 k, __m128i a) VPCOMPRESSW xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<short> Compress(Vector128<short> merge, Vector128<short> mask, Vector128<short> value);

    /// <summary>__m128i _mm_mask_compress_epi8 (__m128i s, __mmask16 k, __m128i a) VPCOMPRESSB xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<sbyte> Compress(Vector128<sbyte> merge, Vector128<sbyte> mask, Vector128<sbyte> value);

    /// <summary>__m128i _mm_mask_compress_epi16 (__m128i s, __mmask8 k, __m128i a) VPCOMPRESSW xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<ushort> Compress(Vector128<ushort> merge, Vector128<ushort> mask, Vector128<ushort> value);

    /// <summary>__m256i _mm256_mask_compress_epi8 (__m256i s, __mmask32 k, __m256i a) VPCOMPRESSB ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<byte> Compress(Vector256<byte> merge, Vector256<byte> mask, Vector256<byte> value);

    /// <summary>__m256i _mm256_mask_compress_epi16 (__m256i s, __mmask16 k, __m256i a) VPCOMPRESSW ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<short> Compress(Vector256<short> merge, Vector256<short> mask, Vector256<short> value);

    /// <summary>__m256i _mm256_mask_compress_epi8 (__m256i s, __mmask32 k, __m256i a) VPCOMPRESSB ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<sbyte> Compress(Vector256<sbyte> merge, Vector256<sbyte> mask, Vector256<sbyte> value);

    /// <summary>__m256i _mm256_mask_compress_epi16 (__m256i s, __mmask16 k, __m256i a) VPCOMPRESSW ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<ushort> Compress(Vector256<ushort> merge, Vector256<ushort> mask, Vector256<ushort> value);

    /// <summary>__m128i _mm_mask_compressstoreu_epi8 (void * s, __mmask16 k, __m128i a) VPCOMPRESSB m128 {k1}{z}, xmm2</summary>
    public static void CompressStore(byte* address, Vector128<byte> mask, Vector128<byte> source);

    /// <summary>__m128i _mm_mask_compressstoreu_epi16 (void * s, __mmask8 k, __m128i a) VPCOMPRESSW m128 {k1}{z}, xmm2</summary>
    public static void CompressStore(short* address, Vector128<short> mask, Vector128<short> source);

    /// <summary>__m128i _mm_mask_compressstoreu_epi8 (void * s, __mmask16 k, __m128i a) VPCOMPRESSB m128 {k1}{z}, xmm2</summary>
    public static void CompressStore(sbyte* address, Vector128<sbyte> mask, Vector128<sbyte> source);

    /// <summary>__m128i _mm_mask_compressstoreu_epi16 (void * s, __mmask8 k, __m128i a) VPCOMPRESSW m128 {k1}{z}, xmm2</summary>
    public static void CompressStore(ushort* address, Vector128<ushort> mask, Vector128<ushort> source);

    /// <summary>void _mm256_mask_compressstoreu_epi8 (void * s, __mmask32 k, __m256i a) VPCOMPRESSB m256 {k1}{z}, ymm2</summary>
    public static void CompressStore(byte* address, Vector256<byte> mask, Vector256<byte> source);

    /// <summary>void _mm256_mask_compressstoreu_epi16 (void * s, __mmask16 k, __m256i a) VPCOMPRESSW m256 {k1}{z}, ymm2</summary>
    public static void CompressStore(short* address, Vector256<short> mask, Vector256<short> source);

    /// <summary>void _mm256_mask_compressstoreu_epi8 (void * s, __mmask32 k, __m256i a) VPCOMPRESSB m256 {k1}{z}, ymm2</summary>
    public static void CompressStore(sbyte* address, Vector256<sbyte> mask, Vector256<sbyte> source);

    /// <summary>void _mm256_mask_compressstoreu_epi16 (void * s, __mmask16 k, __m256i a) VPCOMPRESSW m256 {k1}{z}, ymm2</summary>
    public static void CompressStore(ushort* address, Vector256<ushort> mask, Vector256<ushort> source);

    /// <summary>__m128i _mm_mask_expand_epi8 (__m128i s, __mmask16 k, __m128i a) VPEXPANDB xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<byte> Expand(Vector128<byte> merge, Vector128<byte> mask, Vector128<byte> value);

    /// <summary>__m128i _mm_mask_expand_epi16 (__m128i s, __mmask8 k, __m128i a) VPEXPANDW xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<short> Expand(Vector128<short> merge, Vector128<short> mask, Vector128<short> value);

    /// <summary>__m128i _mm_mask_expand_epi8 (__m128i s, __mmask16 k, __m128i a) VPEXPANDB xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<sbyte> Expand(Vector128<sbyte> merge, Vector128<sbyte> mask, Vector128<sbyte> value);

    /// <summary>__m128i _mm_mask_expand_epi16 (__m128i s, __mmask8 k, __m128i a) VPEXPANDW xmm1 {k1}{z}, xmm2</summary>
    public static Vector128<ushort> Expand(Vector128<ushort> merge, Vector128<ushort> mask, Vector128<ushort> value);

    /// <summary>__m256i _mm256_mask_expand_epi8 (__m256i s, __mmask32 k, __m256i a) VPEXPANDB ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<byte> Expand(Vector256<byte> merge, Vector256<byte> mask, Vector256<byte> value);

    /// <summary>__m256i _mm256_mask_expand_epi16 (__m256i s, __mmask16 k, __m256i a) VPEXPANDW ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<short> Expand(Vector256<short> merge, Vector256<short> mask, Vector256<short> value);

    /// <summary>__m256i _mm256_mask_expand_epi8 (__m256i s, __mmask32 k, __m256i a) VPEXPANDB ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<sbyte> Expand(Vector256<sbyte> merge, Vector256<sbyte> mask, Vector256<sbyte> value);

    /// <summary>__m256i _mm256_mask_expand_epi16 (__m256i s, __mmask16 k, __m256i a) VPEXPANDW ymm1 {k1}{z}, ymm2</summary>
    public static Vector256<ushort> Expand(Vector256<ushort> merge, Vector256<ushort> mask, Vector256<ushort> value);

    /// <summary>__m128i _mm_mask_expandloadu_epi8 (__m128i s, __mmask16 k, void const * a) VPEXPANDB xmm1 {k1}{z}, m128</summary>
    public static Vector128<byte> ExpandLoad(byte* address, Vector128<byte> mask, Vector128<byte> merge);

    /// <summary>__m128i _mm_mask_expandloadu_epi16 (__m128i s, __mmask8 k, void const * a) VPEXPANDW xmm1 {k1}{z}, m128</summary>
    public static Vector128<short> ExpandLoad(short* address, Vector128<short> mask, Vector128<short> merge);

    /// <summary>__m128i _mm_mask_expandloadu_epi8 (__m128i s, __mmask16 k, void const * a) VPEXPANDB xmm1 {k1}{z}, m128</summary>
    public static Vector128<sbyte> ExpandLoad(sbyte* address, Vector128<sbyte> mask, Vector128<sbyte> merge);

    /// <summary>__m128i _mm_mask_expandloadu_epi16 (__m128i s, __mmask8 k, void const * a) VPEXPANDW xmm1 {k1}{z}, m128</summary>
    public static Vector128<ushort> ExpandLoad(ushort* address, Vector128<ushort> mask, Vector128<ushort> merge);

    /// <summary>__m256i _mm256_mask_expandloadu_epi8 (__m256i s, __mmask32 k, void const * a) VPEXPANDB ymm1 {k1}{z}, m256</summary>
    public static Vector256<byte> ExpandLoad(byte* address, Vector256<byte> mask, Vector256<byte> merge);

    /// <summary>__m256i _mm256_mask_expandloadu_epi16 (__m256i s, __mmask16 k, void const * a) VPEXPANDW ymm1 {k1}{z}, m256</summary>
    public static Vector256<short> ExpandLoad(short* address, Vector256<short> mask, Vector256<short> merge);

    /// <summary>__m256i _mm256_mask_expandloadu_epi8 (__m256i s, __mmask32 k, void const * a) VPEXPANDB ymm1 {k1}{z}, m256</summary>
    public static Vector256<sbyte> ExpandLoad(sbyte* address, Vector256<sbyte> mask, Vector256<sbyte> merge);

    /// <summary>__m256i _mm256_mask_expandloadu_epi16 (__m256i s, __mmask16 k, void const * a) VPEXPANDW ymm1 {k1}{z}, m256</summary>
    public static Vector256<ushort> ExpandLoad(ushort* address, Vector256<ushort> mask, Vector256<ushort> merge);
  }

  /// <summary>Provides access to the x86 AVX512VBMI2 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }
}
