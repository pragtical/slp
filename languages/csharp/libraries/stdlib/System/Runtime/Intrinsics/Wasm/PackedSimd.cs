using System.Runtime.Intrinsics.Wasm;

/// <summary>Use `PackedSimd` from `System.Runtime.Intrinsics.Wasm.PackedSimd`.</summary>
public class PackedSimd {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Splat(sbyte value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Splat(byte value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Splat(short value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Splat(ushort value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Splat(int value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Splat(uint value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Splat(long value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Splat(ulong value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Splat(float value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Splat(double value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Splat(IntPtr value);

  /// <summary>Call `PackedSimd.Splat(value)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Splat(UIntPtr value);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `int` value.</summary>
  public static int ExtractScalar(Vector128<sbyte> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `uint` value.</summary>
  public static uint ExtractScalar(Vector128<byte> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `int` value.</summary>
  public static int ExtractScalar(Vector128<short> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `uint` value.</summary>
  public static uint ExtractScalar(Vector128<ushort> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `int` value.</summary>
  public static int ExtractScalar(Vector128<int> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `uint` value.</summary>
  public static uint ExtractScalar(Vector128<uint> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `long` value.</summary>
  public static long ExtractScalar(Vector128<long> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `ulong` value.</summary>
  public static ulong ExtractScalar(Vector128<ulong> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `float` value.</summary>
  public static float ExtractScalar(Vector128<float> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `double` value.</summary>
  public static double ExtractScalar(Vector128<double> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `IntPtr` value.</summary>
  public static IntPtr ExtractScalar(Vector128<IntPtr> value, byte index);

  /// <summary>Call `PackedSimd.ExtractScalar(value, index)` to obtain a `UIntPtr` value.</summary>
  public static UIntPtr ExtractScalar(Vector128<UIntPtr> value, byte index);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> ReplaceScalar(Vector128<sbyte> vector, byte imm, int value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ReplaceScalar(Vector128<byte> vector, byte imm, uint value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ReplaceScalar(Vector128<short> vector, byte imm, int value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ReplaceScalar(Vector128<ushort> vector, byte imm, uint value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ReplaceScalar(Vector128<int> vector, byte imm, int value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ReplaceScalar(Vector128<uint> vector, byte imm, uint value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ReplaceScalar(Vector128<long> vector, byte imm, long value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ReplaceScalar(Vector128<ulong> vector, byte imm, ulong value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> ReplaceScalar(Vector128<float> vector, byte imm, float value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> ReplaceScalar(Vector128<double> vector, byte imm, double value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> ReplaceScalar(Vector128<IntPtr> vector, byte imm, IntPtr value);

  /// <summary>Call `PackedSimd.ReplaceScalar(vector, imm, value)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> ReplaceScalar(Vector128<UIntPtr> vector, byte imm, UIntPtr value);

  /// <summary>Call `PackedSimd.Swizzle(vector, indices)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Swizzle(Vector128<sbyte> vector, Vector128<sbyte> indices);

  /// <summary>Call `PackedSimd.Swizzle(vector, indices)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Swizzle(Vector128<byte> vector, Vector128<byte> indices);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Add(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Add(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Add(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Add(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Add(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Add(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Add(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Add(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Add(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Add(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Subtract(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Subtract(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Subtract(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Subtract(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Subtract(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Subtract(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Subtract(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Subtract(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Subtract(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Subtract(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Multiply(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Multiply(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Multiply(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Multiply(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Multiply(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Multiply(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Multiply(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Multiply(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Dot(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Dot(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Negate(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Negate(Vector128<byte> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Negate(Vector128<short> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Negate(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Negate(Vector128<int> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Negate(Vector128<uint> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Negate(Vector128<long> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Negate(Vector128<ulong> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Negate(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Negate(Vector128<UIntPtr> value);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> MultiplyWideningLower(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> MultiplyWideningLower(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningLower(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> MultiplyWideningLower(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> MultiplyWideningLower(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.MultiplyWideningLower(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> MultiplyWideningLower(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> MultiplyWideningUpper(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> MultiplyWideningUpper(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> MultiplyWideningUpper(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> MultiplyWideningUpper(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> MultiplyWideningUpper(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.MultiplyWideningUpper(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> MultiplyWideningUpper(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.AddPairwiseWidening(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> AddPairwiseWidening(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.AddPairwiseWidening(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> AddPairwiseWidening(Vector128<byte> value);

  /// <summary>Call `PackedSimd.AddPairwiseWidening(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> AddPairwiseWidening(Vector128<short> value);

  /// <summary>Call `PackedSimd.AddPairwiseWidening(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> AddPairwiseWidening(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.AddSaturate(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> AddSaturate(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.AddSaturate(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> AddSaturate(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.AddSaturate(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> AddSaturate(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.AddSaturate(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> AddSaturate(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.SubtractSaturate(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> SubtractSaturate(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.SubtractSaturate(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> SubtractSaturate(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.SubtractSaturate(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> SubtractSaturate(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.SubtractSaturate(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> SubtractSaturate(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.MultiplyRoundedSaturateQ15(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> MultiplyRoundedSaturateQ15(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Min(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Min(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Min(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Min(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Min(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Min(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Max(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Max(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Max(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Max(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Max(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Max(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.AverageRounded(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> AverageRounded(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.AverageRounded(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> AverageRounded(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Abs(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Abs(Vector128<short> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Abs(Vector128<int> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Abs(Vector128<long> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Abs(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> ShiftLeft(Vector128<sbyte> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ShiftLeft(Vector128<byte> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ShiftLeft(Vector128<short> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ShiftLeft(Vector128<ushort> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ShiftLeft(Vector128<int> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ShiftLeft(Vector128<uint> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ShiftLeft(Vector128<long> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ShiftLeft(Vector128<ulong> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> ShiftLeft(Vector128<IntPtr> value, int count);

  /// <summary>Call `PackedSimd.ShiftLeft(value, count)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> ShiftLeft(Vector128<UIntPtr> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> ShiftRightArithmetic(Vector128<sbyte> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ShiftRightArithmetic(Vector128<byte> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ShiftRightArithmetic(Vector128<short> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ShiftRightArithmetic(Vector128<ushort> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ShiftRightArithmetic(Vector128<int> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ShiftRightArithmetic(Vector128<uint> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ShiftRightArithmetic(Vector128<long> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ShiftRightArithmetic(Vector128<ulong> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> ShiftRightArithmetic(Vector128<IntPtr> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightArithmetic(value, count)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> ShiftRightArithmetic(Vector128<UIntPtr> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> ShiftRightLogical(Vector128<sbyte> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ShiftRightLogical(Vector128<byte> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ShiftRightLogical(Vector128<short> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ShiftRightLogical(Vector128<ushort> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ShiftRightLogical(Vector128<int> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ShiftRightLogical(Vector128<uint> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ShiftRightLogical(Vector128<long> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ShiftRightLogical(Vector128<ulong> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> ShiftRightLogical(Vector128<IntPtr> value, int count);

  /// <summary>Call `PackedSimd.ShiftRightLogical(value, count)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> ShiftRightLogical(Vector128<UIntPtr> value, int count);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> And(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> And(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> And(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> And(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> And(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> And(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> And(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> And(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> And(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> And(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> And(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.And(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> And(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Or(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Or(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Or(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Or(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Or(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Or(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Or(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Or(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Or(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Or(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Or(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.Or(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Or(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Xor(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Xor(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Xor(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Xor(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Xor(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Xor(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Xor(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Xor(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Xor(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Xor(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Xor(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.Xor(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Xor(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> Not(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> Not(Vector128<byte> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> Not(Vector128<short> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> Not(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> Not(Vector128<int> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Not(Vector128<uint> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> Not(Vector128<long> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> Not(Vector128<ulong> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Not(Vector128<float> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Not(Vector128<double> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Not(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.Not(value)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Not(Vector128<UIntPtr> value);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> AndNot(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> AndNot(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> AndNot(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> AndNot(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> AndNot(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> AndNot(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> AndNot(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> AndNot(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> AndNot(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> AndNot(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> AndNot(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.AndNot(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> AndNot(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> BitwiseSelect(Vector128<sbyte> left, Vector128<sbyte> right, Vector128<sbyte> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> BitwiseSelect(Vector128<byte> left, Vector128<byte> right, Vector128<byte> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> BitwiseSelect(Vector128<short> left, Vector128<short> right, Vector128<short> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> BitwiseSelect(Vector128<ushort> left, Vector128<ushort> right, Vector128<ushort> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> BitwiseSelect(Vector128<int> left, Vector128<int> right, Vector128<int> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> BitwiseSelect(Vector128<uint> left, Vector128<uint> right, Vector128<uint> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> BitwiseSelect(Vector128<long> left, Vector128<long> right, Vector128<long> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> BitwiseSelect(Vector128<ulong> left, Vector128<ulong> right, Vector128<ulong> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> BitwiseSelect(Vector128<float> left, Vector128<float> right, Vector128<float> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> BitwiseSelect(Vector128<double> left, Vector128<double> right, Vector128<double> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> BitwiseSelect(Vector128<IntPtr> left, Vector128<IntPtr> right, Vector128<IntPtr> select);

  /// <summary>Call `PackedSimd.BitwiseSelect(left, right, select)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> BitwiseSelect(Vector128<UIntPtr> left, Vector128<UIntPtr> right, Vector128<UIntPtr> select);

  /// <summary>Call `PackedSimd.PopCount(value)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> PopCount(Vector128<byte> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<byte> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<short> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<int> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<uint> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<long> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<ulong> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<float> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<double> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.AnyTrue(value)` to obtain a `bool` value.</summary>
  public static bool AnyTrue(Vector128<UIntPtr> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<byte> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<short> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<int> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<uint> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<long> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<ulong> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.AllTrue(value)` to obtain a `bool` value.</summary>
  public static bool AllTrue(Vector128<UIntPtr> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<byte> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<short> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<int> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<uint> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<long> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<ulong> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<IntPtr> value);

  /// <summary>Call `PackedSimd.Bitmask(value)` to obtain a `int` value.</summary>
  public static int Bitmask(Vector128<UIntPtr> value);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareEqual(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareEqual(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareEqual(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareEqual(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareEqual(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareEqual(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareEqual(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareEqual(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareEqual(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareEqual(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareEqual(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareEqual(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareEqual(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareNotEqual(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareNotEqual(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareNotEqual(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareNotEqual(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareNotEqual(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareNotEqual(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareNotEqual(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareNotEqual(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareNotEqual(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareNotEqual(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareNotEqual(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareNotEqual(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareNotEqual(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareLessThan(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareLessThan(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareLessThan(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareLessThan(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareLessThan(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareLessThan(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareLessThan(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareLessThan(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareLessThan(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareLessThan(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareLessThan(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareLessThan(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareLessThan(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareLessThanOrEqual(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareLessThanOrEqual(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareLessThanOrEqual(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareLessThanOrEqual(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareLessThanOrEqual(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareLessThanOrEqual(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareLessThanOrEqual(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareLessThanOrEqual(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareLessThanOrEqual(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareLessThanOrEqual(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareLessThanOrEqual(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareLessThanOrEqual(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareLessThanOrEqual(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareGreaterThan(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareGreaterThan(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareGreaterThan(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareGreaterThan(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareGreaterThan(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareGreaterThan(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareGreaterThan(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareGreaterThan(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareGreaterThan(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareGreaterThan(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareGreaterThan(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareGreaterThan(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareGreaterThan(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> CompareGreaterThanOrEqual(Vector128<sbyte> left, Vector128<sbyte> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> CompareGreaterThanOrEqual(Vector128<byte> left, Vector128<byte> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> CompareGreaterThanOrEqual(Vector128<short> left, Vector128<short> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> CompareGreaterThanOrEqual(Vector128<ushort> left, Vector128<ushort> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> CompareGreaterThanOrEqual(Vector128<int> left, Vector128<int> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> CompareGreaterThanOrEqual(Vector128<uint> left, Vector128<uint> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> CompareGreaterThanOrEqual(Vector128<long> left, Vector128<long> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> CompareGreaterThanOrEqual(Vector128<ulong> left, Vector128<ulong> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> CompareGreaterThanOrEqual(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> CompareGreaterThanOrEqual(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> CompareGreaterThanOrEqual(Vector128<IntPtr> left, Vector128<IntPtr> right);

  /// <summary>Call `PackedSimd.CompareGreaterThanOrEqual(left, right)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> CompareGreaterThanOrEqual(Vector128<UIntPtr> left, Vector128<UIntPtr> right);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> LoadVector128(sbyte* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> LoadVector128(byte* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> LoadVector128(short* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> LoadVector128(ushort* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> LoadVector128(int* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> LoadVector128(uint* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> LoadVector128(long* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> LoadVector128(ulong* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> LoadVector128(float* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> LoadVector128(double* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> LoadVector128(IntPtr* address);

  /// <summary>Call `PackedSimd.LoadVector128(address)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> LoadVector128(UIntPtr* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> LoadScalarVector128(int* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> LoadScalarVector128(uint* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> LoadScalarVector128(long* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> LoadScalarVector128(ulong* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> LoadScalarVector128(float* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> LoadScalarVector128(double* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> LoadScalarVector128(IntPtr* address);

  /// <summary>Call `PackedSimd.LoadScalarVector128(address)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> LoadScalarVector128(UIntPtr* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> LoadScalarAndSplatVector128(sbyte* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> LoadScalarAndSplatVector128(byte* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> LoadScalarAndSplatVector128(short* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> LoadScalarAndSplatVector128(ushort* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> LoadScalarAndSplatVector128(int* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> LoadScalarAndSplatVector128(uint* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> LoadScalarAndSplatVector128(long* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> LoadScalarAndSplatVector128(ulong* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> LoadScalarAndSplatVector128(float* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> LoadScalarAndSplatVector128(double* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> LoadScalarAndSplatVector128(IntPtr* address);

  /// <summary>Call `PackedSimd.LoadScalarAndSplatVector128(address)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> LoadScalarAndSplatVector128(UIntPtr* address);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> LoadScalarAndInsert(sbyte* address, Vector128<sbyte> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> LoadScalarAndInsert(byte* address, Vector128<byte> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> LoadScalarAndInsert(short* address, Vector128<short> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> LoadScalarAndInsert(ushort* address, Vector128<ushort> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> LoadScalarAndInsert(int* address, Vector128<int> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> LoadScalarAndInsert(uint* address, Vector128<uint> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> LoadScalarAndInsert(long* address, Vector128<long> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> LoadScalarAndInsert(ulong* address, Vector128<ulong> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> LoadScalarAndInsert(float* address, Vector128<float> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> LoadScalarAndInsert(double* address, Vector128<double> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> LoadScalarAndInsert(IntPtr* address, Vector128<IntPtr> vector, byte index);

  /// <summary>Call `PackedSimd.LoadScalarAndInsert(address, vector, index)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> LoadScalarAndInsert(UIntPtr* address, Vector128<UIntPtr> vector, byte index);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> LoadWideningVector128(sbyte* address);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> LoadWideningVector128(byte* address);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> LoadWideningVector128(short* address);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> LoadWideningVector128(ushort* address);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> LoadWideningVector128(int* address);

  /// <summary>Call `PackedSimd.LoadWideningVector128(address)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> LoadWideningVector128(uint* address);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(sbyte* address, Vector128<sbyte> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(byte* address, Vector128<byte> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(short* address, Vector128<short> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(ushort* address, Vector128<ushort> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(int* address, Vector128<int> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(uint* address, Vector128<uint> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(long* address, Vector128<long> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(ulong* address, Vector128<ulong> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(float* address, Vector128<float> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(double* address, Vector128<double> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(IntPtr* address, Vector128<IntPtr> source);

  /// <summary>Call `PackedSimd.Store(address, source)`.</summary>
  public static void Store(UIntPtr* address, Vector128<UIntPtr> source);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(sbyte* address, Vector128<sbyte> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(byte* address, Vector128<byte> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(short* address, Vector128<short> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(ushort* address, Vector128<ushort> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(int* address, Vector128<int> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(uint* address, Vector128<uint> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(long* address, Vector128<long> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(ulong* address, Vector128<ulong> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(float* address, Vector128<float> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(double* address, Vector128<double> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(IntPtr* address, Vector128<IntPtr> source, byte index);

  /// <summary>Call `PackedSimd.StoreSelectedScalar(address, source, index)`.</summary>
  public static void StoreSelectedScalar(UIntPtr* address, Vector128<UIntPtr> source, byte index);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Negate(Vector128<float> value);

  /// <summary>Call `PackedSimd.Negate(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Negate(Vector128<double> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Abs(Vector128<float> value);

  /// <summary>Call `PackedSimd.Abs(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Abs(Vector128<double> value);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Min(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Min(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Min(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Max(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Max(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Max(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.PseudoMin(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> PseudoMin(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.PseudoMin(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> PseudoMin(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.PseudoMax(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> PseudoMax(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.PseudoMax(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> PseudoMax(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Add(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Add(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Add(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Subtract(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Subtract(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Subtract(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Divide(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Divide(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Divide(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Divide(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Multiply(Vector128<float> left, Vector128<float> right);

  /// <summary>Call `PackedSimd.Multiply(left, right)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Multiply(Vector128<double> left, Vector128<double> right);

  /// <summary>Call `PackedSimd.Sqrt(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Sqrt(Vector128<float> value);

  /// <summary>Call `PackedSimd.Sqrt(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Sqrt(Vector128<double> value);

  /// <summary>Call `PackedSimd.Ceiling(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Ceiling(Vector128<float> value);

  /// <summary>Call `PackedSimd.Ceiling(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Ceiling(Vector128<double> value);

  /// <summary>Call `PackedSimd.Floor(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Floor(Vector128<float> value);

  /// <summary>Call `PackedSimd.Floor(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Floor(Vector128<double> value);

  /// <summary>Call `PackedSimd.Truncate(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Truncate(Vector128<float> value);

  /// <summary>Call `PackedSimd.Truncate(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Truncate(Vector128<double> value);

  /// <summary>Call `PackedSimd.RoundToNearest(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> RoundToNearest(Vector128<float> value);

  /// <summary>Call `PackedSimd.RoundToNearest(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> RoundToNearest(Vector128<double> value);

  /// <summary>Call `PackedSimd.ConvertToSingle(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> ConvertToSingle(Vector128<int> value);

  /// <summary>Call `PackedSimd.ConvertToSingle(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> ConvertToSingle(Vector128<uint> value);

  /// <summary>Call `PackedSimd.ConvertToSingle(value)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> ConvertToSingle(Vector128<double> value);

  /// <summary>Call `PackedSimd.ConvertToDoubleLower(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> ConvertToDoubleLower(Vector128<int> value);

  /// <summary>Call `PackedSimd.ConvertToDoubleLower(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> ConvertToDoubleLower(Vector128<uint> value);

  /// <summary>Call `PackedSimd.ConvertToDoubleLower(value)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> ConvertToDoubleLower(Vector128<float> value);

  /// <summary>Call `PackedSimd.ConvertToInt32Saturate(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ConvertToInt32Saturate(Vector128<float> value);

  /// <summary>Call `PackedSimd.ConvertToUInt32Saturate(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ConvertToUInt32Saturate(Vector128<float> value);

  /// <summary>Call `PackedSimd.ConvertToInt32Saturate(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ConvertToInt32Saturate(Vector128<double> value);

  /// <summary>Call `PackedSimd.ConvertToUInt32Saturate(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ConvertToUInt32Saturate(Vector128<double> value);

  /// <summary>Call `PackedSimd.ConvertNarrowingSaturateSigned(lower, upper)` to obtain a `Vector128&lt;sbyte&gt;` value.</summary>
  public static Vector128<sbyte> ConvertNarrowingSaturateSigned(Vector128<short> lower, Vector128<short> upper);

  /// <summary>Call `PackedSimd.ConvertNarrowingSaturateSigned(lower, upper)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ConvertNarrowingSaturateSigned(Vector128<int> lower, Vector128<int> upper);

  /// <summary>Call `PackedSimd.ConvertNarrowingSaturateUnsigned(lower, upper)` to obtain a `Vector128&lt;byte&gt;` value.</summary>
  public static Vector128<byte> ConvertNarrowingSaturateUnsigned(Vector128<short> lower, Vector128<short> upper);

  /// <summary>Call `PackedSimd.ConvertNarrowingSaturateUnsigned(lower, upper)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ConvertNarrowingSaturateUnsigned(Vector128<int> lower, Vector128<int> upper);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> SignExtendWideningLower(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> SignExtendWideningLower(Vector128<byte> value);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> SignExtendWideningLower(Vector128<short> value);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> SignExtendWideningLower(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> SignExtendWideningLower(Vector128<int> value);

  /// <summary>Call `PackedSimd.SignExtendWideningLower(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> SignExtendWideningLower(Vector128<uint> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> SignExtendWideningUpper(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> SignExtendWideningUpper(Vector128<byte> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> SignExtendWideningUpper(Vector128<short> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> SignExtendWideningUpper(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> SignExtendWideningUpper(Vector128<int> value);

  /// <summary>Call `PackedSimd.SignExtendWideningUpper(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> SignExtendWideningUpper(Vector128<uint> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ZeroExtendWideningLower(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ZeroExtendWideningLower(Vector128<byte> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ZeroExtendWideningLower(Vector128<short> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ZeroExtendWideningLower(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ZeroExtendWideningLower(Vector128<int> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningLower(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ZeroExtendWideningLower(Vector128<uint> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;short&gt;` value.</summary>
  public static Vector128<short> ZeroExtendWideningUpper(Vector128<sbyte> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;ushort&gt;` value.</summary>
  public static Vector128<ushort> ZeroExtendWideningUpper(Vector128<byte> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;int&gt;` value.</summary>
  public static Vector128<int> ZeroExtendWideningUpper(Vector128<short> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> ZeroExtendWideningUpper(Vector128<ushort> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;long&gt;` value.</summary>
  public static Vector128<long> ZeroExtendWideningUpper(Vector128<int> value);

  /// <summary>Call `PackedSimd.ZeroExtendWideningUpper(value)` to obtain a `Vector128&lt;ulong&gt;` value.</summary>
  public static Vector128<ulong> ZeroExtendWideningUpper(Vector128<uint> value);
}
