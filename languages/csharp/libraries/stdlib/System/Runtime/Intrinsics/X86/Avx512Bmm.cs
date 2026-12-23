using System.Runtime.Intrinsics.X86;

/// <summary>Use `Avx512Bmm` from `System.Runtime.Intrinsics.X86.Avx512Bmm`.</summary>
public class Avx512Bmm : Avx512F {

  /// <summary>Access the `bool` property `Avx512Bmm.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `Avx512Bmm.ReverseBits(values)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ReverseBits(Vector128<byte> values);

  /// <summary>Call `Avx512Bmm.ReverseBits(values)` to obtain a `Vector256&lt;byte&gt;` value.</summary>
  public static Vector256<byte> ReverseBits(Vector256<byte> values);

  /// <summary>Call `Avx512Bmm.ReverseBits(values)` to obtain a `Vector512&lt;byte&gt;` value.</summary>
  public static Vector512<byte> ReverseBits(Vector512<byte> values);

  /// <summary>Call `Avx512Bmm.BitMultiplyMatrix16x16WithOrReduction(addend, left, right)` to obtain a `Vector256&lt;ushort&gt;` value.</summary>
  public static Vector256<ushort> BitMultiplyMatrix16x16WithOrReduction(Vector256<ushort> addend, Vector256<ushort> left, Vector256<ushort> right);

  /// <summary>Call `Avx512Bmm.BitMultiplyMatrix16x16WithOrReduction(addend, left, right)` to obtain a `Vector512&lt;ushort&gt;` value.</summary>
  public static Vector512<ushort> BitMultiplyMatrix16x16WithOrReduction(Vector512<ushort> addend, Vector512<ushort> left, Vector512<ushort> right);

  /// <summary>Call `Avx512Bmm.BitMultiplyMatrix16x16WithXorReduction(addend, left, right)` to obtain a `Vector256&lt;ushort&gt;` value.</summary>
  public static Vector256<ushort> BitMultiplyMatrix16x16WithXorReduction(Vector256<ushort> addend, Vector256<ushort> left, Vector256<ushort> right);

  /// <summary>Call `Avx512Bmm.BitMultiplyMatrix16x16WithXorReduction(addend, left, right)` to obtain a `Vector512&lt;ushort&gt;` value.</summary>
  public static Vector512<ushort> BitMultiplyMatrix16x16WithXorReduction(Vector512<ushort> addend, Vector512<ushort> left, Vector512<ushort> right);

  /// <summary>Use `X64` from `System.Runtime.Intrinsics.X86.Avx512Bmm.X64`.</summary>
  public class X64 : X64 {

    /// <summary>Access the `bool` property `X64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
