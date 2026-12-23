using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to the x86 AVXVNNI hardware instructions via intrinsics.</summary>
public class AvxVnniInt16 : Avx2 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningAndAdd(Vector128<int> addend, Vector128<short> left, Vector128<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningAndAdd(Vector128<int> addend, Vector128<ushort> left, Vector128<short> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> MultiplyWideningAndAdd(Vector128<uint> addend, Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector256&lt;int&gt;` value.</summary>
  public static Vector256<int> MultiplyWideningAndAdd(Vector256<int> addend, Vector256<short> left, Vector256<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector256&lt;int&gt;` value.</summary>
  public static Vector256<int> MultiplyWideningAndAdd(Vector256<int> addend, Vector256<ushort> left, Vector256<short> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector256&lt;uint&gt;` value.</summary>
  public static Vector256<uint> MultiplyWideningAndAdd(Vector256<uint> addend, Vector256<ushort> left, Vector256<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningAndAddSaturate(Vector128<int> addend, Vector128<short> left, Vector128<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningAndAddSaturate(Vector128<int> addend, Vector128<ushort> left, Vector128<short> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> MultiplyWideningAndAddSaturate(Vector128<uint> addend, Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector256&lt;int&gt;` value.</summary>
  public static Vector256<int> MultiplyWideningAndAddSaturate(Vector256<int> addend, Vector256<short> left, Vector256<ushort> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector256&lt;int&gt;` value.</summary>
  public static Vector256<int> MultiplyWideningAndAddSaturate(Vector256<int> addend, Vector256<ushort> left, Vector256<short> right);

  /// <summary>Call `AvxVnniInt16.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector256&lt;uint&gt;` value.</summary>
  public static Vector256<uint> MultiplyWideningAndAddSaturate(Vector256<uint> addend, Vector256<ushort> left, Vector256<ushort> right);

  /// <summary>Provides access to the x86 AVX-VNNI-INT8 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }

  /// <summary>Provides access to the x86 AVX10.2/512 hardware instructions for AVX-VNNI-INT16 via intrinsics.</summary>
  public class V512 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>Call `V512.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAdd(Vector512<int> addend, Vector512<short> left, Vector512<ushort> right);

    /// <summary>Call `V512.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAdd(Vector512<int> addend, Vector512<ushort> left, Vector512<short> right);

    /// <summary>Call `V512.MultiplyWideningAndAdd(addend, left, right)` to obtain a `Vector512&lt;uint&gt;` value.</summary>
    public static Vector512<uint> MultiplyWideningAndAdd(Vector512<uint> addend, Vector512<ushort> left, Vector512<ushort> right);

    /// <summary>Call `V512.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAddSaturate(Vector512<int> addend, Vector512<short> left, Vector512<ushort> right);

    /// <summary>Call `V512.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector512&lt;int&gt;` value.</summary>
    public static Vector512<int> MultiplyWideningAndAddSaturate(Vector512<int> addend, Vector512<ushort> left, Vector512<short> right);

    /// <summary>Call `V512.MultiplyWideningAndAddSaturate(addend, left, right)` to obtain a `Vector512&lt;uint&gt;` value.</summary>
    public static Vector512<uint> MultiplyWideningAndAddSaturate(Vector512<uint> addend, Vector512<ushort> left, Vector512<ushort> right);
  }
}
