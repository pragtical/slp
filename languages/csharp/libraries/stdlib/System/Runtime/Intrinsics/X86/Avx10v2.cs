using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to X86 AVX10.2 hardware instructions via intrinsics</summary>
public class Avx10v2 : Avx10v1 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>VMINMAXPD xmm1{k1}{z}, xmm2, xmm3/m128/m64bcst, imm8</summary>
  public static Vector128<double> MinMax(Vector128<double> left, Vector128<double> right, byte control);

  /// <summary>VMINMAXPD ymm1{k1}{z}, ymm2, ymm3/m256/m64bcst {sae}, imm8</summary>
  public static Vector256<double> MinMax(Vector256<double> left, Vector256<double> right, byte control);

  /// <summary>VMINMAXPS xmm1{k1}{z}, xmm2, xmm3/m128/m32bcst, imm8</summary>
  public static Vector128<float> MinMax(Vector128<float> left, Vector128<float> right, byte control);

  /// <summary>VMINMAXPS ymm1{k1}{z}, ymm2, ymm3/m256/m32bcst {sae}, imm8</summary>
  public static Vector256<float> MinMax(Vector256<float> left, Vector256<float> right, byte control);

  /// <summary>VMINMAXSD xmm1{k1}{z}, xmm2, xmm3/m64 {sae}, imm8</summary>
  public static Vector128<double> MinMaxScalar(Vector128<double> left, Vector128<double> right, byte control);

  /// <summary>VMINMAXSS xmm1{k1}{z}, xmm2, xmm3/m32 {sae}, imm8</summary>
  public static Vector128<float> MinMaxScalar(Vector128<float> left, Vector128<float> right, byte control);

  /// <summary>VCVTPS2IBS xmm1{k1}{z}, xmm2/m128/m32bcst</summary>
  public static Vector128<int> ConvertToSByteWithSaturationAndZeroExtendToInt32(Vector128<float> value);

  /// <summary>VCVTPS2IBS ymm1{k1}{z}, ymm2/m256/m32bcst {er}</summary>
  public static Vector256<int> ConvertToSByteWithSaturationAndZeroExtendToInt32(Vector256<float> value);

  /// <summary>VCVTPS2IUBS xmm1{k1}{z}, xmm2/m128/m32bcst</summary>
  public static Vector128<int> ConvertToByteWithSaturationAndZeroExtendToInt32(Vector128<float> value);

  /// <summary>VCVTPS2IUBS ymm1{k1}{z}, ymm2/m256/m32bcst {er}</summary>
  public static Vector256<int> ConvertToByteWithSaturationAndZeroExtendToInt32(Vector256<float> value);

  /// <summary>VCVTTPS2IBS xmm1{k1}{z}, xmm2/m128/m32bcst</summary>
  public static Vector128<int> ConvertToSByteWithTruncatedSaturationAndZeroExtendToInt32(Vector128<float> value);

  /// <summary>VCVTTPS2IBS ymm1{k1}{z}, ymm2/m256/m32bcst {sae}</summary>
  public static Vector256<int> ConvertToSByteWithTruncatedSaturationAndZeroExtendToInt32(Vector256<float> value);

  /// <summary>VCVTTPS2IUBS xmm1{k1}{z}, xmm2/m128/m32bcst</summary>
  public static Vector128<int> ConvertToByteWithTruncatedSaturationAndZeroExtendToInt32(Vector128<float> value);

  /// <summary>VCVTTPS2IUBS ymm1{k1}{z}, ymm2/m256/m32bcst {sae}</summary>
  public static Vector256<int> ConvertToByteWithTruncatedSaturationAndZeroExtendToInt32(Vector256<float> value);

  /// <summary>VMOVD xmm1, xmm2/m32</summary>
  public static Vector128<int> MoveScalar(Vector128<int> value);

  /// <summary>VMOVD xmm1, xmm2/m32</summary>
  public static Vector128<uint> MoveScalar(Vector128<uint> value);

  /// <summary>VMOVW xmm1, xmm2/m16</summary>
  public static Vector128<short> MoveScalar(Vector128<short> value);

  /// <summary>VMOVW xmm1, xmm2/m16</summary>
  public static Vector128<ushort> MoveScalar(Vector128<ushort> value);

  /// <summary>VMOVW xmm1/m16, xmm2</summary>
  public static void StoreScalar(short* address, Vector128<short> source);

  /// <summary>VMOVW xmm1/m16, xmm2</summary>
  public static void StoreScalar(ushort* address, Vector128<ushort> source);

  /// <summary>Provides access to the x86 AVX10.2 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }

  /// <summary>Provides access to the x86 AVX10.2/512 hardware instructions via intrinsics.</summary>
  public class V512 : V512 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>VMINMAXPD zmm1{k1}{z}, zmm2, zmm3/m512/m64bcst {sae}, imm8</summary>
    public static Vector512<double> MinMax(Vector512<double> left, Vector512<double> right, byte control);

    /// <summary>VMINMAXPS zmm1{k1}{z}, zmm2, zmm3/m512/m32bcst {sae}, imm8</summary>
    public static Vector512<float> MinMax(Vector512<float> left, Vector512<float> right, byte control);

    /// <summary>VCVTPS2IBS zmm1{k1}{z}, zmm2/m512/m32bcst {er}</summary>
    public static Vector512<int> ConvertToSByteWithSaturationAndZeroExtendToInt32(Vector512<float> value);

    /// <summary>VCVTPS2IBS zmm1{k1}{z}, zmm2/m512/m32bcst {er}</summary>
    public static Vector512<int> ConvertToSByteWithSaturationAndZeroExtendToInt32(Vector512<float> value, FloatRoundingMode mode);

    /// <summary>VCVTPS2IUBS zmm1{k1}{z}, zmm2/m512/m32bcst {er}</summary>
    public static Vector512<int> ConvertToByteWithSaturationAndZeroExtendToInt32(Vector512<float> value);

    /// <summary>VCVTPS2IUBS zmm1{k1}{z}, zmm2/m512/m32bcst {er}</summary>
    public static Vector512<int> ConvertToByteWithSaturationAndZeroExtendToInt32(Vector512<float> value, FloatRoundingMode mode);

    /// <summary>VCVTTPS2IBS zmm1{k1}{z}, zmm2/m512/m32bcst {sae}</summary>
    public static Vector512<int> ConvertToSByteWithTruncatedSaturationAndZeroExtendToInt32(Vector512<float> value);

    /// <summary>VCVTTPS2IUBS zmm1{k1}{z}, zmm2/m512/m32bcst {sae}</summary>
    public static Vector512<int> ConvertToByteWithTruncatedSaturationAndZeroExtendToInt32(Vector512<float> value);

    /// <summary>VMPSADBW zmm1{k1}{z}, zmm2, zmm3/m512, imm8</summary>
    public static Vector512<ushort> MultipleSumAbsoluteDifferences(Vector512<byte> left, Vector512<byte> right, byte mask);

    /// <summary>Provides access to the x86 AVX10.2/512 hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
    public class X64 : X64 {

      /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
      /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
      public static bool IsSupported { get; }
    }
  }
}
