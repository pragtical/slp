using System.Runtime.Intrinsics.X86;

/// <summary>This class provides access to Intel BMI2 hardware instructions via intrinsics.</summary>
public class Bmi2 : X86Base {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>unsigned int _mulx_u32 (unsigned int a, unsigned int b, unsigned int* hi) MULX r32a, r32b, reg/m32</summary>
  public static uint MultiplyNoFlags(uint left, uint right);

  /// <summary>unsigned int _mulx_u32 (unsigned int a, unsigned int b, unsigned int* hi) MULX r32a, r32b, reg/m32</summary>
  public static uint MultiplyNoFlags(uint left, uint right, uint* low);

  /// <summary>unsigned int _pdep_u32 (unsigned int a, unsigned int mask) PDEP r32a, r32b, reg/m32</summary>
  public static uint ParallelBitDeposit(uint value, uint mask);

  /// <summary>unsigned int _pext_u32 (unsigned int a, unsigned int mask) PEXT r32a, r32b, reg/m32</summary>
  public static uint ParallelBitExtract(uint value, uint mask);

  /// <summary>unsigned int _bzhi_u32 (unsigned int a, unsigned int index) BZHI r32a, reg/m32, r32b</summary>
  public static uint ZeroHighBits(uint value, uint index);

  /// <summary>Provides access to the x86 BMI2 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>unsigned __int64 _mulx_u64 (unsigned __int64 a, unsigned __int64 b, unsigned __int64* hi) MULX r64a, r64b, reg/m64</summary>
    public static ulong MultiplyNoFlags(ulong left, ulong right);

    /// <summary>unsigned __int64 _mulx_u64 (unsigned __int64 a, unsigned __int64 b, unsigned __int64* hi) MULX r64a, r64b, reg/m64</summary>
    public static ulong MultiplyNoFlags(ulong left, ulong right, ulong* low);

    /// <summary>unsigned __int64 _pdep_u64 (unsigned __int64 a, unsigned __int64 mask) PDEP r64a, r64b, reg/m64</summary>
    public static ulong ParallelBitDeposit(ulong value, ulong mask);

    /// <summary>unsigned __int64 _pext_u64 (unsigned __int64 a, unsigned __int64 mask) PEXT r64a, r64b, reg/m64</summary>
    public static ulong ParallelBitExtract(ulong value, ulong mask);

    /// <summary>unsigned __int64 _bzhi_u64 (unsigned __int64 a, unsigned int index) BZHI r64a, reg/m32, r64b</summary>
    public static ulong ZeroHighBits(ulong value, ulong index);
  }
}
