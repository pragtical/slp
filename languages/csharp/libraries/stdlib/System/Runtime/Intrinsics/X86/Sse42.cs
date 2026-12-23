using System.Runtime.Intrinsics.X86;

/// <summary>This class provides access to Intel SSE4.2 hardware instructions via intrinsics.</summary>
public class Sse42 : Sse41 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>__m128i _mm_cmpgt_epi64 (__m128i a, __m128i b) PCMPGTQ xmm, xmm/m128</summary>
  public static Vector128<long> CompareGreaterThan(Vector128<long> left, Vector128<long> right);

  /// <summary>unsigned int _mm_crc32_u8 (unsigned int crc, unsigned char v) CRC32 reg, reg/m8</summary>
  public static uint Crc32(uint crc, byte data);

  /// <summary>unsigned int _mm_crc32_u16 (unsigned int crc, unsigned short v) CRC32 reg, reg/m16</summary>
  public static uint Crc32(uint crc, ushort data);

  /// <summary>unsigned int _mm_crc32_u32 (unsigned int crc, unsigned int v) CRC32 reg, reg/m32</summary>
  public static uint Crc32(uint crc, uint data);

  /// <summary>Provides access to the x86 SSE4.2 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>unsigned __int64 _mm_crc32_u64 (unsigned __int64 crc, unsigned __int64 v) CRC32 reg, reg/m64</summary>
    public static ulong Crc32(ulong crc, ulong data);
  }
}
