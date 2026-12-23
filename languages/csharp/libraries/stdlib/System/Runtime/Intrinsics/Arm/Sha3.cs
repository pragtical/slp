using System.Runtime.Intrinsics.Arm;

/// <summary>Use `Sha3` from `System.Runtime.Intrinsics.Arm.Sha3`.</summary>
public class Sha3 : ArmBase {

  /// <summary>Access the `bool` property `Sha3.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> BitwiseClearXor(Vector128<byte> xor, Vector128<byte> value, Vector128<byte> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> BitwiseClearXor(Vector128<short> xor, Vector128<short> value, Vector128<short> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> BitwiseClearXor(Vector128<int> xor, Vector128<int> value, Vector128<int> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> BitwiseClearXor(Vector128<long> xor, Vector128<long> value, Vector128<long> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> BitwiseClearXor(Vector128<sbyte> xor, Vector128<sbyte> value, Vector128<sbyte> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> BitwiseClearXor(Vector128<ushort> xor, Vector128<ushort> value, Vector128<ushort> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> BitwiseClearXor(Vector128<uint> xor, Vector128<uint> value, Vector128<uint> mask);

  /// <summary>Call `Sha3.BitwiseClearXor(xor, value, mask)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> BitwiseClearXor(Vector128<ulong> xor, Vector128<ulong> value, Vector128<ulong> mask);

  /// <summary>Call `Sha3.BitwiseRotateLeftBy1AndXor(xor, rol1)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> BitwiseRotateLeftBy1AndXor(Vector128<ulong> xor, Vector128<ulong> rol1);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Xor(Vector128<byte> value1, Vector128<byte> value2, Vector128<byte> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Xor(Vector128<short> value1, Vector128<short> value2, Vector128<short> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Xor(Vector128<int> value1, Vector128<int> value2, Vector128<int> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Xor(Vector128<long> value1, Vector128<long> value2, Vector128<long> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Xor(Vector128<sbyte> value1, Vector128<sbyte> value2, Vector128<sbyte> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Xor(Vector128<ushort> value1, Vector128<ushort> value2, Vector128<ushort> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Xor(Vector128<uint> value1, Vector128<uint> value2, Vector128<uint> value3);

  /// <summary>Call `Sha3.Xor(value1, value2, value3)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Xor(Vector128<ulong> value1, Vector128<ulong> value2, Vector128<ulong> value3);

  /// <summary>Call `Sha3.XorRotateRight(left, right, count)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> XorRotateRight(Vector128<ulong> left, Vector128<ulong> right, byte count);

  /// <summary>Use `Arm64` from `System.Runtime.Intrinsics.Arm.Sha3.Arm64`.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Access the `bool` property `Arm64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
