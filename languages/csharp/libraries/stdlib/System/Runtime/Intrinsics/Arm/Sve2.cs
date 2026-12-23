using System.Runtime.Intrinsics.Arm;

/// <summary>This class provides access to the ARM SVE hardware instructions via intrinsics</summary>
public class Sve2 : Sve {

  /// <summary>Access the `bool` property `Sve2.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>svint8_t svqabs[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svqabs[_s8]_x(svbool_t pg, svint8_t op) svint8_t svqabs[_s8]_z(svbool_t pg, svint8_t op) SQABS Ztied.B, Pg/M, Zop.B SQABS Ztied.B, Pg/M, Ztied.B</summary>
  public static Vector<sbyte> AbsSaturate(Vector<sbyte> value);

  /// <summary>svint16_t svqabs[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svqabs[_s16]_x(svbool_t pg, svint16_t op) svint16_t svqabs[_s16]_z(svbool_t pg, svint16_t op) SQABS Ztied.H, Pg/M, Zop.H SQABS Ztied.H, Pg/M, Ztied.H</summary>
  public static Vector<short> AbsSaturate(Vector<short> value);

  /// <summary>svint32_t svqabs[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svqabs[_s32]_x(svbool_t pg, svint32_t op) svint32_t svqabs[_s32]_z(svbool_t pg, svint32_t op) SQABS Ztied.S, Pg/M, Zop.S SQABS Ztied.S, Pg/M, Ztied.S</summary>
  public static Vector<int> AbsSaturate(Vector<int> value);

  /// <summary>svint64_t svqabs[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svqabs[_s64]_x(svbool_t pg, svint64_t op) svint64_t svqabs[_s64]_z(svbool_t pg, svint64_t op) SQABS Ztied.D, Pg/M, Zop.D SQABS Ztied.D, Pg/M, Ztied.D</summary>
  public static Vector<long> AbsSaturate(Vector<long> value);

