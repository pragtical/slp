using System.Runtime.Intrinsics.Arm;

/// <summary>This class provides access to the ARM Crc32 hardware instructions via intrinsics.</summary>
public class Crc32 : ArmBase {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>uint32_t __crc32b (uint32_t a, uint8_t b) A32: CRC32B Rd, Rn, Rm A64: CRC32B Wd, Wn, Wm</summary>
  public static uint ComputeCrc32(uint crc, byte data);

  /// <summary>Call `Crc32.ComputeCrc32(crc, data)` to obtain a `uint` value.</summary>
  public static uint ComputeCrc32(uint crc, UIntPtr data);

  /// <summary>uint32_t __crc32w (uint32_t a, uint32_t b) A32: CRC32W Rd, Rn, Rm A64: CRC32W Wd, Wn, Wm</summary>
  public static uint ComputeCrc32(uint crc, uint data);

  /// <summary>uint32_t __crc32h (uint32_t a, uint16_t b) A32: CRC32H Rd, Rn, Rm A64: CRC32H Wd, Wn, Wm</summary>
  public static uint ComputeCrc32(uint crc, ushort data);

  /// <summary>uint32_t __crc32cb (uint32_t a, uint8_t b) A32: CRC32CB Rd, Rn, Rm A64: CRC32CB Wd, Wn, Wm</summary>
  public static uint ComputeCrc32C(uint crc, byte data);

  /// <summary>Call `Crc32.ComputeCrc32C(crc, data)` to obtain a `uint` value.</summary>
  public static uint ComputeCrc32C(uint crc, UIntPtr data);

  /// <summary>uint32_t __crc32cw (uint32_t a, uint32_t b) A32: CRC32CW Rd, Rn, Rm A64: CRC32CW Wd, Wn, Wm</summary>
  public static uint ComputeCrc32C(uint crc, uint data);

  /// <summary>uint32_t __crc32ch (uint32_t a, uint16_t b) A32: CRC32CH Rd, Rn, Rm A64: CRC32CH Wd, Wn, Wm</summary>
  public static uint ComputeCrc32C(uint crc, ushort data);

  /// <summary>Provides access to the ARM Crc32 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>uint32_t __crc32d (uint32_t a, uint64_t b) A64: CRC32X Wd, Wn, Xm</summary>
    public static uint ComputeCrc32(uint crc, ulong data);

    /// <summary>uint32_t __crc32cd (uint32_t a, uint64_t b) A64: CRC32CX Wd, Wn, Xm</summary>
    public static uint ComputeCrc32C(uint crc, ulong data);
  }
}