  /// <summary>svuint8_t svaba_u8 UABA Ztied1.B, Zop2.B, Zop3.B</summary>
  public static Vector<byte> AbsoluteDifferenceAdd(Vector<byte> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svaba_s16 SABA Ztied1.H, Zop2.H, Zop3.H</summary>
  public static Vector<short> AbsoluteDifferenceAdd(Vector<short> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svaba_s32 SABA Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<int> AbsoluteDifferenceAdd(Vector<int> addend, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svaba_s64 SABA Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> AbsoluteDifferenceAdd(Vector<long> addend, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svaba_s8 SABA Ztied1.B, Zop2.B, Zop3.B</summary>
  public static Vector<sbyte> AbsoluteDifferenceAdd(Vector<sbyte> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svaba_u16 UABA Ztied1.H, Zop2.H, Zop3.H</summary>
  public static Vector<ushort> AbsoluteDifferenceAdd(Vector<ushort> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svaba_u32 UABA Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<uint> AbsoluteDifferenceAdd(Vector<uint> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svaba_u64 UABA Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> AbsoluteDifferenceAdd(Vector<ulong> addend, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint16_t svabalb_s16 SABALB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> AbsoluteDifferenceWideningLowerAndAddEven(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svabalb_s32 SABALB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> AbsoluteDifferenceWideningLowerAndAddEven(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svabalb_s64 SABALB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> AbsoluteDifferenceWideningLowerAndAddEven(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svabalb_u16 UABALB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> AbsoluteDifferenceWideningLowerAndAddEven(Vector<ushort> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svabalb_u32 UABALB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> AbsoluteDifferenceWideningLowerAndAddEven(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svabalb_u64 UABALB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> AbsoluteDifferenceWideningLowerAndAddEven(Vector<ulong> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svabalt_s16 SABALT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svabalt_s32 SABALT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svabalt_s64 SABALT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svabalt_u16 UABALT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<ushort> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svabalt_u32 UABALT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svabalt_u64 UABALT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> AbsoluteDifferenceWideningLowerAndAddOdd(Vector<ulong> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svabdlb_s16 SABDLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> AbsoluteDifferenceWideningEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svabdlb_s32 SABDLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> AbsoluteDifferenceWideningEven(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svabdlb_s64 SABDLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> AbsoluteDifferenceWideningEven(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svabdlb_u16 UABDLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> AbsoluteDifferenceWideningEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svabdlb_u32 UABDLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> AbsoluteDifferenceWideningEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svabdlb_u64 UABDLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> AbsoluteDifferenceWideningEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svabdlt_s16 SABDLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> AbsoluteDifferenceWideningOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svabdlt_s32 SABDLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> AbsoluteDifferenceWideningOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svabdlt_s64 SABDLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> AbsoluteDifferenceWideningOdd(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svabdlt_u16 UABDLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> AbsoluteDifferenceWideningOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svabdlt_u32 UABDLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> AbsoluteDifferenceWideningOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svabdlt_u64 UABDLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> AbsoluteDifferenceWideningOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svadclb_u32 ADCLB Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<uint> AddCarryWideningEven(Vector<uint> left, Vector<uint> right, Vector<uint> carry);

  /// <summary>svuint64_t svadclb_u64 ADCLB Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> AddCarryWideningEven(Vector<ulong> left, Vector<ulong> right, Vector<ulong> carry);

  /// <summary>svuint32_t svadclt_u32 ADCLT Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<uint> AddCarryWideningOdd(Vector<uint> left, Vector<uint> right, Vector<uint> carry);

  /// <summary>svuint64_t svadclt_u64 ADCLT Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> AddCarryWideningOdd(Vector<ulong> left, Vector<ulong> right, Vector<ulong> carry);

  /// <summary>svuint8_t svaddhnb_u16 ADDHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> AddHighNarrowingEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svaddhnb_s32 ADDHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> AddHighNarrowingEven(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svaddhnb_s64 ADDHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> AddHighNarrowingEven(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svaddhnb_s16 ADDHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> AddHighNarrowingEven(Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svaddhnb_u32 ADDHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> AddHighNarrowingEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svaddhnb_u64 ADDHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> AddHighNarrowingEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svaddhnt_u16 ADDHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> AddHighNarrowingOdd(Vector<byte> even, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svaddhnt_s32 ADDHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> AddHighNarrowingOdd(Vector<short> even, Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svaddhnt_s64 ADDHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> AddHighNarrowingOdd(Vector<int> even, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svaddhnt_s16 ADDHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> AddHighNarrowingOdd(Vector<sbyte> even, Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svaddhnt_u32 ADDHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> AddHighNarrowingOdd(Vector<ushort> even, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svaddhnt_u64 ADDHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> AddHighNarrowingOdd(Vector<uint> even, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svaddp[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svaddp[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) ADDP Ztied1.B, Pg/M, Ztied1.B, Zop2.B ADDP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> AddPairwise(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svaddp[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svaddp[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D FADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> AddPairwise(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svaddp[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svaddp[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) ADDP Ztied1.H, Pg/M, Ztied1.H, Zop2.H ADDP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> AddPairwise(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svaddp[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svaddp[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) ADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S ADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> AddPairwise(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svaddp[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svaddp[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) ADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D ADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> AddPairwise(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svaddp[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svaddp[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) ADDP Ztied1.B, Pg/M, Ztied1.B, Zop2.B ADDP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> AddPairwise(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svaddp[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svaddp[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S FADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> AddPairwise(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svaddp[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svaddp[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) ADDP Ztied1.H, Pg/M, Ztied1.H, Zop2.H ADDP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> AddPairwise(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svaddp[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svaddp[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) ADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S ADDP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> AddPairwise(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svaddp[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svaddp[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) ADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D ADDP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> AddPairwise(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint16_t svadalp[_s16]_m(svbool_t pg, svint16_t op1, svint8_t op2) svint16_t svadalp[_s16]_x(svbool_t pg, svint16_t op1, svint8_t op2) svint16_t svadalp[_s16]_z(svbool_t pg, svint16_t op1, svint8_t op2) SADALP Ztied1.H, Pg/M, Zop2.B SADALP Ztied1.H, Pg/M, Zop2.B</summary>
  public static Vector<short> AddPairwiseWideningAndAdd(Vector<short> left, Vector<sbyte> right);

  /// <summary>svint32_t svadalp[_s32]_m(svbool_t pg, svint32_t op1, svint16_t op2) svint32_t svadalp[_s32]_x(svbool_t pg, svint32_t op1, svint16_t op2) svint32_t svadalp[_s32]_z(svbool_t pg, svint32_t op1, svint16_t op2) SADALP Ztied1.S, Pg/M, Zop2.H SADALP Ztied1.S, Pg/M, Zop2.H</summary>
  public static Vector<int> AddPairwiseWideningAndAdd(Vector<int> left, Vector<short> right);

  /// <summary>svint64_t svadalp[_s64]_m(svbool_t pg, svint64_t op1, svint32_t op2) svint64_t svadalp[_s64]_x(svbool_t pg, svint64_t op1, svint32_t op2) svint64_t svadalp[_s64]_z(svbool_t pg, svint64_t op1, svint32_t op2) SADALP Ztied1.D, Pg/M, Zop2.S SADALP Ztied1.D, Pg/M, Zop2.S</summary>
  public static Vector<long> AddPairwiseWideningAndAdd(Vector<long> left, Vector<int> right);

  /// <summary>svuint16_t svadalp[_u16]_m(svbool_t pg, svuint16_t op1, svuint8_t op2) svuint16_t svadalp[_u16]_x(svbool_t pg, svuint16_t op1, svuint8_t op2) svuint16_t svadalp[_u16]_z(svbool_t pg, svuint16_t op1, svuint8_t op2) UADALP Ztied1.H, Pg/M, Zop2.B UADALP Ztied1.H, Pg/M, Zop2.B</summary>
  public static Vector<ushort> AddPairwiseWideningAndAdd(Vector<ushort> left, Vector<byte> right);

  /// <summary>svuint32_t svadalp[_u32]_m(svbool_t pg, svuint32_t op1, svuint16_t op2) svuint32_t svadalp[_u32]_x(svbool_t pg, svuint32_t op1, svuint16_t op2) svuint32_t svadalp[_u32]_z(svbool_t pg, svuint32_t op1, svuint16_t op2) UADALP Ztied1.S, Pg/M, Zop2.H UADALP Ztied1.S, Pg/M, Zop2.H</summary>
  public static Vector<uint> AddPairwiseWideningAndAdd(Vector<uint> left, Vector<ushort> right);

  /// <summary>svuint64_t svadalp[_u64]_m(svbool_t pg, svuint64_t op1, svuint32_t op2) svuint64_t svadalp[_u64]_x(svbool_t pg, svuint64_t op1, svuint32_t op2) svuint64_t svadalp[_u64]_z(svbool_t pg, svuint64_t op1, svuint32_t op2) UADALP Ztied1.D, Pg/M, Zop2.S UADALP Ztied1.D, Pg/M, Zop2.S</summary>
  public static Vector<ulong> AddPairwiseWideningAndAdd(Vector<ulong> left, Vector<uint> right);

  /// <summary>svuint8_t svcadd_u8 CADD Ztied1.B, Ztied1.B, Zop2.B, #imm_rotation</summary>
  public static Vector<byte> AddRotateComplex(Vector<byte> left, Vector<byte> right, byte rotation);

  /// <summary>svint16_t svcadd_s16 CADD Ztied1.H, Ztied1.H, Zop2.H, #imm_rotation</summary>
  public static Vector<short> AddRotateComplex(Vector<short> left, Vector<short> right, byte rotation);

  /// <summary>svint32_t svcadd_s32 CADD Ztied1.S, Ztied1.S, Zop2.S, #imm_rotation</summary>
  public static Vector<int> AddRotateComplex(Vector<int> left, Vector<int> right, byte rotation);

  /// <summary>svint64_t svcadd_s64 CADD Ztied1.D, Ztied1.D, Zop2.D, #imm_rotation</summary>
  public static Vector<long> AddRotateComplex(Vector<long> left, Vector<long> right, byte rotation);

  /// <summary>svint8_t svcadd_s8 CADD Ztied1.B, Ztied1.B, Zop2.B, #imm_rotation</summary>
  public static Vector<sbyte> AddRotateComplex(Vector<sbyte> left, Vector<sbyte> right, byte rotation);

  /// <summary>svuint16_t svcadd_u16 CADD Ztied1.H, Ztied1.H, Zop2.H, #imm_rotation</summary>
  public static Vector<ushort> AddRotateComplex(Vector<ushort> left, Vector<ushort> right, byte rotation);

  /// <summary>svuint32_t svcadd_u32 CADD Ztied1.S, Ztied1.S, Zop2.S, #imm_rotation</summary>
  public static Vector<uint> AddRotateComplex(Vector<uint> left, Vector<uint> right, byte rotation);

  /// <summary>svuint64_t svcadd_u64 CADD Ztied1.D, Ztied1.D, Zop2.D, #imm_rotation</summary>
  public static Vector<ulong> AddRotateComplex(Vector<ulong> left, Vector<ulong> right, byte rotation);

  /// <summary>svuint8_t svraddhnb_u16 RADDHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> AddRoundedHighNarrowingEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svraddhnb_s32 RADDHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> AddRoundedHighNarrowingEven(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svraddhnb_s64 RADDHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> AddRoundedHighNarrowingEven(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svraddhnb_s16 RADDHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> AddRoundedHighNarrowingEven(Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svraddhnb_u32 RADDHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> AddRoundedHighNarrowingEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svraddhnb_u64 RADDHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> AddRoundedHighNarrowingEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svraddhnt_u16 RADDHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> AddRoundedHighNarrowingOdd(Vector<byte> even, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svraddhnt_s32 RADDHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> AddRoundedHighNarrowingOdd(Vector<short> even, Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svraddhnt_s64 RADDHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> AddRoundedHighNarrowingOdd(Vector<int> even, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svraddhnt_s16 RADDHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> AddRoundedHighNarrowingOdd(Vector<sbyte> even, Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svraddhnt_u32 RADDHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> AddRoundedHighNarrowingOdd(Vector<ushort> even, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svraddhnt_u64 RADDHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> AddRoundedHighNarrowingOdd(Vector<uint> even, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svqadd[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svqadd[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svqadd[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UQADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B UQADD Ztied2.B, Pg/M, Ztied2.B, Zop1.B UQADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> AddSaturate(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svqadd[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svqadd[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svqadd[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SQADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H SQADD Ztied2.H, Pg/M, Ztied2.H, Zop1.H SQADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> AddSaturate(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqadd[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svqadd[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svqadd[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SQADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S SQADD Ztied2.S, Pg/M, Ztied2.S, Zop1.S SQADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> AddSaturate(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqadd[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svqadd[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svqadd[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SQADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D SQADD Ztied2.D, Pg/M, Ztied2.D, Zop1.D SQADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> AddSaturate(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svqadd[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svqadd[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svqadd[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SQADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B SQADD Ztied2.B, Pg/M, Ztied2.B, Zop1.B SQADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> AddSaturate(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svqadd[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svqadd[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svqadd[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UQADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H UQADD Ztied2.H, Pg/M, Ztied2.H, Zop1.H UQADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> AddSaturate(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svqadd[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svqadd[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svqadd[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UQADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S UQADD Ztied2.S, Pg/M, Ztied2.S, Zop1.S UQADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> AddSaturate(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svqadd[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svqadd[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svqadd[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UQADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D UQADD Ztied2.D, Pg/M, Ztied2.D, Zop1.D UQADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> AddSaturate(Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> AddSaturate(Vector<byte> left, Vector<sbyte> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> AddSaturate(Vector<ushort> left, Vector<short> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> AddSaturate(Vector<uint> left, Vector<int> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> AddSaturate(Vector<ulong> left, Vector<long> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> AddSaturate(Vector<short> left, Vector<ushort> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> AddSaturate(Vector<int> left, Vector<uint> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> AddSaturate(Vector<long> left, Vector<ulong> right);

  /// <summary>Call `Sve2.AddSaturate(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> AddSaturate(Vector<sbyte> left, Vector<byte> right);

  /// <summary>svint16_t svqcadd_s16 SQCADD Ztied1.H, Ztied1.H, Zop2.H, #imm_rotation</summary>
  public static Vector<short> AddSaturateRotateComplex(Vector<short> left, Vector<short> right, byte rotation);

  /// <summary>svint32_t svqcadd_s32 SQCADD Ztied1.S, Ztied1.S, Zop2.S, #imm_rotation</summary>
  public static Vector<int> AddSaturateRotateComplex(Vector<int> left, Vector<int> right, byte rotation);

  /// <summary>svint64_t svqcadd_s64 SQCADD Ztied1.D, Ztied1.D, Zop2.D, #imm_rotation</summary>
  public static Vector<long> AddSaturateRotateComplex(Vector<long> left, Vector<long> right, byte rotation);

  /// <summary>svint8_t svqcadd_s8 SQCADD Ztied1.B, Ztied1.B, Zop2.B, #imm_rotation</summary>
  public static Vector<sbyte> AddSaturateRotateComplex(Vector<sbyte> left, Vector<sbyte> right, byte rotation);

  /// <summary>svint16_t svaddwb_s16 SADDWB Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<short> AddWideningEven(Vector<short> left, Vector<sbyte> right);

  /// <summary>svint32_t svaddwb_s32 SADDWB Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<int> AddWideningEven(Vector<int> left, Vector<short> right);

  /// <summary>svint64_t svaddwb_s64 SADDWB Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<long> AddWideningEven(Vector<long> left, Vector<int> right);

  /// <summary>svuint16_t svaddwb_u16 UADDWB Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<ushort> AddWideningEven(Vector<ushort> left, Vector<byte> right);

  /// <summary>svuint32_t svaddwb_u32 UADDWB Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<uint> AddWideningEven(Vector<uint> left, Vector<ushort> right);

  /// <summary>svuint64_t svaddwb_u64 UADDWB Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<ulong> AddWideningEven(Vector<ulong> left, Vector<uint> right);

  /// <summary>svint16_t svaddlb_s16 SADDLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> AddWideningEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svaddlb_s32 SADDLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> AddWideningEven(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svaddlb_s64 SADDLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> AddWideningEven(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svaddlb_u16 UADDLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> AddWideningEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svaddlb_u32 UADDLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> AddWideningEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svaddlb_u64 UADDLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> AddWideningEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svaddlbt_s16 SADDLBT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> AddWideningEvenOdd(Vector<sbyte> leftEven, Vector<sbyte> rightOdd);

  /// <summary>svint32_t svaddlbt_s32 SADDLBT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> AddWideningEvenOdd(Vector<short> leftEven, Vector<short> rightOdd);

  /// <summary>svint64_t svaddlbt_s64 SADDLBT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> AddWideningEvenOdd(Vector<int> leftEven, Vector<int> rightOdd);

  /// <summary>svint16_t svaddwt_s16 SADDWT Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<short> AddWideningOdd(Vector<short> left, Vector<sbyte> right);

  /// <summary>svint32_t svaddwt_s32 SADDWT Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<int> AddWideningOdd(Vector<int> left, Vector<short> right);

  /// <summary>svint64_t svaddwt_s64 SADDWT Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<long> AddWideningOdd(Vector<long> left, Vector<int> right);

  /// <summary>svuint16_t svaddwt_u16 UADDWT Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<ushort> AddWideningOdd(Vector<ushort> left, Vector<byte> right);

  /// <summary>svuint32_t svaddwt_u32 UADDWT Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<uint> AddWideningOdd(Vector<uint> left, Vector<ushort> right);

  /// <summary>svuint64_t svaddwt_u64 UADDWT Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<ulong> AddWideningOdd(Vector<ulong> left, Vector<uint> right);

  /// <summary>svint16_t svaddlt_s16 SADDLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> AddWideningOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svaddlt_s32 SADDLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> AddWideningOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svaddlt_s64 SADDLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> AddWideningOdd(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svaddlt_u16 UADDLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> AddWideningOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svaddlt_u32 UADDLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> AddWideningOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svaddlt_u64 UADDLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> AddWideningOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint8_t svbcax_u8 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<byte> BitwiseClearXor(Vector<byte> xor, Vector<byte> value, Vector<byte> mask);

  /// <summary>svint16_t svbcax_s16 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<short> BitwiseClearXor(Vector<short> xor, Vector<short> value, Vector<short> mask);

  /// <summary>svint32_t svbcax_s32 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<int> BitwiseClearXor(Vector<int> xor, Vector<int> value, Vector<int> mask);

  /// <summary>svint64_t svbcax_s64 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> BitwiseClearXor(Vector<long> xor, Vector<long> value, Vector<long> mask);

  /// <summary>svint8_t svbcax_s8 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<sbyte> BitwiseClearXor(Vector<sbyte> xor, Vector<sbyte> value, Vector<sbyte> mask);

  /// <summary>svuint16_t svbcax_u16 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ushort> BitwiseClearXor(Vector<ushort> xor, Vector<ushort> value, Vector<ushort> mask);

  /// <summary>svuint32_t svbcax_u32 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<uint> BitwiseClearXor(Vector<uint> xor, Vector<uint> value, Vector<uint> mask);

  /// <summary>svuint64_t svbcax_u64 BCAX Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> BitwiseClearXor(Vector<ulong> xor, Vector<ulong> value, Vector<ulong> mask);

  /// <summary>svuint8_t svbsl_u8 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<byte> BitwiseSelect(Vector<byte> select, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svbsl_s16 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<short> BitwiseSelect(Vector<short> select, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svbsl_s32 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<int> BitwiseSelect(Vector<int> select, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svbsl_s64 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> BitwiseSelect(Vector<long> select, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svbsl_s8 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<sbyte> BitwiseSelect(Vector<sbyte> select, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svbsl_u16 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ushort> BitwiseSelect(Vector<ushort> select, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svbsl_u32 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<uint> BitwiseSelect(Vector<uint> select, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svbsl_u64 BSL Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> BitwiseSelect(Vector<ulong> select, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svbsl1n_u8 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<byte> BitwiseSelectLeftInverted(Vector<byte> select, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svbsl1n_s16 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<short> BitwiseSelectLeftInverted(Vector<short> select, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svbsl1n_s32 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<int> BitwiseSelectLeftInverted(Vector<int> select, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svbsl1n_s64 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> BitwiseSelectLeftInverted(Vector<long> select, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svbsl1n_s8 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<sbyte> BitwiseSelectLeftInverted(Vector<sbyte> select, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svbsl1n_u16 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ushort> BitwiseSelectLeftInverted(Vector<ushort> select, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svbsl1n_u32 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<uint> BitwiseSelectLeftInverted(Vector<uint> select, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svbsl1n_u64 BSL1N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> BitwiseSelectLeftInverted(Vector<ulong> select, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svbsl2n_u8 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<byte> BitwiseSelectRightInverted(Vector<byte> select, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svbsl2n_s16 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<short> BitwiseSelectRightInverted(Vector<short> select, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svbsl2n_s32 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<int> BitwiseSelectRightInverted(Vector<int> select, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svbsl2n_s64 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> BitwiseSelectRightInverted(Vector<long> select, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svbsl2n_s8 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<sbyte> BitwiseSelectRightInverted(Vector<sbyte> select, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svbsl2n_u16 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ushort> BitwiseSelectRightInverted(Vector<ushort> select, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svbsl2n_u32 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<uint> BitwiseSelectRightInverted(Vector<uint> select, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svbsl2n_u64 BSL2N Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> BitwiseSelectRightInverted(Vector<ulong> select, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svcvtlt_f64[_f32]_m(svfloat64_t inactive, svbool_t pg, svfloat32_t op) svfloat64_t svcvtlt_f64[_f32]_x(svbool_t pg, svfloat32_t op) FCVTLT Ztied.D, Pg/M, Zop.S FCVTLT Ztied.D, Pg/M, Ztied.S</summary>
  public static Vector<double> ConvertToDoubleOdd(Vector<float> value);

  /// <summary>svfloat32_t svcvtx_f32[_f64]_m(svfloat32_t inactive, svbool_t pg, svfloat64_t op) svfloat32_t svcvtx_f32[_f64]_x(svbool_t pg, svfloat64_t op) svfloat32_t svcvtx_f32[_f64]_z(svbool_t pg, svfloat64_t op) FCVTX Ztied.S, Pg/M, Zop.D FCVTX Ztied.S, Pg/M, Ztied.D</summary>
  public static Vector<float> ConvertToSingleEvenRoundToOdd(Vector<double> value);

  /// <summary>Call `Sve2.ConvertToSingleOdd(even, value)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> ConvertToSingleOdd(Vector<float> even, Vector<double> value);

  /// <summary>Call `Sve2.ConvertToSingleOddRoundToOdd(even, value)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> ConvertToSingleOddRoundToOdd(Vector<float> even, Vector<double> value);

  /// <summary>Call `Sve2.CountMatchingElements(mask, left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CountMatchingElements(Vector<int> mask, Vector<int> left, Vector<int> right);

  /// <summary>Call `Sve2.CountMatchingElements(mask, left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CountMatchingElements(Vector<long> mask, Vector<long> left, Vector<long> right);

  /// <summary>Call `Sve2.CountMatchingElements(mask, left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CountMatchingElements(Vector<uint> mask, Vector<uint> left, Vector<uint> right);

  /// <summary>Call `Sve2.CountMatchingElements(mask, left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CountMatchingElements(Vector<ulong> mask, Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve2.CountMatchingElementsIn128BitSegments(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CountMatchingElementsIn128BitSegments(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>Call `Sve2.CountMatchingElementsIn128BitSegments(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CountMatchingElementsIn128BitSegments(Vector<byte> left, Vector<byte> right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanMaskByte(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanMaskByte(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanMaskByte(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanMaskByte(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanMaskDouble(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanMaskDouble(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanMaskDouble(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanMaskDouble(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanMaskInt16(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanMaskInt16(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanMaskInt16(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanMaskInt16(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanMaskInt32(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanMaskInt32(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanMaskInt32(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanMaskInt32(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanMaskInt64(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanMaskInt64(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanMaskInt64(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanMaskInt64(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanMaskSByte(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanMaskSByte(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanMaskSByte(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanMaskSByte(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanMaskSingle(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanMaskSingle(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanMaskSingle(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanMaskSingle(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanMaskUInt16(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanMaskUInt16(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanMaskUInt16(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanMaskUInt16(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanMaskUInt32(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanMaskUInt32(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanMaskUInt32(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanMaskUInt32(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanMaskUInt64(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanMaskUInt64(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanMaskUInt64(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanMaskUInt64(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanOrEqualMaskByte(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanOrEqualMaskByte(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanOrEqualMaskByte(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileGreaterThanOrEqualMaskByte(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanOrEqualMaskDouble(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanOrEqualMaskDouble(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanOrEqualMaskDouble(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileGreaterThanOrEqualMaskDouble(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanOrEqualMaskInt16(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanOrEqualMaskInt16(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanOrEqualMaskInt16(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileGreaterThanOrEqualMaskInt16(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanOrEqualMaskInt32(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanOrEqualMaskInt32(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanOrEqualMaskInt32(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileGreaterThanOrEqualMaskInt32(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanOrEqualMaskInt64(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanOrEqualMaskInt64(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanOrEqualMaskInt64(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileGreaterThanOrEqualMaskInt64(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanOrEqualMaskSByte(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanOrEqualMaskSByte(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanOrEqualMaskSByte(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileGreaterThanOrEqualMaskSByte(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanOrEqualMaskSingle(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanOrEqualMaskSingle(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanOrEqualMaskSingle(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileGreaterThanOrEqualMaskSingle(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanOrEqualMaskUInt16(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanOrEqualMaskUInt16(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanOrEqualMaskUInt16(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileGreaterThanOrEqualMaskUInt16(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanOrEqualMaskUInt32(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanOrEqualMaskUInt32(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanOrEqualMaskUInt32(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileGreaterThanOrEqualMaskUInt32(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanOrEqualMaskUInt64(int left, int right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanOrEqualMaskUInt64(long left, long right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanOrEqualMaskUInt64(uint left, uint right);

  /// <summary>Call `Sve2.CreateWhileGreaterThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileGreaterThanOrEqualMaskUInt64(ulong left, ulong right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileReadAfterWriteMaskByte(byte* left, byte* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileReadAfterWriteMaskDouble(double* left, double* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileReadAfterWriteMaskInt16(short* left, short* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileReadAfterWriteMaskInt32(int* left, int* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileReadAfterWriteMaskInt64(long* left, long* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileReadAfterWriteMaskSByte(sbyte* left, sbyte* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileReadAfterWriteMaskSingle(float* left, float* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileReadAfterWriteMaskUInt16(ushort* left, ushort* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileReadAfterWriteMaskUInt32(uint* left, uint* right);

  /// <summary>Call `Sve2.CreateWhileReadAfterWriteMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileReadAfterWriteMaskUInt64(ulong* left, ulong* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileWriteAfterReadMaskByte(byte* left, byte* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileWriteAfterReadMaskDouble(double* left, double* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileWriteAfterReadMaskInt16(short* left, short* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileWriteAfterReadMaskInt32(int* left, int* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileWriteAfterReadMaskInt64(long* left, long* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileWriteAfterReadMaskSByte(sbyte* left, sbyte* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileWriteAfterReadMaskSingle(float* left, float* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileWriteAfterReadMaskUInt16(ushort* left, ushort* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileWriteAfterReadMaskUInt32(uint* left, uint* right);

  /// <summary>Call `Sve2.CreateWhileWriteAfterReadMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileWriteAfterReadMaskUInt64(ulong* left, ulong* right);

  /// <summary>svint32_t svcdot_s32 CDOT Ztied1.S, Zop2.B, Zop3.B, #imm_rotation</summary>
  public static Vector<int> DotProductRotateComplex(Vector<int> addend, Vector<sbyte> left, Vector<sbyte> right, byte rotation);

  /// <summary>svint64_t svcdot_s64 CDOT Ztied1.D, Zop2.H, Zop3.H, #imm_rotation</summary>
  public static Vector<long> DotProductRotateComplex(Vector<long> addend, Vector<short> left, Vector<short> right, byte rotation);

  /// <summary>svint32_t svcdot_lane_s32 CDOT Ztied1.S, Zop2.B, Zop3.B[imm_index], #imm_rotation</summary>
  public static Vector<int> DotProductRotateComplexBySelectedIndex(Vector<int> addend, Vector<sbyte> left, Vector<sbyte> right, byte rightIndex, byte rotation);

  /// <summary>svint64_t svcdot_lane_s64 CDOT Ztied1.D, Zop2.H, Zop3.H[imm_index], #imm_rotation</summary>
  public static Vector<long> DotProductRotateComplexBySelectedIndex(Vector<long> addend, Vector<short> left, Vector<short> right, byte rightIndex, byte rotation);

  /// <summary>svuint8_t svrhadd[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) URHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> FusedAddRoundedHalving(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svrhadd[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) SRHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> FusedAddRoundedHalving(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svrhadd[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) SRHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> FusedAddRoundedHalving(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svrhadd[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) SRHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> FusedAddRoundedHalving(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svrhadd[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) SRHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> FusedAddRoundedHalving(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svrhadd[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) URHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> FusedAddRoundedHalving(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svrhadd[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) URHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> FusedAddRoundedHalving(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svrhadd[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) URHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> FusedAddRoundedHalving(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svhadd[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svhadd[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svhadd[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B UHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B UHADD Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<byte> FusedAddHalving(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svhadd[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svhadd[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svhadd[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H SHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H SHADD Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<short> FusedAddHalving(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svhadd[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svhadd[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svhadd[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S SHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S SHADD Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<int> FusedAddHalving(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svhadd[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svhadd[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svhadd[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D SHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D SHADD Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<long> FusedAddHalving(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svhadd[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svhadd[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svhadd[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B SHADD Ztied1.B, Pg/M, Ztied1.B, Zop2.B SHADD Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<sbyte> FusedAddHalving(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svhadd[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svhadd[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svhadd[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H UHADD Ztied1.H, Pg/M, Ztied1.H, Zop2.H UHADD Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<ushort> FusedAddHalving(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svhadd[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svhadd[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svhadd[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S UHADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S UHADD Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<uint> FusedAddHalving(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svhadd[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svhadd[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svhadd[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D UHADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D UHADD Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<ulong> FusedAddHalving(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svhsub[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svhsub[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svhsub[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UHSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B UHSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B UHSUBR Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<byte> FusedSubtractHalving(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svhsub[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svhsub[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svhsub[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SHSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H SHSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H SHSUBR Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<short> FusedSubtractHalving(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svhsub[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svhsub[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svhsub[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SHSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S SHSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S SHSUBR Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<int> FusedSubtractHalving(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svhsub[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svhsub[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svhsub[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SHSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D SHSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D SHSUBR Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<long> FusedSubtractHalving(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svhsub[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svhsub[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svhsub[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SHSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B SHSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B SHSUBR Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<sbyte> FusedSubtractHalving(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svhsub[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svhsub[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svhsub[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UHSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H UHSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H UHSUBR Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<ushort> FusedSubtractHalving(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svhsub[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svhsub[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svhsub[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UHSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S UHSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S UHSUBR Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<uint> FusedSubtractHalving(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svhsub[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svhsub[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svhsub[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UHSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D UHSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D UHSUBR Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<ulong> FusedSubtractHalving(Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> GatherVectorByteZeroExtendNonTemporal(Vector<int> mask, byte* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorByteZeroExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorByteZeroExtendNonTemporal(Vector<long> mask, byte* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorByteZeroExtendNonTemporal(Vector<long> mask, byte* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> GatherVectorByteZeroExtendNonTemporal(Vector<uint> mask, byte* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendNonTemporal(Vector<ulong> mask, byte* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorByteZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendNonTemporal(Vector<ulong> mask, byte* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt16SignExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt16SignExtendNonTemporal(Vector<long> mask, short* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt16SignExtendNonTemporal(Vector<long> mask, short* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendNonTemporal(Vector<ulong> mask, short* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorInt16SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendNonTemporal(Vector<ulong> mask, short* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<int> mask, short* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<long> mask, short* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<long> mask, short* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<uint> mask, short* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<ulong> mask, short* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtendNonTemporal(Vector<ulong> mask, short* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt32SignExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt32SignExtendNonTemporal(Vector<long> mask, int* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt32SignExtendNonTemporal(Vector<long> mask, int* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendNonTemporal(Vector<ulong> mask, int* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorInt32SignExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendNonTemporal(Vector<ulong> mask, int* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(Vector<long> mask, int* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(Vector<long> mask, int* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(Vector<ulong> mask, int* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtendNonTemporal(Vector<ulong> mask, int* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, addresses)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GatherVectorNonTemporal(Vector<double> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GatherVectorNonTemporal(Vector<double> mask, double* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GatherVectorNonTemporal(Vector<double> mask, double* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorNonTemporal(Vector<long> mask, long* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorNonTemporal(Vector<long> mask, long* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorNonTemporal(Vector<ulong> mask, ulong* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorNonTemporal(Vector<ulong> mask, ulong* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GatherVectorWithByteOffsetsNonTemporal(Vector<double> mask, double* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GatherVectorWithByteOffsetsNonTemporal(Vector<double> mask, double* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> GatherVectorWithByteOffsetsNonTemporal(Vector<int> mask, int* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorWithByteOffsetsNonTemporal(Vector<long> mask, long* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorWithByteOffsetsNonTemporal(Vector<long> mask, long* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> GatherVectorWithByteOffsetsNonTemporal(Vector<float> mask, float* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> GatherVectorWithByteOffsetsNonTemporal(Vector<uint> mask, uint* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorWithByteOffsetsNonTemporal(Vector<ulong> mask, ulong* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorWithByteOffsetsNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorWithByteOffsetsNonTemporal(Vector<ulong> mask, ulong* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> GatherVectorSByteSignExtendNonTemporal(Vector<int> mask, sbyte* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorSByteSignExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorSByteSignExtendNonTemporal(Vector<long> mask, sbyte* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorSByteSignExtendNonTemporal(Vector<long> mask, sbyte* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> GatherVectorSByteSignExtendNonTemporal(Vector<uint> mask, sbyte* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendNonTemporal(Vector<ulong> mask, sbyte* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorSByteSignExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendNonTemporal(Vector<ulong> mask, sbyte* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<int> mask, ushort* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<long> mask, ushort* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<long> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<uint> mask, ushort* address, Vector<uint> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<ulong> mask, ushort* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtendNonTemporal(Vector<ulong> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendNonTemporal(Vector<long> mask, ushort* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendNonTemporal(Vector<long> mask, ushort* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendNonTemporal(Vector<ulong> mask, ushort* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorUInt16ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendNonTemporal(Vector<ulong> mask, ushort* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(Vector<long> mask, uint* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(Vector<long> mask, uint* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(Vector<ulong> mask, uint* address, Vector<long> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(mask, address, offsets)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtendNonTemporal(Vector<ulong> mask, uint* address, Vector<ulong> offsets);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendNonTemporal(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendNonTemporal(Vector<long> mask, uint* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendNonTemporal(Vector<long> mask, uint* address, Vector<ulong> indices);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, addresses)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendNonTemporal(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendNonTemporal(Vector<ulong> mask, uint* address, Vector<long> indices);

  /// <summary>Call `Sve2.GatherVectorUInt32ZeroExtendNonTemporal(mask, address, indices)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendNonTemporal(Vector<ulong> mask, uint* address, Vector<ulong> indices);

  /// <summary>svint8_t sveorbt_s8 EORBT Zd.B, Zn.B, Zm.B</summary>
  public static Vector<byte> InterleavingXorEvenOdd(Vector<byte> odd, Vector<byte> leftEven, Vector<byte> rightOdd);

  /// <summary>svint16_t sveorbt_s16 EORBT Zd.H, Zn.H, Zm.H</summary>
  public static Vector<short> InterleavingXorEvenOdd(Vector<short> odd, Vector<short> leftEven, Vector<short> rightOdd);

  /// <summary>svint32_t sveorbt_s32 EORBT Zd.S, Zn.S, Zm.S</summary>
  public static Vector<int> InterleavingXorEvenOdd(Vector<int> odd, Vector<int> leftEven, Vector<int> rightOdd);

  /// <summary>svint64_t sveorbt_s64 EORBT Zd.D, Zn.D, Zm.D</summary>
  public static Vector<long> InterleavingXorEvenOdd(Vector<long> odd, Vector<long> leftEven, Vector<long> rightOdd);

  /// <summary>svint8_t sveorbt_s8 EORBT Zd.B, Zn.B, Zm.B</summary>
  public static Vector<sbyte> InterleavingXorEvenOdd(Vector<sbyte> odd, Vector<sbyte> leftEven, Vector<sbyte> rightOdd);

  /// <summary>svint16_t sveorbt_s16 EORBT Zd.H, Zn.H, Zm.H</summary>
  public static Vector<ushort> InterleavingXorEvenOdd(Vector<ushort> odd, Vector<ushort> leftEven, Vector<ushort> rightOdd);

  /// <summary>svint32_t sveorbt_s32 EORBT Zd.S, Zn.S, Zm.S</summary>
  public static Vector<uint> InterleavingXorEvenOdd(Vector<uint> odd, Vector<uint> leftEven, Vector<uint> rightOdd);

  /// <summary>svint64_t sveorbt_s64 EORBT Zd.D, Zn.D, Zm.D</summary>
  public static Vector<ulong> InterleavingXorEvenOdd(Vector<ulong> odd, Vector<ulong> leftEven, Vector<ulong> rightOdd);

  /// <summary>svint8_t sveortb_s8 EORTB Zd.B, Zn.B, Zm.B</summary>
  public static Vector<byte> InterleavingXorOddEven(Vector<byte> even, Vector<byte> leftOdd, Vector<byte> rightEven);

  /// <summary>svint16_t sveortb_s16 EORTB Zd.H, Zn.H, Zm.H</summary>
  public static Vector<short> InterleavingXorOddEven(Vector<short> even, Vector<short> leftOdd, Vector<short> rightEven);

  /// <summary>svint32_t sveortb_s32 EORTB Zd.S, Zn.S, Zm.S</summary>
  public static Vector<int> InterleavingXorOddEven(Vector<int> even, Vector<int> leftOdd, Vector<int> rightEven);

  /// <summary>svint64_t sveortb_s64 EORTB Zd.D, Zn.D, Zm.D</summary>
  public static Vector<long> InterleavingXorOddEven(Vector<long> even, Vector<long> leftOdd, Vector<long> rightEven);

  /// <summary>svint8_t sveortb_s8 EORTB Zd.B, Zn.B, Zm.B</summary>
  public static Vector<sbyte> InterleavingXorOddEven(Vector<sbyte> even, Vector<sbyte> leftOdd, Vector<sbyte> rightEven);

  /// <summary>svint16_t sveortb_s16 EORTB Zd.H, Zn.H, Zm.H</summary>
  public static Vector<ushort> InterleavingXorOddEven(Vector<ushort> even, Vector<ushort> leftOdd, Vector<ushort> rightEven);

  /// <summary>svint32_t sveortb_s32 EORTB Zd.S, Zn.S, Zm.S</summary>
  public static Vector<uint> InterleavingXorOddEven(Vector<uint> even, Vector<uint> leftOdd, Vector<uint> rightEven);

  /// <summary>svint64_t sveortb_s64 EORTB Zd.D, Zn.D, Zm.D</summary>
  public static Vector<ulong> InterleavingXorOddEven(Vector<ulong> even, Vector<ulong> leftOdd, Vector<ulong> rightEven);

  /// <summary>svint32_t svlogb[_f32]_m(svint32_t inactive, svbool_t pg, svfloat32_t op) svint32_t svlogb[_f32]_x(svbool_t pg, svfloat32_t op) svint32_t svlogb[_f32]_z(svbool_t pg, svfloat32_t op) FLOGB Ztied.S, Pg/M, Zop.S FLOGB Ztied.S, Pg/M, Ztied.S</summary>
  public static Vector<int> Log2(Vector<float> value);

  /// <summary>svint64_t svlogb[_f64]_m(svint64_t inactive, svbool_t pg, svfloat64_t op) svint64_t svlogb[_f64]_x(svbool_t pg, svfloat64_t op) svint64_t svlogb[_f64]_z(svbool_t pg, svfloat64_t op) FLOGB Ztied.D, Pg/M, Zop.D FLOGB Ztied.D, Pg/M, Ztied.D</summary>
  public static Vector<long> Log2(Vector<double> value);

  /// <summary>Call `Sve2.Match(mask, left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> Match(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>Call `Sve2.Match(mask, left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> Match(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>Call `Sve2.Match(mask, left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> Match(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>Call `Sve2.Match(mask, left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> Match(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svfloat64_t svmaxnmp[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmaxnmp[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMAXNMP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> MaxNumberPairwise(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svmaxnmp[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmaxnmp[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMAXNMP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> MaxNumberPairwise(Vector<float> left, Vector<float> right);

  /// <summary>svuint8_t svmaxp[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmaxp[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) UMAXP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> MaxPairwise(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svmaxp[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmaxp[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMAXP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> MaxPairwise(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svmaxp[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmaxp[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) SMAXP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> MaxPairwise(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmaxp[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmaxp[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) SMAXP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> MaxPairwise(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmaxp[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmaxp[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) SMAXP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> MaxPairwise(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmaxp[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmaxp[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) SMAXP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> MaxPairwise(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svmaxp[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmaxp[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMAXP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> MaxPairwise(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svmaxp[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmaxp[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) UMAXP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> MaxPairwise(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmaxp[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmaxp[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) UMAXP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> MaxPairwise(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmaxp[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmaxp[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) UMAXP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> MaxPairwise(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svminnmp[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svminnmp[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMINNMP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> MinNumberPairwise(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svminnmp[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svminnmp[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMINNMP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> MinNumberPairwise(Vector<float> left, Vector<float> right);

  /// <summary>svuint8_t svminp[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svminp[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) UMINP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> MinPairwise(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svminp[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svminp[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMINP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> MinPairwise(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svminp[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svminp[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) SMINP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> MinPairwise(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svminp[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svminp[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) SMINP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> MinPairwise(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svminp[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svminp[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) SMINP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> MinPairwise(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svminp[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svminp[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) SMINP Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> MinPairwise(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svminp[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svminp[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMINP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> MinPairwise(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svminp[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svminp[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) UMINP Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> MinPairwise(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svminp[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svminp[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) UMINP Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> MinPairwise(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svminp[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svminp[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) UMINP Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> MinPairwise(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint16_t svmla_lane_s16 MLA Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<short> MultiplyAddBySelectedScalar(Vector<short> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svmla_lane_s32 MLA Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<int> MultiplyAddBySelectedScalar(Vector<int> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svmla_lane_s64 MLA Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<long> MultiplyAddBySelectedScalar(Vector<long> addend, Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svuint16_t svmla_lane_u16 MLA Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<ushort> MultiplyAddBySelectedScalar(Vector<ushort> addend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint32_t svmla_lane_u32 MLA Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<uint> MultiplyAddBySelectedScalar(Vector<uint> addend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svuint64_t svmla_lane_u64 MLA Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<ulong> MultiplyAddBySelectedScalar(Vector<ulong> addend, Vector<ulong> left, Vector<ulong> right, byte rightIndex);

  /// <summary>svuint8_t svcmla_u8 CMLA Ztied1.B, Zop2.B, Zop3.B, #imm_rotation</summary>
  public static Vector<byte> MultiplyAddRotateComplex(Vector<byte> addend, Vector<byte> left, Vector<byte> right, byte rotation);

  /// <summary>svint16_t svcmla_s16 CMLA Ztied1.H, Zop2.H, Zop3.H, #imm_rotation</summary>
  public static Vector<short> MultiplyAddRotateComplex(Vector<short> addend, Vector<short> left, Vector<short> right, byte rotation);

  /// <summary>svint32_t svcmla_s32 CMLA Ztied1.S, Zop2.S, Zop3.S, #imm_rotation</summary>
  public static Vector<int> MultiplyAddRotateComplex(Vector<int> addend, Vector<int> left, Vector<int> right, byte rotation);

  /// <summary>svint64_t svcmla_s64 CMLA Ztied1.D, Zop2.D, Zop3.D, #imm_rotation</summary>
  public static Vector<long> MultiplyAddRotateComplex(Vector<long> addend, Vector<long> left, Vector<long> right, byte rotation);

  /// <summary>svint8_t svcmla_s8 CMLA Ztied1.B, Zop2.B, Zop3.B, #imm_rotation</summary>
  public static Vector<sbyte> MultiplyAddRotateComplex(Vector<sbyte> addend, Vector<sbyte> left, Vector<sbyte> right, byte rotation);

  /// <summary>svuint16_t svcmla_u16 CMLA Ztied1.H, Zop2.H, Zop3.H, #imm_rotation</summary>
  public static Vector<ushort> MultiplyAddRotateComplex(Vector<ushort> addend, Vector<ushort> left, Vector<ushort> right, byte rotation);

  /// <summary>svuint32_t svcmla_u32 CMLA Ztied1.S, Zop2.S, Zop3.S, #imm_rotation</summary>
  public static Vector<uint> MultiplyAddRotateComplex(Vector<uint> addend, Vector<uint> left, Vector<uint> right, byte rotation);

  /// <summary>svuint64_t svcmla_u64 CMLA Ztied1.D, Zop2.D, Zop3.D, #imm_rotation</summary>
  public static Vector<ulong> MultiplyAddRotateComplex(Vector<ulong> addend, Vector<ulong> left, Vector<ulong> right, byte rotation);

  /// <summary>svint16_t svcmla_lane_s16 CMLA Ztied1.H, Zop2.H, Zop3.H[imm_index], #imm_rotation</summary>
  public static Vector<short> MultiplyAddRotateComplexBySelectedScalar(Vector<short> addend, Vector<short> left, Vector<short> right, byte rightIndex, byte rotation);

  /// <summary>svint32_t svcmla_lane_s32 CMLA Ztied1.S, Zop2.S, Zop3.S[imm_index], #imm_rotation</summary>
  public static Vector<int> MultiplyAddRotateComplexBySelectedScalar(Vector<int> addend, Vector<int> left, Vector<int> right, byte rightIndex, byte rotation);

  /// <summary>svuint16_t svcmla_lane_u16 CMLA Ztied1.H, Zop2.H, Zop3.H[imm_index], #imm_rotation</summary>
  public static Vector<ushort> MultiplyAddRotateComplexBySelectedScalar(Vector<ushort> addend, Vector<ushort> left, Vector<ushort> right, byte rightIndex, byte rotation);

  /// <summary>svuint32_t svcmla_lane_u32 CMLA Ztied1.S, Zop2.S, Zop3.S[imm_index], #imm_rotation</summary>
  public static Vector<uint> MultiplyAddRotateComplexBySelectedScalar(Vector<uint> addend, Vector<uint> left, Vector<uint> right, byte rightIndex, byte rotation);

  /// <summary>svint16_t svmul_lane_s16 MUL Zresult.H, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<short> MultiplyBySelectedScalar(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svmul_lane_s32 MUL Zresult.S, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalar(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svmul_lane_s64 MUL Zresult.D, Zop1.D, Zop2.D[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalar(Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svuint16_t svmul_lane_u16 MUL Zresult.H, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<ushort> MultiplyBySelectedScalar(Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint32_t svmul_lane_u32 MUL Zresult.S, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalar(Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svuint64_t svmul_lane_u64 MUL Zresult.D, Zop1.D, Zop2.D[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalar(Vector<ulong> left, Vector<ulong> right, byte rightIndex);

  /// <summary>svint32_t svmullb_lane_s32 SMULLB Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningEven(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmullb_lane_s64 SMULLB Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningEven(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmullb_lane_u32 UMULLB Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningEven(Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmullb_lane_u64 UMULLB Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningEven(Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint32_t svmlalb_lane_s32 SMLALB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningEvenAndAdd(Vector<int> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmlalb_lane_s64 SMLALB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningEvenAndAdd(Vector<long> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmlalb_lane_u32 UMLALB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningEvenAndAdd(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmlalb_lane_u64 UMLALB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningEvenAndAdd(Vector<ulong> addend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint32_t svmlslb_lane_s32 SMLSLB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningEvenAndSubtract(Vector<int> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmlslb_lane_s64 SMLSLB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningEvenAndSubtract(Vector<long> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmlslb_lane_u32 UMLSLB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningEvenAndSubtract(Vector<uint> minuend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmlslb_lane_u64 UMLSLB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningEvenAndSubtract(Vector<ulong> minuend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint32_t svmullt_lane_s32 SMULLT Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningOdd(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmullt_lane_s64 SMULLT Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningOdd(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmullt_lane_u32 UMULLT Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningOdd(Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmullt_lane_u64 UMULLT Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningOdd(Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint32_t svmlalt_lane_s32 SMLALT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningOddAndAdd(Vector<int> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmlalt_lane_s64 SMLALT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningOddAndAdd(Vector<long> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmlalt_lane_u32 UMLALT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningOddAndAdd(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmlalt_lane_u64 UMLALT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningOddAndAdd(Vector<ulong> addend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint32_t svmlslt_lane_s32 SMLSLT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyBySelectedScalarWideningOddAndSubtract(Vector<int> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svmlslt_lane_s64 SMLSLT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyBySelectedScalarWideningOddAndSubtract(Vector<long> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svuint32_t svmlslt_lane_u32 UMLSLT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<uint> MultiplyBySelectedScalarWideningOddAndSubtract(Vector<uint> minuend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint64_t svmlslt_lane_u64 UMLSLT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<ulong> MultiplyBySelectedScalarWideningOddAndSubtract(Vector<ulong> minuend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svint16_t svqdmulh_lane_s16 SQDMULH Zresult.H, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<short> MultiplyDoublingBySelectedScalarSaturateHigh(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svqdmulh_lane_s32 SQDMULH Zresult.S, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<int> MultiplyDoublingBySelectedScalarSaturateHigh(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svqdmulh_lane_s64 SQDMULH Zresult.D, Zop1.D, Zop2.D[imm_index]</summary>
  public static Vector<long> MultiplyDoublingBySelectedScalarSaturateHigh(Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svint8_t svqdmulh_s8 SQDMULH Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> MultiplyDoublingSaturateHigh(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint16_t svqdmulh_s16 SQDMULH Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> MultiplyDoublingSaturateHigh(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqdmulh_s32 SQDMULH Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> MultiplyDoublingSaturateHigh(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqdmulh_s64 SQDMULH Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> MultiplyDoublingSaturateHigh(Vector<long> left, Vector<long> right);

  /// <summary>svint16_t svqdmlalb_s16 SQDMLALB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndAddSaturateEven(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmlalb_s32 SQDMLALB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndAddSaturateEven(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmlalb_s64 SQDMLALB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndAddSaturateEven(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svint16_t svqdmlalbt_s16 SQDMLALBT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndAddSaturateEvenOdd(Vector<short> addend, Vector<sbyte> leftEven, Vector<sbyte> rightOdd);

  /// <summary>svint32_t svqdmlalbt_s32 SQDMLALBT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndAddSaturateEvenOdd(Vector<int> addend, Vector<short> leftEven, Vector<short> rightOdd);

  /// <summary>svint64_t svqdmlalbt_s64 SQDMLALBT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndAddSaturateEvenOdd(Vector<long> addend, Vector<int> leftEven, Vector<int> rightOdd);

  /// <summary>svint16_t svqdmlalt_s16 SQDMLALT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndAddSaturateOdd(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmlalt_s32 SQDMLALT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndAddSaturateOdd(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmlalt_s64 SQDMLALT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndAddSaturateOdd(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svint16_t svqdmlslb_s16 SQDMLSLB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndSubtractSaturateEven(Vector<short> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmlslb_s32 SQDMLSLB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndSubtractSaturateEven(Vector<int> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmlslb_s64 SQDMLSLB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndSubtractSaturateEven(Vector<long> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svint16_t svqdmlslbt_s16 SQDMLSLBT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndSubtractSaturateEvenOdd(Vector<short> minuend, Vector<sbyte> leftEven, Vector<sbyte> rightOdd);

  /// <summary>svint32_t svqdmlslbt_s32 SQDMLSLBT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndSubtractSaturateEvenOdd(Vector<int> minuend, Vector<short> leftEven, Vector<short> rightOdd);

  /// <summary>svint64_t svqdmlslbt_s64 SQDMLSLBT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndSubtractSaturateEvenOdd(Vector<long> minuend, Vector<int> leftEven, Vector<int> rightOdd);

  /// <summary>svint16_t svqdmlslt_s16 SQDMLSLT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyDoublingWideningAndSubtractSaturateOdd(Vector<short> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmlslt_s32 SQDMLSLT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyDoublingWideningAndSubtractSaturateOdd(Vector<int> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmlslt_s64 SQDMLSLT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyDoublingWideningAndSubtractSaturateOdd(Vector<long> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svqdmlalb_lane_s32 SQDMLALB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningBySelectedScalarAndAddSaturateEven(Vector<int> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmlalb_lane_s64 SQDMLALB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningBySelectedScalarAndAddSaturateEven(Vector<long> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint32_t svqdmlalt_lane_s32 SQDMLALT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningBySelectedScalarAndAddSaturateOdd(Vector<int> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmlalt_lane_s64 SQDMLALT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningBySelectedScalarAndAddSaturateOdd(Vector<long> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint32_t svqdmlslb_lane_s32 SQDMLSLB Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningBySelectedScalarAndSubtractSaturateEven(Vector<int> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmlslb_lane_s64 SQDMLSLB Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningBySelectedScalarAndSubtractSaturateEven(Vector<long> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint32_t svqdmlslt_lane_s32 SQDMLSLT Ztied1.S, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningBySelectedScalarAndSubtractSaturateOdd(Vector<int> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmlslt_lane_s64 SQDMLSLT Ztied1.D, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningBySelectedScalarAndSubtractSaturateOdd(Vector<long> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint16_t svqdmullb_s16 SQDMULLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> MultiplyDoublingWideningSaturateEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmullb_s32 SQDMULLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> MultiplyDoublingWideningSaturateEven(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmullb_s64 SQDMULLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> MultiplyDoublingWideningSaturateEven(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svqdmullb_lane_s32 SQDMULLB Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningSaturateEvenBySelectedScalar(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmullb_lane_s64 SQDMULLB Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningSaturateEvenBySelectedScalar(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint16_t svqdmullt_s16 SQDMULLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> MultiplyDoublingWideningSaturateOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svqdmullt_s32 SQDMULLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> MultiplyDoublingWideningSaturateOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svqdmullt_s64 SQDMULLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> MultiplyDoublingWideningSaturateOdd(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svqdmullt_lane_s32 SQDMULLT Zresult.S, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<int> MultiplyDoublingWideningSaturateOddBySelectedScalar(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint64_t svqdmullt_lane_s64 SQDMULLT Zresult.D, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<long> MultiplyDoublingWideningSaturateOddBySelectedScalar(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint16_t svqrdmulh_lane_s16 SQRDMULH Zresult.H, Zop1.H, Zop2.H[imm_index]</summary>
  public static Vector<short> MultiplyRoundedDoublingBySelectedScalarSaturateHigh(Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svqrdmulh_lane_s32 SQRDMULH Zresult.S, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<int> MultiplyRoundedDoublingBySelectedScalarSaturateHigh(Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svqrdmulh_lane_s64 SQRDMULH Zresult.D, Zop1.D, Zop2.D[imm_index]</summary>
  public static Vector<long> MultiplyRoundedDoublingBySelectedScalarSaturateHigh(Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svint8_t svqrdmlah_s8 SQRDMLAH Ztied1.B, Zop2.B, Zop3.B</summary>
  public static Vector<sbyte> MultiplyRoundedDoublingSaturateAndAddHigh(Vector<sbyte> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint16_t svqrdmlah_s16 SQRDMLAH Ztied1.H, Zop2.H, Zop3.H</summary>
  public static Vector<short> MultiplyRoundedDoublingSaturateAndAddHigh(Vector<short> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqrdmlah_s32 SQRDMLAH Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<int> MultiplyRoundedDoublingSaturateAndAddHigh(Vector<int> addend, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqrdmlah_s64 SQRDMLAH Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> MultiplyRoundedDoublingSaturateAndAddHigh(Vector<long> addend, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svqrdmlsh_s8 SQRDMLSH Ztied1.B, Zop2.B, Zop3.B</summary>
  public static Vector<sbyte> MultiplyRoundedDoublingSaturateAndSubtractHigh(Vector<sbyte> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint16_t svqrdmlsh_s16 SQRDMLSH Ztied1.H, Zop2.H, Zop3.H</summary>
  public static Vector<short> MultiplyRoundedDoublingSaturateAndSubtractHigh(Vector<short> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqrdmlsh_s32 SQRDMLSH Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<int> MultiplyRoundedDoublingSaturateAndSubtractHigh(Vector<int> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqrdmlsh_s64 SQRDMLSH Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> MultiplyRoundedDoublingSaturateAndSubtractHigh(Vector<long> minuend, Vector<long> left, Vector<long> right);

  /// <summary>svint16_t svqrdmlah_lane_s16 SQRDMLAH Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<short> MultiplyRoundedDoublingSaturateBySelectedScalarAndAddHigh(Vector<short> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svqrdmlah_lane_s32 SQRDMLAH Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<int> MultiplyRoundedDoublingSaturateBySelectedScalarAndAddHigh(Vector<int> addend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svqrdmlah_lane_s64 SQRDMLAH Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<long> MultiplyRoundedDoublingSaturateBySelectedScalarAndAddHigh(Vector<long> addend, Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svint16_t svqrdmlsh_lane_s16 SQRDMLSH Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<short> MultiplyRoundedDoublingSaturateBySelectedScalarAndSubtractHigh(Vector<short> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svqrdmlsh_lane_s32 SQRDMLSH Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<int> MultiplyRoundedDoublingSaturateBySelectedScalarAndSubtractHigh(Vector<int> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svqrdmlsh_lane_s64 SQRDMLSH Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<long> MultiplyRoundedDoublingSaturateBySelectedScalarAndSubtractHigh(Vector<long> minuend, Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svint8_t svqrdmulh_s8 SQRDMULH Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> MultiplyRoundedDoublingSaturateHigh(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint16_t svqrdmulh_s16 SQRDMULH Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> MultiplyRoundedDoublingSaturateHigh(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqrdmulh_s32 SQRDMULH Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> MultiplyRoundedDoublingSaturateHigh(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqrdmulh_s64 SQRDMULH Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> MultiplyRoundedDoublingSaturateHigh(Vector<long> left, Vector<long> right);

  /// <summary>svint16_t svmls_lane_s16 MLS Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<short> MultiplySubtractBySelectedScalar(Vector<short> minuend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svint32_t svmls_lane_s32 MLS Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<int> MultiplySubtractBySelectedScalar(Vector<int> minuend, Vector<int> left, Vector<int> right, byte rightIndex);

  /// <summary>svint64_t svmls_lane_s64 MLS Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<long> MultiplySubtractBySelectedScalar(Vector<long> minuend, Vector<long> left, Vector<long> right, byte rightIndex);

  /// <summary>svuint16_t svmls_lane_u16 MLS Ztied1.H, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<ushort> MultiplySubtractBySelectedScalar(Vector<ushort> minuend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint32_t svmls_lane_u32 MLS Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<uint> MultiplySubtractBySelectedScalar(Vector<uint> minuend, Vector<uint> left, Vector<uint> right, byte rightIndex);

  /// <summary>svuint64_t svmls_lane_u64 MLS Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<ulong> MultiplySubtractBySelectedScalar(Vector<ulong> minuend, Vector<ulong> left, Vector<ulong> right, byte rightIndex);

  /// <summary>svint16_t svmullb_s16 SMULLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> MultiplyWideningEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmullb_s32 SMULLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> MultiplyWideningEven(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmullb_s64 SMULLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> MultiplyWideningEven(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmullb_u16 UMULLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> MultiplyWideningEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmullb_u32 UMULLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> MultiplyWideningEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmullb_u64 UMULLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> MultiplyWideningEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svmlalb_s16 SMLALB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyWideningEvenAndAdd(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmlalb_s32 SMLALB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyWideningEvenAndAdd(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmlalb_s64 SMLALB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyWideningEvenAndAdd(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmlalb_u16 UMLALB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> MultiplyWideningEvenAndAdd(Vector<ushort> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmlalb_u32 UMLALB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> MultiplyWideningEvenAndAdd(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmlalb_u64 UMLALB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> MultiplyWideningEvenAndAdd(Vector<ulong> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svmlslb_s16 SMLSLB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyWideningEvenAndSubtract(Vector<short> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmlslb_s32 SMLSLB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyWideningEvenAndSubtract(Vector<int> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmlslb_s64 SMLSLB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyWideningEvenAndSubtract(Vector<long> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmlslb_u16 UMLSLB Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> MultiplyWideningEvenAndSubtract(Vector<ushort> minuend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmlslb_u32 UMLSLB Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> MultiplyWideningEvenAndSubtract(Vector<uint> minuend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmlslb_u64 UMLSLB Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> MultiplyWideningEvenAndSubtract(Vector<ulong> minuend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svmullt_s16 SMULLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> MultiplyWideningOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmullt_s32 SMULLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> MultiplyWideningOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmullt_s64 SMULLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> MultiplyWideningOdd(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmullt_u16 UMULLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> MultiplyWideningOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmullt_u32 UMULLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> MultiplyWideningOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmullt_u64 UMULLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> MultiplyWideningOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svmlalt_s16 SMLALT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyWideningOddAndAdd(Vector<short> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmlalt_s32 SMLALT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyWideningOddAndAdd(Vector<int> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmlalt_s64 SMLALT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyWideningOddAndAdd(Vector<long> addend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmlalt_u16 UMLALT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> MultiplyWideningOddAndAdd(Vector<ushort> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmlalt_u32 UMLALT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> MultiplyWideningOddAndAdd(Vector<uint> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmlalt_u64 UMLALT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> MultiplyWideningOddAndAdd(Vector<ulong> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svmlslt_s16 SMLSLT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<short> MultiplyWideningOddAndSubtract(Vector<short> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svmlslt_s32 SMLSLT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<int> MultiplyWideningOddAndSubtract(Vector<int> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svmlslt_s64 SMLSLT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<long> MultiplyWideningOddAndSubtract(Vector<long> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svmlslt_u16 UMLSLT Ztied1.H, Zop2.B, Zop3.B</summary>
  public static Vector<ushort> MultiplyWideningOddAndSubtract(Vector<ushort> minuend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svmlslt_u32 UMLSLT Ztied1.S, Zop2.H, Zop3.H</summary>
  public static Vector<uint> MultiplyWideningOddAndSubtract(Vector<uint> minuend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svmlslt_u64 UMLSLT Ztied1.D, Zop2.S, Zop3.S</summary>
  public static Vector<ulong> MultiplyWideningOddAndSubtract(Vector<ulong> minuend, Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svqrdcmlah_s16 SQRDCMLAH Ztied1.H, Zop2.H, Zop3.H, #imm_rotation</summary>
  public static Vector<short> MultiplyAddRoundedDoublingSaturateHighRotateComplex(Vector<short> addend, Vector<short> left, Vector<short> right, byte rotation);

  /// <summary>svint32_t svqrdcmlah_s32 SQRDCMLAH Ztied1.S, Zop2.S, Zop3.S, #imm_rotation</summary>
  public static Vector<int> MultiplyAddRoundedDoublingSaturateHighRotateComplex(Vector<int> addend, Vector<int> left, Vector<int> right, byte rotation);

  /// <summary>svint64_t svqrdcmlah_s64 SQRDCMLAH Ztied1.D, Zop2.D, Zop3.D, #imm_rotation</summary>
  public static Vector<long> MultiplyAddRoundedDoublingSaturateHighRotateComplex(Vector<long> addend, Vector<long> left, Vector<long> right, byte rotation);

  /// <summary>svint8_t svqrdcmlah_s8 SQRDCMLAH Ztied1.B, Zop2.B, Zop3.B, #imm_rotation</summary>
  public static Vector<sbyte> MultiplyAddRoundedDoublingSaturateHighRotateComplex(Vector<sbyte> addend, Vector<sbyte> left, Vector<sbyte> right, byte rotation);

  /// <summary>svint16_t svqrdcmlah_lane_s16 SQRDCMLAH Ztied1.H, Zop2.H, Zop3.H[imm_index], #imm_rotation</summary>
  public static Vector<short> MultiplyAddRoundedDoublingSaturateHighRotateComplexBySelectedScalar(Vector<short> addend, Vector<short> left, Vector<short> right, byte rightIndex, byte rotation);

  /// <summary>svint32_t svqrdcmlah_lane_s32 SQRDCMLAH Ztied1.S, Zop2.S, Zop3.S[imm_index], #imm_rotation</summary>
  public static Vector<int> MultiplyAddRoundedDoublingSaturateHighRotateComplexBySelectedScalar(Vector<int> addend, Vector<int> left, Vector<int> right, byte rightIndex, byte rotation);

  /// <summary>svint8_t svqneg[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svqneg[_s8]_x(svbool_t pg, svint8_t op) svint8_t svqneg[_s8]_z(svbool_t pg, svint8_t op) SQNEG Ztied.B, Pg/M, Zop.B SQNEG Ztied.B, Pg/M, Ztied.B</summary>
  public static Vector<sbyte> NegateSaturate(Vector<sbyte> value);

  /// <summary>svint16_t svqneg[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svqneg[_s16]_x(svbool_t pg, svint16_t op) svint16_t svqneg[_s16]_z(svbool_t pg, svint16_t op) SQNEG Ztied.H, Pg/M, Zop.H SQNEG Ztied.H, Pg/M, Ztied.H</summary>
  public static Vector<short> NegateSaturate(Vector<short> value);

  /// <summary>svint32_t svqneg[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svqneg[_s32]_x(svbool_t pg, svint32_t op) svint32_t svqneg[_s32]_z(svbool_t pg, svint32_t op) SQNEG Ztied.S, Pg/M, Zop.S SQNEG Ztied.S, Pg/M, Ztied.S</summary>
  public static Vector<int> NegateSaturate(Vector<int> value);

  /// <summary>svint64_t svqneg[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svqneg[_s64]_x(svbool_t pg, svint64_t op) svint64_t svqneg[_s64]_z(svbool_t pg, svint64_t op) SQNEG Ztied.D, Pg/M, Zop.D SQNEG Ztied.D, Pg/M, Ztied.D</summary>
  public static Vector<long> NegateSaturate(Vector<long> value);

  /// <summary>Call `Sve2.NoMatch(mask, left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> NoMatch(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>Call `Sve2.NoMatch(mask, left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> NoMatch(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>Call `Sve2.NoMatch(mask, left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> NoMatch(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>Call `Sve2.NoMatch(mask, left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> NoMatch(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint8_t svpmul_u8 PMUL Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> PolynomialMultiply(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint8_t svpmul_u8 PMUL Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> PolynomialMultiply(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svpmullb_u16 PMULLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> PolynomialMultiplyWideningEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint64_t svpmullb_u64 PMULLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> PolynomialMultiplyWideningEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint16_t svpmullt_u16 PMULLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> PolynomialMultiplyWideningOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint64_t svpmullt_u64 PMULLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> PolynomialMultiplyWideningOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svrecpe[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svrecpe[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svrecpe[_u32]_z(svbool_t pg, svuint32_t op) URECPE Ztied.S, Pg/M, Zop.S URECPE Ztied.S, Pg/M, Ztied.S</summary>
  public static Vector<uint> ReciprocalEstimate(Vector<uint> value);

  /// <summary>svuint32_t svrsqrte[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svrsqrte[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svrsqrte[_u32]_z(svbool_t pg, svuint32_t op) URSQRTE Ztied.S, Pg/M, Zop.S URSQRTE Ztied.S, Pg/M, Ztied.S</summary>
  public static Vector<uint> ReciprocalSqrtEstimate(Vector<uint> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> SaturatingExtractNarrowingLower(Vector<short> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> SaturatingExtractNarrowingLower(Vector<int> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> SaturatingExtractNarrowingLower(Vector<long> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> SaturatingExtractNarrowingLower(Vector<ushort> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> SaturatingExtractNarrowingLower(Vector<uint> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingLower(value)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> SaturatingExtractNarrowingLower(Vector<ulong> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> SaturatingExtractNarrowingUpper(Vector<sbyte> even, Vector<short> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> SaturatingExtractNarrowingUpper(Vector<short> even, Vector<int> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> SaturatingExtractNarrowingUpper(Vector<int> even, Vector<long> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> SaturatingExtractNarrowingUpper(Vector<byte> even, Vector<ushort> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> SaturatingExtractNarrowingUpper(Vector<ushort> even, Vector<uint> value);

  /// <summary>Call `Sve2.SaturatingExtractNarrowingUpper(even, value)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> SaturatingExtractNarrowingUpper(Vector<uint> even, Vector<ulong> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingLower(value)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> SaturatingExtractUnsignedNarrowingLower(Vector<short> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingLower(value)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> SaturatingExtractUnsignedNarrowingLower(Vector<int> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingLower(value)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> SaturatingExtractUnsignedNarrowingLower(Vector<long> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingUpper(even, value)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> SaturatingExtractUnsignedNarrowingUpper(Vector<byte> even, Vector<short> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingUpper(even, value)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> SaturatingExtractUnsignedNarrowingUpper(Vector<ushort> even, Vector<int> value);

  /// <summary>Call `Sve2.SaturatingExtractUnsignedNarrowingUpper(even, value)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> SaturatingExtractUnsignedNarrowingUpper(Vector<uint> even, Vector<long> value);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<long> mask, short* address, Vector<long> indices, Vector<long> data);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<long> mask, short* address, Vector<ulong> indices, Vector<long> data);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<ulong> mask, ushort* address, Vector<long> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter16BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter16BitNarrowingNonTemporal(Vector<ulong> mask, ushort* address, Vector<ulong> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<int> mask, short* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, short* address, Vector<long> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, short* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<uint> mask, ushort* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, ushort* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter16BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter16BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, ushort* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<long> mask, int* address, Vector<long> indices, Vector<long> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<long> mask, int* address, Vector<ulong> indices, Vector<long> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<ulong> mask, uint* address, Vector<long> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter32BitNarrowingNonTemporal(mask, address, indices, data)`.</summary>
  public static void Scatter32BitNarrowingNonTemporal(Vector<ulong> mask, uint* address, Vector<ulong> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter32BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter32BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, int* address, Vector<long> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter32BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter32BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, int* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter32BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter32BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, uint* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter32BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter32BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, uint* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter8BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter8BitNarrowingNonTemporal(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>Call `Sve2.Scatter8BitNarrowingNonTemporal(mask, addresses, data)`.</summary>
  public static void Scatter8BitNarrowingNonTemporal(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<int> mask, sbyte* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, sbyte* address, Vector<long> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<long> mask, sbyte* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<uint> mask, byte* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, byte* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.Scatter8BitWithByteOffsetsNarrowingNonTemporal(mask, address, offsets, data)`.</summary>
  public static void Scatter8BitWithByteOffsetsNarrowingNonTemporal(Vector<ulong> mask, byte* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, addresses, data)`.</summary>
  public static void ScatterNonTemporal(Vector<double> mask, Vector<ulong> addresses, Vector<double> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, addresses, data)`.</summary>
  public static void ScatterNonTemporal(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, addresses, data)`.</summary>
  public static void ScatterNonTemporal(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<double> mask, double* address, Vector<long> indices, Vector<double> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<double> mask, double* address, Vector<ulong> indices, Vector<double> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<long> mask, long* address, Vector<long> indices, Vector<long> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<long> mask, long* address, Vector<ulong> indices, Vector<long> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<ulong> mask, ulong* address, Vector<long> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.ScatterNonTemporal(mask, address, indices, data)`.</summary>
  public static void ScatterNonTemporal(Vector<ulong> mask, ulong* address, Vector<ulong> indices, Vector<ulong> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<double> mask, double* address, Vector<long> offsets, Vector<double> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<double> mask, double* address, Vector<ulong> offsets, Vector<double> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<int> mask, int* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<long> mask, long* address, Vector<long> offsets, Vector<long> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<long> mask, long* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<float> mask, float* address, Vector<uint> offsets, Vector<float> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<uint> mask, uint* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<ulong> mask, ulong* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>Call `Sve2.ScatterWithByteOffsetsNonTemporal(mask, address, offsets, data)`.</summary>
  public static void ScatterWithByteOffsetsNonTemporal(Vector<ulong> mask, ulong* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>svint16_t svrshl[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) SRSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> ShiftArithmeticRounded(Vector<short> value, Vector<short> count);

  /// <summary>svint32_t svrshl[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) SRSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> ShiftArithmeticRounded(Vector<int> value, Vector<int> count);

  /// <summary>svint64_t svrshl[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) SRSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> ShiftArithmeticRounded(Vector<long> value, Vector<long> count);

  /// <summary>svint8_t svrshl[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) SRSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> ShiftArithmeticRounded(Vector<sbyte> value, Vector<sbyte> count);

  /// <summary>svint16_t svqrshl[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) SQRSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> ShiftArithmeticRoundedSaturate(Vector<short> value, Vector<short> count);

  /// <summary>svint32_t svqrshl[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) SQRSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> ShiftArithmeticRoundedSaturate(Vector<int> value, Vector<int> count);

  /// <summary>svint64_t svqrshl[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) SQRSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> ShiftArithmeticRoundedSaturate(Vector<long> value, Vector<long> count);

  /// <summary>svint8_t svqrshl[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) SQRSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> ShiftArithmeticRoundedSaturate(Vector<sbyte> value, Vector<sbyte> count);

  /// <summary>svint16_t svqshl[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) SQSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> ShiftArithmeticSaturate(Vector<short> value, Vector<short> count);

  /// <summary>svint32_t svqshl[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) SQSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> ShiftArithmeticSaturate(Vector<int> value, Vector<int> count);

  /// <summary>svint64_t svqshl[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) SQSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> ShiftArithmeticSaturate(Vector<long> value, Vector<long> count);

  /// <summary>svint8_t svqshl[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) SQSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> ShiftArithmeticSaturate(Vector<sbyte> value, Vector<sbyte> count);

  /// <summary>svuint8_t svsli_n_u8 SLI Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> ShiftLeftAndInsert(Vector<byte> left, Vector<byte> right, byte shift);

  /// <summary>svint16_t svsli_n_s16 SLI Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<short> ShiftLeftAndInsert(Vector<short> left, Vector<short> right, byte shift);

  /// <summary>svint32_t svsli_n_s32 SLI Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<int> ShiftLeftAndInsert(Vector<int> left, Vector<int> right, byte shift);

  /// <summary>svint64_t svsli_n_s64 SLI Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<long> ShiftLeftAndInsert(Vector<long> left, Vector<long> right, byte shift);

  /// <summary>svint8_t svsli_n_s8 SLI Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> ShiftLeftAndInsert(Vector<sbyte> left, Vector<sbyte> right, byte shift);

  /// <summary>svuint16_t svsli_n_u16 SLI Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<ushort> ShiftLeftAndInsert(Vector<ushort> left, Vector<ushort> right, byte shift);

  /// <summary>svuint32_t svsli_n_u32 SLI Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<uint> ShiftLeftAndInsert(Vector<uint> left, Vector<uint> right, byte shift);

  /// <summary>svuint64_t svsli_n_u64 SLI Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<ulong> ShiftLeftAndInsert(Vector<ulong> left, Vector<ulong> right, byte shift);

  /// <summary>svuint8_t svqshl[_u8]_m(svbool_t pg, svuint8_t op1, svint8_t op2) UQSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> ShiftLeftLogicalSaturate(Vector<byte> value, Vector<sbyte> count);

  /// <summary>svuint16_t svqshl[_u16]_m(svbool_t pg, svuint16_t op1, svint16_t op2) UQSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> ShiftLeftLogicalSaturate(Vector<ushort> value, Vector<short> count);

  /// <summary>svuint32_t svqshl[_u32]_m(svbool_t pg, svuint32_t op1, svint32_t op2) UQSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> ShiftLeftLogicalSaturate(Vector<uint> value, Vector<int> count);

  /// <summary>svuint64_t svqshl[_u64]_m(svbool_t pg, svuint64_t op1, svint64_t op2) UQSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> ShiftLeftLogicalSaturate(Vector<ulong> value, Vector<long> count);

  /// <summary>svuint8_t svqshlu[_n_s8]_m(svbool_t pg, svint8_t op1, uint64_t imm2) SQSHLU Ztied1.B, Pg/M, Ztied1.B, #imm2</summary>
  public static Vector<byte> ShiftLeftLogicalSaturateUnsigned(Vector<sbyte> value, byte count);

  /// <summary>svuint16_t svqshlu[_n_s16]_m(svbool_t pg, svint16_t op1, uint64_t imm2) SQSHLU Ztied1.H, Pg/M, Ztied1.H, #imm2</summary>
  public static Vector<ushort> ShiftLeftLogicalSaturateUnsigned(Vector<short> value, byte count);

  /// <summary>svuint32_t svqshlu[_n_s32]_m(svbool_t pg, svint32_t op1, uint64_t imm2) SQSHLU Ztied1.S, Pg/M, Ztied1.S, #imm2</summary>
  public static Vector<uint> ShiftLeftLogicalSaturateUnsigned(Vector<int> value, byte count);

  /// <summary>svuint64_t svqshlu[_n_s64]_m(svbool_t pg, svint64_t op1, uint64_t imm2) SQSHLU Ztied1.D, Pg/M, Ztied1.D, #imm2</summary>
  public static Vector<ulong> ShiftLeftLogicalSaturateUnsigned(Vector<long> value, byte count);

  /// <summary>svint16_t svshllb_n_s16 SSHLLB Zresult.H, Zop1.B, #imm2</summary>
  public static Vector<short> ShiftLeftLogicalWideningEven(Vector<sbyte> value, byte count);

  /// <summary>svint32_t svshllb_n_s32 SSHLLB Zresult.S, Zop1.H, #imm2</summary>
  public static Vector<int> ShiftLeftLogicalWideningEven(Vector<short> value, byte count);

  /// <summary>svint64_t svshllb_n_s64 SSHLLB Zresult.D, Zop1.S, #imm2</summary>
  public static Vector<long> ShiftLeftLogicalWideningEven(Vector<int> value, byte count);

  /// <summary>svuint16_t svshllb_n_u16 USHLLB Zresult.H, Zop1.B, #imm2</summary>
  public static Vector<ushort> ShiftLeftLogicalWideningEven(Vector<byte> value, byte count);

  /// <summary>svuint32_t svshllb_n_u32 USHLLB Zresult.S, Zop1.H, #imm2</summary>
  public static Vector<uint> ShiftLeftLogicalWideningEven(Vector<ushort> value, byte count);

  /// <summary>svuint64_t svshllb_n_u64 USHLLB Zresult.D, Zop1.S, #imm2</summary>
  public static Vector<ulong> ShiftLeftLogicalWideningEven(Vector<uint> value, byte count);

  /// <summary>svint16_t svshllt_n_s16 SSHLLT Zresult.H, Zop1.B, #imm2</summary>
  public static Vector<short> ShiftLeftLogicalWideningOdd(Vector<sbyte> value, byte count);

  /// <summary>svint32_t svshllt_n_s32 SSHLLT Zresult.S, Zop1.H, #imm2</summary>
  public static Vector<int> ShiftLeftLogicalWideningOdd(Vector<short> value, byte count);

  /// <summary>svint64_t svshllt_n_s64 SSHLLT Zresult.D, Zop1.S, #imm2</summary>
  public static Vector<long> ShiftLeftLogicalWideningOdd(Vector<int> value, byte count);

  /// <summary>svuint16_t svshllt_n_u16 USHLLT Zresult.H, Zop1.B, #imm2</summary>
  public static Vector<ushort> ShiftLeftLogicalWideningOdd(Vector<byte> value, byte count);

  /// <summary>svuint32_t svshllt_n_u32 USHLLT Zresult.S, Zop1.H, #imm2</summary>
  public static Vector<uint> ShiftLeftLogicalWideningOdd(Vector<ushort> value, byte count);

  /// <summary>svuint64_t svshllt_n_u64 USHLLT Zresult.D, Zop1.S, #imm2</summary>
  public static Vector<ulong> ShiftLeftLogicalWideningOdd(Vector<uint> value, byte count);

  /// <summary>svuint8_t svrshl[_u8]_m(svbool_t pg, svuint8_t op1, svint8_t op2) URSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> ShiftLogicalRounded(Vector<byte> value, Vector<sbyte> count);

  /// <summary>svuint16_t svrshl[_u16]_m(svbool_t pg, svuint16_t op1, svint16_t op2) URSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> ShiftLogicalRounded(Vector<ushort> value, Vector<short> count);

  /// <summary>svuint32_t svrshl[_u32]_m(svbool_t pg, svuint32_t op1, svint32_t op2) URSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> ShiftLogicalRounded(Vector<uint> value, Vector<int> count);

  /// <summary>svuint64_t svrshl[_u64]_m(svbool_t pg, svuint64_t op1, svint64_t op2) URSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> ShiftLogicalRounded(Vector<ulong> value, Vector<long> count);

  /// <summary>svuint8_t svqrshl[_u8]_m(svbool_t pg, svuint8_t op1, svint8_t op2) UQRSHL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> ShiftLogicalRoundedSaturate(Vector<byte> value, Vector<sbyte> count);

  /// <summary>svuint16_t svqrshl[_u16]_m(svbool_t pg, svuint16_t op1, svint16_t op2) UQRSHL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> ShiftLogicalRoundedSaturate(Vector<ushort> value, Vector<short> count);

  /// <summary>svuint32_t svqrshl[_u32]_m(svbool_t pg, svuint32_t op1, svint32_t op2) UQRSHL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> ShiftLogicalRoundedSaturate(Vector<uint> value, Vector<int> count);

  /// <summary>svuint64_t svqrshl[_u64]_m(svbool_t pg, svuint64_t op1, svint64_t op2) UQRSHL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> ShiftLogicalRoundedSaturate(Vector<ulong> value, Vector<long> count);

  /// <summary>svuint8_t svsri_n_u8 SRI Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> ShiftRightAndInsert(Vector<byte> left, Vector<byte> right, byte shift);

  /// <summary>svint16_t svsri_n_s16 SRI Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<short> ShiftRightAndInsert(Vector<short> left, Vector<short> right, byte shift);

  /// <summary>svint32_t svsri_n_s32 SRI Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<int> ShiftRightAndInsert(Vector<int> left, Vector<int> right, byte shift);

  /// <summary>svint64_t svsri_n_s64 SRI Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<long> ShiftRightAndInsert(Vector<long> left, Vector<long> right, byte shift);

  /// <summary>svint8_t svsri_n_s8 SRI Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> ShiftRightAndInsert(Vector<sbyte> left, Vector<sbyte> right, byte shift);

  /// <summary>svuint16_t svsri_n_u16 SRI Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<ushort> ShiftRightAndInsert(Vector<ushort> left, Vector<ushort> right, byte shift);

  /// <summary>svuint32_t svsri_n_u32 SRI Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<uint> ShiftRightAndInsert(Vector<uint> left, Vector<uint> right, byte shift);

  /// <summary>svuint64_t svsri_n_u64 SRI Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<ulong> ShiftRightAndInsert(Vector<ulong> left, Vector<ulong> right, byte shift);

  /// <summary>svint16_t svsra_n_s16 SSRA Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<short> ShiftRightArithmeticAdd(Vector<short> addend, Vector<short> value, byte count);

  /// <summary>svint32_t svsra_n_s32 SSRA Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<int> ShiftRightArithmeticAdd(Vector<int> addend, Vector<int> value, byte count);

  /// <summary>svint64_t svsra_n_s64 SSRA Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<long> ShiftRightArithmeticAdd(Vector<long> addend, Vector<long> value, byte count);

  /// <summary>svint8_t svsra_n_s8 SSRA Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> ShiftRightArithmeticAdd(Vector<sbyte> addend, Vector<sbyte> value, byte count);

  /// <summary>svint16_t svqshrnb_n_s32 SQSHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticNarrowingSaturateEven(Vector<int> value, byte count);

  /// <summary>svint32_t svqshrnb_n_s64 SQSHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticNarrowingSaturateEven(Vector<long> value, byte count);

  /// <summary>svint8_t svqshrnb_n_s16 SQSHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticNarrowingSaturateEven(Vector<short> value, byte count);

  /// <summary>svint16_t svqshrnt_n_s32 SQSHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticNarrowingSaturateOdd(Vector<short> even, Vector<int> value, byte count);

  /// <summary>svint32_t svqshrnt_n_s64 SQSHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticNarrowingSaturateOdd(Vector<int> even, Vector<long> value, byte count);

  /// <summary>svint8_t svqshrnt_n_s16 SQSHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticNarrowingSaturateOdd(Vector<sbyte> even, Vector<short> value, byte count);

  /// <summary>svuint8_t svqshrunb_n_s16 SQSHRUNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightArithmeticNarrowingSaturateUnsignedEven(Vector<short> value, byte count);

  /// <summary>svuint16_t svqshrunb_n_s32 SQSHRUNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightArithmeticNarrowingSaturateUnsignedEven(Vector<int> value, byte count);

  /// <summary>svuint32_t svqshrunb_n_s64 SQSHRUNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightArithmeticNarrowingSaturateUnsignedEven(Vector<long> value, byte count);

  /// <summary>svuint8_t svqshrunt_n_s16 SQSHRUNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightArithmeticNarrowingSaturateUnsignedOdd(Vector<byte> even, Vector<short> value, byte count);

  /// <summary>svuint16_t svqshrunt_n_s32 SQSHRUNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightArithmeticNarrowingSaturateUnsignedOdd(Vector<ushort> even, Vector<int> value, byte count);

  /// <summary>svuint32_t svqshrunt_n_s64 SQSHRUNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightArithmeticNarrowingSaturateUnsignedOdd(Vector<uint> even, Vector<long> value, byte count);

  /// <summary>svint16_t svrshr[_n_s16]_m(svbool_t pg, svint16_t op1, uint64_t imm2) SRSHR Ztied1.H, Pg/M, Ztied1.H, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticRounded(Vector<short> value, byte count);

  /// <summary>svint32_t svrshr[_n_s32]_m(svbool_t pg, svint32_t op1, uint64_t imm2) SRSHR Ztied1.S, Pg/M, Ztied1.S, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticRounded(Vector<int> value, byte count);

  /// <summary>svint64_t svrshr[_n_s64]_m(svbool_t pg, svint64_t op1, uint64_t imm2) SRSHR Ztied1.D, Pg/M, Ztied1.D, #imm2</summary>
  public static Vector<long> ShiftRightArithmeticRounded(Vector<long> value, byte count);

  /// <summary>svint8_t svrshr[_n_s8]_m(svbool_t pg, svint8_t op1, uint64_t imm2) SRSHR Ztied1.B, Pg/M, Ztied1.B, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticRounded(Vector<sbyte> value, byte count);

  /// <summary>svint16_t svrsra_n_s16 SRSRA Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<short> ShiftRightArithmeticRoundedAdd(Vector<short> addend, Vector<short> value, byte count);

  /// <summary>svint32_t svrsra_n_s32 SRSRA Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<int> ShiftRightArithmeticRoundedAdd(Vector<int> addend, Vector<int> value, byte count);

  /// <summary>svint64_t svrsra_n_s64 SRSRA Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<long> ShiftRightArithmeticRoundedAdd(Vector<long> addend, Vector<long> value, byte count);

  /// <summary>svint8_t svrsra_n_s8 SRSRA Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> ShiftRightArithmeticRoundedAdd(Vector<sbyte> addend, Vector<sbyte> value, byte count);

  /// <summary>svint16_t svqrshrnb_n_s32 SQRSHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticRoundedNarrowingSaturateEven(Vector<int> value, byte count);

  /// <summary>svint32_t svqrshrnb_n_s64 SQRSHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticRoundedNarrowingSaturateEven(Vector<long> value, byte count);

  /// <summary>svint8_t svqrshrnb_n_s16 SQRSHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticRoundedNarrowingSaturateEven(Vector<short> value, byte count);

  /// <summary>svint16_t svqrshrnt_n_s32 SQRSHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticRoundedNarrowingSaturateOdd(Vector<short> even, Vector<int> value, byte count);

  /// <summary>svint32_t svqrshrnt_n_s64 SQRSHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticRoundedNarrowingSaturateOdd(Vector<int> even, Vector<long> value, byte count);

  /// <summary>svint8_t svqrshrnt_n_s16 SQRSHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticRoundedNarrowingSaturateOdd(Vector<sbyte> even, Vector<short> value, byte count);

  /// <summary>svuint8_t svqrshrunb_n_s16 SQRSHRUNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedEven(Vector<short> value, byte count);

  /// <summary>svuint16_t svqrshrunb_n_s32 SQRSHRUNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedEven(Vector<int> value, byte count);

  /// <summary>svuint32_t svqrshrunb_n_s64 SQRSHRUNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedEven(Vector<long> value, byte count);

  /// <summary>svuint8_t svqrshrunt_n_s16 SQRSHRUNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedOdd(Vector<byte> even, Vector<short> value, byte count);

  /// <summary>svuint16_t svqrshrunt_n_s32 SQRSHRUNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedOdd(Vector<ushort> even, Vector<int> value, byte count);

  /// <summary>svuint32_t svqrshrunt_n_s64 SQRSHRUNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightArithmeticRoundedNarrowingSaturateUnsignedOdd(Vector<uint> even, Vector<long> value, byte count);

  /// <summary>svuint8_t svsra_n_u8 USRA Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> ShiftRightLogicalAdd(Vector<byte> addend, Vector<byte> value, byte count);

  /// <summary>svuint16_t svsra_n_u16 USRA Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<ushort> ShiftRightLogicalAdd(Vector<ushort> addend, Vector<ushort> value, byte count);

  /// <summary>svuint32_t svsra_n_u32 USRA Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<uint> ShiftRightLogicalAdd(Vector<uint> addend, Vector<uint> value, byte count);

  /// <summary>svuint64_t svsra_n_u64 USRA Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<ulong> ShiftRightLogicalAdd(Vector<ulong> addend, Vector<ulong> value, byte count);

  /// <summary>svuint8_t svshrnb_n_u16 SHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalNarrowingEven(Vector<ushort> value, byte count);

  /// <summary>svint16_t svshrnb_n_s32 SHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightLogicalNarrowingEven(Vector<int> value, byte count);

  /// <summary>svint32_t svshrnb_n_s64 SHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightLogicalNarrowingEven(Vector<long> value, byte count);

  /// <summary>svint8_t svshrnb_n_s16 SHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightLogicalNarrowingEven(Vector<short> value, byte count);

  /// <summary>svuint16_t svshrnb_n_u32 SHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalNarrowingEven(Vector<uint> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateEven(value, count)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> ShiftRightLogicalNarrowingSaturateEven(Vector<ushort> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateEven(value, count)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> ShiftRightLogicalNarrowingSaturateEven(Vector<uint> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateEven(value, count)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> ShiftRightLogicalNarrowingSaturateEven(Vector<ulong> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateOdd(even, value, count)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> ShiftRightLogicalNarrowingSaturateOdd(Vector<byte> even, Vector<ushort> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateOdd(even, value, count)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> ShiftRightLogicalNarrowingSaturateOdd(Vector<ushort> even, Vector<uint> value, byte count);

  /// <summary>Call `Sve2.ShiftRightLogicalNarrowingSaturateOdd(even, value, count)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> ShiftRightLogicalNarrowingSaturateOdd(Vector<uint> even, Vector<ulong> value, byte count);

  /// <summary>svuint32_t svshrnb_n_u64 SHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalNarrowingEven(Vector<ulong> value, byte count);

  /// <summary>svuint8_t svshrnt_n_u16 SHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalNarrowingOdd(Vector<byte> even, Vector<ushort> value, byte count);

  /// <summary>svint16_t svshrnt_n_s32 SHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightLogicalNarrowingOdd(Vector<short> even, Vector<int> value, byte count);

  /// <summary>svint32_t svshrnt_n_s64 SHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightLogicalNarrowingOdd(Vector<int> even, Vector<long> value, byte count);

  /// <summary>svint8_t svshrnt_n_s16 SHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightLogicalNarrowingOdd(Vector<sbyte> even, Vector<short> value, byte count);

  /// <summary>svuint16_t svshrnt_n_u32 SHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalNarrowingOdd(Vector<ushort> even, Vector<uint> value, byte count);

  /// <summary>svuint32_t svshrnt_n_u64 SHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalNarrowingOdd(Vector<uint> even, Vector<ulong> value, byte count);

  /// <summary>svuint8_t svrshr[_n_u8]_m(svbool_t pg, svuint8_t op1, uint64_t imm2) URSHR Ztied1.B, Pg/M, Ztied1.B, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalRounded(Vector<byte> value, byte count);

  /// <summary>svuint16_t svrshr[_n_u16]_m(svbool_t pg, svuint16_t op1, uint64_t imm2) URSHR Ztied1.H, Pg/M, Ztied1.H, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalRounded(Vector<ushort> value, byte count);

  /// <summary>svuint32_t svrshr[_n_u32]_m(svbool_t pg, svuint32_t op1, uint64_t imm2) URSHR Ztied1.S, Pg/M, Ztied1.S, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalRounded(Vector<uint> value, byte count);

  /// <summary>svuint64_t svrshr[_n_u64]_m(svbool_t pg, svuint64_t op1, uint64_t imm2) URSHR Ztied1.D, Pg/M, Ztied1.D, #imm2</summary>
  public static Vector<ulong> ShiftRightLogicalRounded(Vector<ulong> value, byte count);

  /// <summary>svuint8_t svrsra_n_u8 URSRA Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> ShiftRightLogicalRoundedAdd(Vector<byte> addend, Vector<byte> value, byte count);

  /// <summary>svuint16_t svrsra_n_u16 URSRA Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<ushort> ShiftRightLogicalRoundedAdd(Vector<ushort> addend, Vector<ushort> value, byte count);

  /// <summary>svuint32_t svrsra_n_u32 URSRA Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<uint> ShiftRightLogicalRoundedAdd(Vector<uint> addend, Vector<uint> value, byte count);

  /// <summary>svuint64_t svrsra_n_u64 URSRA Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<ulong> ShiftRightLogicalRoundedAdd(Vector<ulong> addend, Vector<ulong> value, byte count);

  /// <summary>svuint8_t svrshrnb_n_u16 RSHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalRoundedNarrowingEven(Vector<ushort> value, byte count);

  /// <summary>svint16_t svrshrnb_n_s32 RSHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightLogicalRoundedNarrowingEven(Vector<int> value, byte count);

  /// <summary>svint32_t svrshrnb_n_s64 RSHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightLogicalRoundedNarrowingEven(Vector<long> value, byte count);

  /// <summary>svint8_t svrshrnb_n_s16 RSHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightLogicalRoundedNarrowingEven(Vector<short> value, byte count);

  /// <summary>svuint16_t svrshrnb_n_u32 RSHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalRoundedNarrowingEven(Vector<uint> value, byte count);

  /// <summary>svuint32_t svrshrnb_n_u64 RSHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalRoundedNarrowingEven(Vector<ulong> value, byte count);

  /// <summary>svuint8_t svrshrnt_n_u16 RSHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalRoundedNarrowingOdd(Vector<byte> even, Vector<ushort> value, byte count);

  /// <summary>svint16_t svrshrnt_n_s32 RSHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<short> ShiftRightLogicalRoundedNarrowingOdd(Vector<short> even, Vector<int> value, byte count);

  /// <summary>svint32_t svrshrnt_n_s64 RSHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<int> ShiftRightLogicalRoundedNarrowingOdd(Vector<int> even, Vector<long> value, byte count);

  /// <summary>svint8_t svrshrnt_n_s16 RSHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<sbyte> ShiftRightLogicalRoundedNarrowingOdd(Vector<sbyte> even, Vector<short> value, byte count);

  /// <summary>svuint16_t svrshrnt_n_u32 RSHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalRoundedNarrowingOdd(Vector<ushort> even, Vector<uint> value, byte count);

  /// <summary>svuint32_t svrshrnt_n_u64 RSHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalRoundedNarrowingOdd(Vector<uint> even, Vector<ulong> value, byte count);

  /// <summary>svuint8_t svqrshrnb_n_u16 UQRSHRNB Zresult.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalRoundedNarrowingSaturateEven(Vector<ushort> value, byte count);

  /// <summary>svuint16_t svqrshrnb_n_u32 UQRSHRNB Zresult.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalRoundedNarrowingSaturateEven(Vector<uint> value, byte count);

  /// <summary>svuint32_t svqrshrnb_n_u64 UQRSHRNB Zresult.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalRoundedNarrowingSaturateEven(Vector<ulong> value, byte count);

  /// <summary>svuint8_t svqrshrnt_n_u16 UQRSHRNT Ztied.B, Zop1.H, #imm2</summary>
  public static Vector<byte> ShiftRightLogicalRoundedNarrowingSaturateOdd(Vector<byte> even, Vector<ushort> value, byte count);

  /// <summary>svuint16_t svqrshrnt_n_u32 UQRSHRNT Ztied.H, Zop1.S, #imm2</summary>
  public static Vector<ushort> ShiftRightLogicalRoundedNarrowingSaturateOdd(Vector<ushort> even, Vector<uint> value, byte count);

  /// <summary>svuint32_t svqrshrnt_n_u64 UQRSHRNT Ztied.S, Zop1.D, #imm2</summary>
  public static Vector<uint> ShiftRightLogicalRoundedNarrowingSaturateOdd(Vector<uint> even, Vector<ulong> value, byte count);

  /// <summary>svuint32_t svsbclb_u32 SBCLB Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<uint> SubtractBorrowWideningEven(Vector<uint> left, Vector<uint> right, Vector<uint> borrow);

  /// <summary>svuint64_t svsbclb_u64 SBCLB Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> SubtractBorrowWideningEven(Vector<ulong> left, Vector<ulong> right, Vector<ulong> borrow);

  /// <summary>svuint32_t svsbclt_u32 SBCLT Ztied1.S, Zop2.S, Zop3.S</summary>
  public static Vector<uint> SubtractBorrowWideningOdd(Vector<uint> left, Vector<uint> right, Vector<uint> borrow);

  /// <summary>svuint64_t svsbclt_u64 SBCLT Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> SubtractBorrowWideningOdd(Vector<ulong> left, Vector<ulong> right, Vector<ulong> borrow);

  /// <summary>svint8_t svsubhnb_s16 SUBHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> SubtractHighNarrowingEven(Vector<short> left, Vector<short> right);

  /// <summary>svint16_t svsubhnb_s32 SUBHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> SubtractHighNarrowingEven(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svsubhnb_s64 SUBHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> SubtractHighNarrowingEven(Vector<long> left, Vector<long> right);

  /// <summary>svuint8_t svsubhnb_u16 SUBHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> SubtractHighNarrowingEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint16_t svsubhnb_u32 SUBHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> SubtractHighNarrowingEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svsubhnb_u64 SUBHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> SubtractHighNarrowingEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint8_t svsubhnt_s16 SUBHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> SubtractHighNarrowingOdd(Vector<sbyte> even, Vector<short> left, Vector<short> right);

  /// <summary>svint16_t svsubhnt_s32 SUBHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> SubtractHighNarrowingOdd(Vector<short> even, Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svsubhnt_s64 SUBHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> SubtractHighNarrowingOdd(Vector<int> even, Vector<long> left, Vector<long> right);

  /// <summary>svuint8_t svsubhnt_u16 SUBHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> SubtractHighNarrowingOdd(Vector<byte> even, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint16_t svsubhnt_u32 SUBHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> SubtractHighNarrowingOdd(Vector<ushort> even, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svsubhnt_u64 SUBHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> SubtractHighNarrowingOdd(Vector<uint> even, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svrsubhnb_u16 RSUBHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> SubtractRoundedHighNarrowingEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svrsubhnb_s32 RSUBHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> SubtractRoundedHighNarrowingEven(Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svrsubhnb_s64 RSUBHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> SubtractRoundedHighNarrowingEven(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svrsubhnb_s16 RSUBHNB Zresult.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> SubtractRoundedHighNarrowingEven(Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svrsubhnb_u32 RSUBHNB Zresult.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> SubtractRoundedHighNarrowingEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svrsubhnb_u64 RSUBHNB Zresult.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> SubtractRoundedHighNarrowingEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svrsubhnt_u16 RSUBHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<byte> SubtractRoundedHighNarrowingOdd(Vector<byte> even, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint16_t svrsubhnt_s32 RSUBHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<short> SubtractRoundedHighNarrowingOdd(Vector<short> even, Vector<int> left, Vector<int> right);

  /// <summary>svint32_t svrsubhnt_s64 RSUBHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<int> SubtractRoundedHighNarrowingOdd(Vector<int> even, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svrsubhnt_s16 RSUBHNT Ztied.B, Zop1.H, Zop2.H</summary>
  public static Vector<sbyte> SubtractRoundedHighNarrowingOdd(Vector<sbyte> even, Vector<short> left, Vector<short> right);

  /// <summary>svuint16_t svrsubhnt_u32 RSUBHNT Ztied.H, Zop1.S, Zop2.S</summary>
  public static Vector<ushort> SubtractRoundedHighNarrowingOdd(Vector<ushort> even, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svrsubhnt_u64 RSUBHNT Ztied.S, Zop1.D, Zop2.D</summary>
  public static Vector<uint> SubtractRoundedHighNarrowingOdd(Vector<uint> even, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svqsub[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svqsub[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svqsub[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UQSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B UQSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B UQSUBR Ztied2.B, Pg/M, Ztied2.B, Zop1.B UQSUB Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> SubtractSaturate(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svqsub[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svqsub[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svqsub[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SQSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H SQSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H SQSUBR Ztied2.H, Pg/M, Ztied2.H, Zop1.H SQSUB Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> SubtractSaturate(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqsub[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svqsub[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svqsub[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SQSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S SQSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S SQSUBR Ztied2.S, Pg/M, Ztied2.S, Zop1.S SQSUB Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> SubtractSaturate(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqsub[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svqsub[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svqsub[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SQSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D SQSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D SQSUBR Ztied2.D, Pg/M, Ztied2.D, Zop1.D SQSUB Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> SubtractSaturate(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svqsub[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svqsub[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svqsub[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SQSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B SQSUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B SQSUBR Ztied2.B, Pg/M, Ztied2.B, Zop1.B SQSUB Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> SubtractSaturate(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svqsub[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svqsub[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svqsub[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UQSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H UQSUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H UQSUBR Ztied2.H, Pg/M, Ztied2.H, Zop1.H UQSUB Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> SubtractSaturate(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svqsub[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svqsub[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svqsub[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UQSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S UQSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S UQSUBR Ztied2.S, Pg/M, Ztied2.S, Zop1.S UQSUB Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> SubtractSaturate(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svqsub[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svqsub[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svqsub[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UQSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D UQSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D UQSUBR Ztied2.D, Pg/M, Ztied2.D, Zop1.D UQSUB Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> SubtractSaturate(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint16_t svsubwb_s16 SSUBWB Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<short> SubtractWideningEven(Vector<short> left, Vector<sbyte> right);

  /// <summary>svint32_t svsubwb_s32 SSUBWB Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<int> SubtractWideningEven(Vector<int> left, Vector<short> right);

  /// <summary>svint64_t svsubwb_s64 SSUBWB Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<long> SubtractWideningEven(Vector<long> left, Vector<int> right);

  /// <summary>svuint16_t svsubwb_u16 USUBWB Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<ushort> SubtractWideningEven(Vector<ushort> left, Vector<byte> right);

  /// <summary>svuint32_t svsubwb_u32 USUBWB Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<uint> SubtractWideningEven(Vector<uint> left, Vector<ushort> right);

  /// <summary>svuint64_t svsubwb_u64 USUBWB Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<ulong> SubtractWideningEven(Vector<ulong> left, Vector<uint> right);

  /// <summary>svint16_t svsublb_s16 SSUBLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> SubtractWideningEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svsublb_s32 SSUBLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> SubtractWideningEven(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svsublb_s64 SSUBLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> SubtractWideningEven(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svsublb_u16 USUBLB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> SubtractWideningEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svsublb_u32 USUBLB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> SubtractWideningEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svsublb_u64 USUBLB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> SubtractWideningEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svsublbt_s16 SSUBLBT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> SubtractWideningEvenOdd(Vector<sbyte> leftEven, Vector<sbyte> rightOdd);

  /// <summary>svint32_t svsublbt_s32 SSUBLBT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> SubtractWideningEvenOdd(Vector<short> leftEven, Vector<short> rightOdd);

  /// <summary>svint64_t svsublbt_s64 SSUBLBT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> SubtractWideningEvenOdd(Vector<int> leftEven, Vector<int> rightOdd);

  /// <summary>svint16_t svsubwt_s16 SSUBWT Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<short> SubtractWideningOdd(Vector<short> left, Vector<sbyte> right);

  /// <summary>svint32_t svsubwt_s32 SSUBWT Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<int> SubtractWideningOdd(Vector<int> left, Vector<short> right);

  /// <summary>svint64_t svsubwt_s64 SSUBWT Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<long> SubtractWideningOdd(Vector<long> left, Vector<int> right);

  /// <summary>svuint16_t svsubwt_u16 USUBWT Zresult.H, Zop1.H, Zop2.B</summary>
  public static Vector<ushort> SubtractWideningOdd(Vector<ushort> left, Vector<byte> right);

  /// <summary>svuint32_t svsubwt_u32 USUBWT Zresult.S, Zop1.S, Zop2.H</summary>
  public static Vector<uint> SubtractWideningOdd(Vector<uint> left, Vector<ushort> right);

  /// <summary>svuint64_t svsubwt_u64 USUBWT Zresult.D, Zop1.D, Zop2.S</summary>
  public static Vector<ulong> SubtractWideningOdd(Vector<ulong> left, Vector<uint> right);

  /// <summary>svint16_t svsublt_s16 SSUBLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> SubtractWideningOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint32_t svsublt_s32 SSUBLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> SubtractWideningOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint64_t svsublt_s64 SSUBLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> SubtractWideningOdd(Vector<int> left, Vector<int> right);

  /// <summary>svuint16_t svsublt_u16 USUBLT Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<ushort> SubtractWideningOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint32_t svsublt_u32 USUBLT Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<uint> SubtractWideningOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint64_t svsublt_u64 USUBLT Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<ulong> SubtractWideningOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svint16_t svsubltb_s16 SSUBLTB Zresult.H, Zop1.B, Zop2.B</summary>
  public static Vector<short> SubtractWideningOddEven(Vector<sbyte> leftOdd, Vector<sbyte> rightEven);

  /// <summary>svint32_t svsubltb_s32 SSUBLTB Zresult.S, Zop1.H, Zop2.H</summary>
  public static Vector<int> SubtractWideningOddEven(Vector<short> leftOdd, Vector<short> rightEven);

  /// <summary>svint64_t svsubltb_s64 SSUBLTB Zresult.D, Zop1.S, Zop2.S</summary>
  public static Vector<long> SubtractWideningOddEven(Vector<int> leftOdd, Vector<int> rightEven);

  /// <summary>svuint8_t svtbl2_u8 TBL Zd.B, { Zn1.B, Zn2.B }, Zm.B</summary>
  public static Vector<byte> VectorTableLookup(ValueTuple<Vector<byte>,Vector<byte>> table, Vector<byte> indices);

  /// <summary>svuint16_t svtbl2_u16 TBL Zd.H, { Zn1.H, Zn2.H }, Zm.H</summary>
  public static Vector<ushort> VectorTableLookup(ValueTuple<Vector<ushort>,Vector<ushort>> table, Vector<ushort> indices);

  /// <summary>svuint32_t svtbl2_u32 TBL Zd.S, { Zn1.S, Zn2.S }, Zm.S</summary>
  public static Vector<uint> VectorTableLookup(ValueTuple<Vector<uint>,Vector<uint>> table, Vector<uint> indices);

  /// <summary>svuint64_t svtbl2_u64 TBL Zd.D, { Zn1.D, Zn2.D }, Zm.D</summary>
  public static Vector<ulong> VectorTableLookup(ValueTuple<Vector<ulong>,Vector<ulong>> table, Vector<ulong> indices);

  /// <summary>svfloat32_t svtbl2_f32 TBL Zd.S, { Zn1.S, Zn2.S }, Zm.S</summary>
  public static Vector<float> VectorTableLookup(ValueTuple<Vector<float>,Vector<float>> table, Vector<uint> indices);

  /// <summary>svfloat64_t svtbl2_f64 TBL Zd.D, { Zn1.D, Zn2.D }, Zm.D</summary>
  public static Vector<double> VectorTableLookup(ValueTuple<Vector<double>,Vector<double>> table, Vector<ulong> indices);

  /// <summary>svint8_t svtbl2_s8 TBL Zd.B, { Zn1.B, Zn2.B }, Zm.B</summary>
  public static Vector<sbyte> VectorTableLookup(ValueTuple<Vector<sbyte>,Vector<sbyte>> table, Vector<byte> indices);

  /// <summary>svint16_t svtbl2_s16 TBL Zd.H, { Zn1.H, Zn2.H }, Zm.H</summary>
  public static Vector<short> VectorTableLookup(ValueTuple<Vector<short>,Vector<short>> table, Vector<ushort> indices);

  /// <summary>svint32_t svtbl2_s32 TBL Zd.S, { Zn1.S, Zn2.S }, Zm.S</summary>
  public static Vector<int> VectorTableLookup(ValueTuple<Vector<int>,Vector<int>> table, Vector<uint> indices);

  /// <summary>svint64_t svtbl2_s64 TBL Zd.D, { Zn1.D, Zn2.D }, Zm.D</summary>
  public static Vector<long> VectorTableLookup(ValueTuple<Vector<long>,Vector<long>> table, Vector<ulong> indices);

  /// <summary>svfloat32_t svtbx_f32 TBX Zd.S, Zn.S, Zm.S</summary>
  public static Vector<float> VectorTableLookupExtension(Vector<float> defaultValues, Vector<float> data, Vector<uint> indices);

  /// <summary>svfloat64_t svtbx_f64 TBX Zd.D, Zn.D, Zm.D</summary>
  public static Vector<double> VectorTableLookupExtension(Vector<double> defaultValues, Vector<double> data, Vector<ulong> indices);

  /// <summary>svint8_t svtbx_s8 TBX Zd.B, Zn.B, Zm.B</summary>
  public static Vector<sbyte> VectorTableLookupExtension(Vector<sbyte> defaultValues, Vector<sbyte> data, Vector<byte> indices);

  /// <summary>svint16_t svtbx_s16 TBX Zd.H, Zn.H, Zm.H</summary>
  public static Vector<short> VectorTableLookupExtension(Vector<short> defaultValues, Vector<short> data, Vector<ushort> indices);

  /// <summary>svint32_t svtbx_s32 TBX Zd.S, Zn.S, Zm.S</summary>
  public static Vector<int> VectorTableLookupExtension(Vector<int> defaultValues, Vector<int> data, Vector<uint> indices);

  /// <summary>svint64_t svtbx_s64 TBX Zd.D, Zn.D, Zm.D</summary>
  public static Vector<long> VectorTableLookupExtension(Vector<long> defaultValues, Vector<long> data, Vector<ulong> indices);

  /// <summary>svuint8_t svtbx_u8 TBX Zd.B, Zn.B, Zm.B</summary>
  public static Vector<byte> VectorTableLookupExtension(Vector<byte> defaultValues, Vector<byte> data, Vector<byte> indices);

  /// <summary>svuint16_t svtbx_u16 TBX Zd.H, Zn.H, Zm.H</summary>
  public static Vector<ushort> VectorTableLookupExtension(Vector<ushort> defaultValues, Vector<ushort> data, Vector<ushort> indices);

  /// <summary>svuint32_t svtbx_u32 TBX Zd.S, Zn.S, Zm.S</summary>
  public static Vector<uint> VectorTableLookupExtension(Vector<uint> defaultValues, Vector<uint> data, Vector<uint> indices);

  /// <summary>svuint64_t svtbx_u64 TBX Zd.D, Zn.D, Zm.D</summary>
  public static Vector<ulong> VectorTableLookupExtension(Vector<ulong> defaultValues, Vector<ulong> data, Vector<ulong> indices);

  /// <summary>svuint8_t sveor3_u8 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<byte> Xor(Vector<byte> value1, Vector<byte> value2, Vector<byte> value3);

  /// <summary>svint16_t sveor3_s16 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<short> Xor(Vector<short> value1, Vector<short> value2, Vector<short> value3);

  /// <summary>svint32_t sveor3_s32 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<int> Xor(Vector<int> value1, Vector<int> value2, Vector<int> value3);

  /// <summary>svint64_t sveor3_s64 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<long> Xor(Vector<long> value1, Vector<long> value2, Vector<long> value3);

  /// <summary>svint8_t sveor3_s8 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<sbyte> Xor(Vector<sbyte> value1, Vector<sbyte> value2, Vector<sbyte> value3);

  /// <summary>svuint16_t sveor3_u16 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ushort> Xor(Vector<ushort> value1, Vector<ushort> value2, Vector<ushort> value3);

  /// <summary>svuint32_t sveor3_u32 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<uint> Xor(Vector<uint> value1, Vector<uint> value2, Vector<uint> value3);

  /// <summary>svuint64_t sveor3_u64 EOR3 Ztied1.D, Ztied1.D, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> Xor(Vector<ulong> value1, Vector<ulong> value2, Vector<ulong> value3);

  /// <summary>svuint8_t svxar_n_u8 XAR Ztied1.B, Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> XorRotateRight(Vector<byte> left, Vector<byte> right, byte count);

  /// <summary>svint16_t svxar_n_s16 XAR Ztied1.H, Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<short> XorRotateRight(Vector<short> left, Vector<short> right, byte count);

  /// <summary>svint32_t svxar_n_s32 XAR Ztied1.S, Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<int> XorRotateRight(Vector<int> left, Vector<int> right, byte count);

  /// <summary>svint64_t svxar_n_s64 XAR Ztied1.D, Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<long> XorRotateRight(Vector<long> left, Vector<long> right, byte count);

  /// <summary>svint8_t svxar_n_s8 XAR Ztied1.B, Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> XorRotateRight(Vector<sbyte> left, Vector<sbyte> right, byte count);

  /// <summary>svuint16_t svxar_n_u16 XAR Ztied1.H, Ztied1.H, Zop2.H, #imm3</summary>
  public static Vector<ushort> XorRotateRight(Vector<ushort> left, Vector<ushort> right, byte count);

  /// <summary>svuint32_t svxar_n_u32 XAR Ztied1.S, Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<uint> XorRotateRight(Vector<uint> left, Vector<uint> right, byte count);

  /// <summary>svuint64_t svxar_n_u64 XAR Ztied1.D, Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<ulong> XorRotateRight(Vector<ulong> left, Vector<ulong> right, byte count);

  /// <summary>Use `Arm64` from `System.Runtime.Intrinsics.Arm.Sve2.Arm64`.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Access the `bool` property `Arm64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
