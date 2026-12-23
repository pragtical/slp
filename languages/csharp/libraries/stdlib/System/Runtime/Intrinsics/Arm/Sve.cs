using System.Runtime.Intrinsics.Arm;

/// <summary>Provides access to the ARM SVE hardware instructions via intrinsics.</summary>
public class Sve : AdvSimd {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>svfloat64_t svabs[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svabs[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svabs[_f64]_z(svbool_t pg, svfloat64_t op) FABS Ztied.D, Pg/M, Zop.D FABS Ztied.D, Pg/M, Ztied.D</summary>
  public static Vector<double> Abs(Vector<double> value);

  /// <summary>svint16_t svabs[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svabs[_s16]_x(svbool_t pg, svint16_t op) svint16_t svabs[_s16]_z(svbool_t pg, svint16_t op) ABS Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> Abs(Vector<short> value);

  /// <summary>svint32_t svabs[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svabs[_s32]_x(svbool_t pg, svint32_t op) svint32_t svabs[_s32]_z(svbool_t pg, svint32_t op) ABS Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> Abs(Vector<int> value);

  /// <summary>svint64_t svabs[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svabs[_s64]_x(svbool_t pg, svint64_t op) svint64_t svabs[_s64]_z(svbool_t pg, svint64_t op) ABS Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> Abs(Vector<long> value);

  /// <summary>svint8_t svabs[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svabs[_s8]_x(svbool_t pg, svint8_t op) svint8_t svabs[_s8]_z(svbool_t pg, svint8_t op) ABS Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<sbyte> Abs(Vector<sbyte> value);

  /// <summary>svfloat32_t svabs[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svabs[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svabs[_f32]_z(svbool_t pg, svfloat32_t op) FABS Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> Abs(Vector<float> value);

  /// <summary>svbool_t svacgt_f64 FACGT Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> AbsoluteCompareGreaterThan(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svacgt_f32 FACGT Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> AbsoluteCompareGreaterThan(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svacge_f64 FACGE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> AbsoluteCompareGreaterThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svacge_f32 FACGE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> AbsoluteCompareGreaterThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svaclt_f64 FACLT Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> AbsoluteCompareLessThan(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svaclt_f32 FACLT Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> AbsoluteCompareLessThan(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svacle_f64 FACLE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> AbsoluteCompareLessThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svacle_f32 FACLE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> AbsoluteCompareLessThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>svuint8_t svabd[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svabd[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) UABD Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> AbsoluteDifference(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svabd[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svabd[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svabd[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FABD Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> AbsoluteDifference(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svabd[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svabd[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svabd[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SABD Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> AbsoluteDifference(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svabd[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svabd[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svabd[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SABD Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> AbsoluteDifference(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svabd[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svabd[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svabd[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SABD Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> AbsoluteDifference(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svabd[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svabd[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svabd[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SABD Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> AbsoluteDifference(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svabd[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svabd[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svabd[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FABD Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> AbsoluteDifference(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svabd[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svabd[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svabd[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UABD Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> AbsoluteDifference(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svabd[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svabd[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svabd[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UABD Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> AbsoluteDifference(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svabd[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svabd[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svabd[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UABD Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> AbsoluteDifference(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svadd[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svadd[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svadd[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) ADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> Add(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svadd[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svadd[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svadd[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> Add(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svadd[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svadd[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svadd[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) ADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> Add(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svadd[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svadd[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svadd[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) ADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> Add(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svadd[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svadd[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svadd[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) ADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> Add(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svadd[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svadd[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svadd[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) ADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> Add(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svadd[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svadd[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svadd[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> Add(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svadd[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svadd[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svadd[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) ADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> Add(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svadd[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svadd[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svadd[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) ADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> Add(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svadd[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svadd[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svadd[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) ADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> Add(Vector<ulong> left, Vector<ulong> right);

  /// <summary>float64_t svaddv_f64 FADDV Dresult, Pg, Zop.D</summary>
  public static Vector<double> AddAcross(Vector<double> value);

  /// <summary>int64_t svaddv_s16 SADDV Dresult, Pg, Zop.H</summary>
  public static Vector<long> AddAcross(Vector<short> value);

  /// <summary>int64_t svaddv_s32 SADDV Dresult, Pg, Zop.S</summary>
  public static Vector<long> AddAcross(Vector<int> value);

  /// <summary>int64_t svaddv_s8 SADDV Dresult, Pg, Zop.B</summary>
  public static Vector<long> AddAcross(Vector<sbyte> value);

  /// <summary>int64_t svaddv_s64 UADDV Dresult, Pg, Zop.D</summary>
  public static Vector<long> AddAcross(Vector<long> value);

  /// <summary>float32_t svaddv_f32 FADDV Sresult, Pg, Zop.S</summary>
  public static Vector<float> AddAcross(Vector<float> value);

  /// <summary>uint64_t svaddv_u8 UADDV Dresult, Pg, Zop.B</summary>
  public static Vector<ulong> AddAcross(Vector<byte> value);

  /// <summary>uint64_t svaddv_u16 UADDV Dresult, Pg, Zop.H</summary>
  public static Vector<ulong> AddAcross(Vector<ushort> value);

  /// <summary>uint64_t svaddv_u32 UADDV Dresult, Pg, Zop.S</summary>
  public static Vector<ulong> AddAcross(Vector<uint> value);

  /// <summary>uint64_t svaddv_u64 UADDV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> AddAcross(Vector<ulong> value);

  /// <summary>svfloat64_t svcadd[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, uint64_t imm_rotation) svfloat64_t svcadd[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, uint64_t imm_rotation) svfloat64_t svcadd[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, uint64_t imm_rotation) FCADD Ztied1.D, Pg/M, Ztied1.D, Zop2.D, #imm_rotation</summary>
  public static Vector<double> AddRotateComplex(Vector<double> left, Vector<double> right, byte rotation);

  /// <summary>svfloat32_t svcadd[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, uint64_t imm_rotation) svfloat32_t svcadd[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, uint64_t imm_rotation) svfloat32_t svcadd[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, uint64_t imm_rotation) FCADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S, #imm_rotation FCADD Ztied1.S, Pg/M, Ztied1.S, Zop2.S, #imm_rotation</summary>
  public static Vector<float> AddRotateComplex(Vector<float> left, Vector<float> right, byte rotation);

  /// <summary>svuint8_t svqadd_u8 UQADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> AddSaturate(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svqadd_s16 SQADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> AddSaturate(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqadd_s32 SQADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> AddSaturate(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqadd_s64 SQADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> AddSaturate(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svqadd_s8 SQADD Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> AddSaturate(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svqadd_u16 UQADD Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> AddSaturate(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svqadd_u32 UQADD Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> AddSaturate(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svqadd_u64 UQADD Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> AddSaturate(Vector<ulong> left, Vector<ulong> right);

  /// <summary>float64_t svadda_f64 FADDA Dtied, Pg, Dtied, Zop.D</summary>
  public static Vector<double> AddSequentialAcross(Vector<double> initial, Vector<double> value);

  /// <summary>float32_t svadda_f32 FADDA Stied, Pg, Stied, Zop.S</summary>
  public static Vector<float> AddSequentialAcross(Vector<float> initial, Vector<float> value);

  /// <summary>svuint8_t svand[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svand[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svand[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<byte> And(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svand[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svand[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svand[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<short> And(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svand[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svand[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svand[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<int> And(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svand[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svand[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svand[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<long> And(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svand[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svand[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svand[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<sbyte> And(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svand[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svand[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svand[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ushort> And(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svand[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svand[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svand[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<uint> And(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svand[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svand[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svand[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) AND Zresult.D, Zop1.D, Zop2.D svbool_t svand[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) AND Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ulong> And(Vector<ulong> left, Vector<ulong> right);

  /// <summary>uint8_t svandv_u8 ANDV Bresult, Pg, Zop.B</summary>
  public static Vector<byte> AndAcross(Vector<byte> value);

  /// <summary>int16_t svandv_s16 ANDV Hresult, Pg, Zop.H</summary>
  public static Vector<short> AndAcross(Vector<short> value);

  /// <summary>int32_t svandv_s32 ANDV Sresult, Pg, Zop.S</summary>
  public static Vector<int> AndAcross(Vector<int> value);

  /// <summary>int64_t svandv_s64 ANDV Dresult, Pg, Zop.D</summary>
  public static Vector<long> AndAcross(Vector<long> value);

  /// <summary>int8_t svandv_s8 ANDV Bresult, Pg, Zop.B</summary>
  public static Vector<sbyte> AndAcross(Vector<sbyte> value);

  /// <summary>uint16_t svandv_u16 ANDV Hresult, Pg, Zop.H</summary>
  public static Vector<ushort> AndAcross(Vector<ushort> value);

  /// <summary>uint32_t svandv_u32 ANDV Sresult, Pg, Zop.S</summary>
  public static Vector<uint> AndAcross(Vector<uint> value);

  /// <summary>uint64_t svandv_u64 ANDV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> AndAcross(Vector<ulong> value);

  /// <summary>svuint8_t svbic[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svbic[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svbic[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) BIC Ztied1.B, Pg/M, Ztied1.B, Zop2.B BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<byte> BitwiseClear(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svbic[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svbic[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svbic[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) BIC Ztied1.H, Pg/M, Ztied1.H, Zop2.H BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<short> BitwiseClear(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svbic[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svbic[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svbic[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) BIC Ztied1.S, Pg/M, Ztied1.S, Zop2.S BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<int> BitwiseClear(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svbic[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svbic[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svbic[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) BIC Ztied1.D, Pg/M, Ztied1.D, Zop2.D BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<long> BitwiseClear(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svbic[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svbic[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svbic[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) BIC Ztied1.B, Pg/M, Ztied1.B, Zop2.B BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<sbyte> BitwiseClear(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svbic[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svbic[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svbic[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) BIC Ztied1.H, Pg/M, Ztied1.H, Zop2.H BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ushort> BitwiseClear(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svbic[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svbic[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svbic[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) BIC Ztied1.S, Pg/M, Ztied1.S, Zop2.S BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<uint> BitwiseClear(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svbic[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svbic[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svbic[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) BIC Ztied1.D, Pg/M, Ztied1.D, Zop2.D BIC Zresult.D, Zop1.D, Zop2.D svbool_t svbic[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BIC Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ulong> BitwiseClear(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svcnot[_u8]_m(svuint8_t inactive, svbool_t pg, svuint8_t op) svuint8_t svcnot[_u8]_x(svbool_t pg, svuint8_t op) svuint8_t svcnot[_u8]_z(svbool_t pg, svuint8_t op) CNOT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> BooleanNot(Vector<byte> value);

  /// <summary>svint16_t svcnot[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svcnot[_s16]_x(svbool_t pg, svint16_t op) svint16_t svcnot[_s16]_z(svbool_t pg, svint16_t op) CNOT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> BooleanNot(Vector<short> value);

  /// <summary>svint32_t svcnot[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svcnot[_s32]_x(svbool_t pg, svint32_t op) svint32_t svcnot[_s32]_z(svbool_t pg, svint32_t op) CNOT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> BooleanNot(Vector<int> value);

  /// <summary>svint64_t svcnot[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svcnot[_s64]_x(svbool_t pg, svint64_t op) svint64_t svcnot[_s64]_z(svbool_t pg, svint64_t op) CNOT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> BooleanNot(Vector<long> value);

  /// <summary>svint8_t svcnot[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svcnot[_s8]_x(svbool_t pg, svint8_t op) svint8_t svcnot[_s8]_z(svbool_t pg, svint8_t op) CNOT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<sbyte> BooleanNot(Vector<sbyte> value);

  /// <summary>svuint16_t svcnot[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svcnot[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svcnot[_u16]_z(svbool_t pg, svuint16_t op) CNOT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> BooleanNot(Vector<ushort> value);

  /// <summary>svuint32_t svcnot[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svcnot[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svcnot[_u32]_z(svbool_t pg, svuint32_t op) CNOT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> BooleanNot(Vector<uint> value);

  /// <summary>svuint64_t svcnot[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svcnot[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svcnot[_u64]_z(svbool_t pg, svuint64_t op) CNOT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> BooleanNot(Vector<ulong> value);

  /// <summary>svfloat64_t svcompact_f64 COMPACT Zresult.D, Pg, Zop.D</summary>
  public static Vector<double> Compact(Vector<double> mask, Vector<double> value);

  /// <summary>svint32_t svcompact_s32 COMPACT Zresult.S, Pg, Zop.S</summary>
  public static Vector<int> Compact(Vector<int> mask, Vector<int> value);

  /// <summary>svint64_t svcompact_s64 COMPACT Zresult.D, Pg, Zop.D</summary>
  public static Vector<long> Compact(Vector<long> mask, Vector<long> value);

  /// <summary>svfloat32_t svcompact_f32 COMPACT Zresult.S, Pg, Zop.S</summary>
  public static Vector<float> Compact(Vector<float> mask, Vector<float> value);

  /// <summary>svuint32_t svcompact_u32 COMPACT Zresult.S, Pg, Zop.S</summary>
  public static Vector<uint> Compact(Vector<uint> mask, Vector<uint> value);

  /// <summary>svuint64_t svcompact_u64 COMPACT Zresult.D, Pg, Zop.D</summary>
  public static Vector<ulong> Compact(Vector<ulong> mask, Vector<ulong> value);

  /// <summary>svbool_t svcmpeq_u8 CMPEQ Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<byte> CompareEqual(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmpeq_f64 FCMEQ Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> CompareEqual(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmpeq_s16 CMPEQ Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<short> CompareEqual(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmpeq_wide_s16 CMPEQ Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareEqual(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmpeq_s32 CMPEQ Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<int> CompareEqual(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmpeq_wide_s32 CMPEQ Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareEqual(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmpeq_s64 CMPEQ Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<long> CompareEqual(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmpeq_s8 CMPEQ Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> CompareEqual(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmpeq_wide_s8 CMPEQ Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareEqual(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmpeq_f32 FCMEQ Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> CompareEqual(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmpeq_u16 CMPEQ Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> CompareEqual(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmpeq_u32 CMPEQ Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<uint> CompareEqual(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmpeq_u64 CMPEQ Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> CompareEqual(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpgt_u8 CMPHI Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<byte> CompareGreaterThan(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmpgt_wide_u8 CMPHI Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<byte> CompareGreaterThan(Vector<byte> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpgt_f64 FCMGT Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> CompareGreaterThan(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmpgt_s16 CMPGT Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<short> CompareGreaterThan(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmpgt_wide_s16 CMPGT Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareGreaterThan(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmpgt_s32 CMPGT Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<int> CompareGreaterThan(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmpgt_wide_s32 CMPGT Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareGreaterThan(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmpgt_s64 CMPGT Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<long> CompareGreaterThan(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmpgt_s8 CMPGT Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> CompareGreaterThan(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmpgt_wide_s8 CMPGT Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareGreaterThan(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmpgt_f32 FCMGT Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> CompareGreaterThan(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmpgt_u16 CMPHI Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> CompareGreaterThan(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmpgt_wide_u16 CMPHI Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<ushort> CompareGreaterThan(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpgt_u32 CMPHI Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<uint> CompareGreaterThan(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmpgt_wide_u32 CMPHI Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<uint> CompareGreaterThan(Vector<uint> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpgt_u64 CMPHI Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> CompareGreaterThan(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpge_u8 CMPHS Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<byte> CompareGreaterThanOrEqual(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmpge_wide_u8 CMPHS Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<byte> CompareGreaterThanOrEqual(Vector<byte> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpge_f64 FCMGE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> CompareGreaterThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmpge_s16 CMPGE Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<short> CompareGreaterThanOrEqual(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmpge_wide_s16 CMPGE Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareGreaterThanOrEqual(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmpge_s32 CMPGE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<int> CompareGreaterThanOrEqual(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmpge_wide_s32 CMPGE Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareGreaterThanOrEqual(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmpge_s64 CMPGE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<long> CompareGreaterThanOrEqual(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmpge_s8 CMPGE Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> CompareGreaterThanOrEqual(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmpge_wide_s8 CMPGE Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareGreaterThanOrEqual(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmpge_f32 FCMGE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> CompareGreaterThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmpge_u16 CMPHS Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> CompareGreaterThanOrEqual(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmpge_wide_u16 CMPHS Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<ushort> CompareGreaterThanOrEqual(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpge_u32 CMPHS Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<uint> CompareGreaterThanOrEqual(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmpge_wide_u32 CMPHS Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<uint> CompareGreaterThanOrEqual(Vector<uint> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpge_u64 CMPHS Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> CompareGreaterThanOrEqual(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmplt_u8 CMPHI Presult.B, Pg/Z, Zop2.B, Zop1.B</summary>
  public static Vector<byte> CompareLessThan(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmplt_wide_u8 CMPLO Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<byte> CompareLessThan(Vector<byte> left, Vector<ulong> right);

  /// <summary>svbool_t svcmplt_f64 FCMGT Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<double> CompareLessThan(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmplt_s16 CMPGT Presult.H, Pg/Z, Zop2.H, Zop1.H</summary>
  public static Vector<short> CompareLessThan(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmplt_wide_s16 CMPLT Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareLessThan(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmplt_s32 CMPGT Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<int> CompareLessThan(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmplt_wide_s32 CMPLT Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareLessThan(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmplt_s64 CMPGT Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<long> CompareLessThan(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmplt_s8 CMPGT Presult.B, Pg/Z, Zop2.B, Zop1.B</summary>
  public static Vector<sbyte> CompareLessThan(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmplt_wide_s8 CMPLT Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareLessThan(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmplt_f32 FCMGT Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<float> CompareLessThan(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmplt_u16 CMPHI Presult.H, Pg/Z, Zop2.H, Zop1.H</summary>
  public static Vector<ushort> CompareLessThan(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmplt_wide_u16 CMPLO Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<ushort> CompareLessThan(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svbool_t svcmplt_u32 CMPHI Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<uint> CompareLessThan(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmplt_wide_u32 CMPLO Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<uint> CompareLessThan(Vector<uint> left, Vector<ulong> right);

  /// <summary>svbool_t svcmplt_u64 CMPHI Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<ulong> CompareLessThan(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmple_u8 CMPHS Presult.B, Pg/Z, Zop2.B, Zop1.B</summary>
  public static Vector<byte> CompareLessThanOrEqual(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmple_wide_u8 CMPLS Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<byte> CompareLessThanOrEqual(Vector<byte> left, Vector<ulong> right);

  /// <summary>svbool_t svcmple_f64 FCMGE Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<double> CompareLessThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmple_s16 CMPGE Presult.H, Pg/Z, Zop2.H, Zop1.H</summary>
  public static Vector<short> CompareLessThanOrEqual(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmple_wide_s16 CMPLE Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareLessThanOrEqual(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmple_s32 CMPGE Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<int> CompareLessThanOrEqual(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmple_wide_s32 CMPLE Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareLessThanOrEqual(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmple_s64 CMPGE Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<long> CompareLessThanOrEqual(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmple_s8 CMPGE Presult.B, Pg/Z, Zop2.B, Zop1.B</summary>
  public static Vector<sbyte> CompareLessThanOrEqual(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmple_wide_s8 CMPLE Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareLessThanOrEqual(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmple_f32 FCMGE Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<float> CompareLessThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmple_u16 CMPHS Presult.H, Pg/Z, Zop2.H, Zop1.H</summary>
  public static Vector<ushort> CompareLessThanOrEqual(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmple_wide_u16 CMPLS Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<ushort> CompareLessThanOrEqual(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svbool_t svcmple_u32 CMPHS Presult.S, Pg/Z, Zop2.S, Zop1.S</summary>
  public static Vector<uint> CompareLessThanOrEqual(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmple_wide_u32 CMPLS Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<uint> CompareLessThanOrEqual(Vector<uint> left, Vector<ulong> right);

  /// <summary>svbool_t svcmple_u64 CMPHS Presult.D, Pg/Z, Zop2.D, Zop1.D</summary>
  public static Vector<ulong> CompareLessThanOrEqual(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpne_u8 CMPNE Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<byte> CompareNotEqualTo(Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svcmpne_f64 FCMNE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> CompareNotEqualTo(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmpne_s16 CMPNE Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<short> CompareNotEqualTo(Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svcmpne_wide_s16 CMPNE Presult.H, Pg/Z, Zop1.H, Zop2.D</summary>
  public static Vector<short> CompareNotEqualTo(Vector<short> left, Vector<long> right);

  /// <summary>svbool_t svcmpne_s32 CMPNE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<int> CompareNotEqualTo(Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svcmpne_wide_s32 CMPNE Presult.S, Pg/Z, Zop1.S, Zop2.D</summary>
  public static Vector<int> CompareNotEqualTo(Vector<int> left, Vector<long> right);

  /// <summary>svbool_t svcmpne_s64 CMPNE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<long> CompareNotEqualTo(Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svcmpne_s8 CMPNE Presult.B, Pg/Z, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> CompareNotEqualTo(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svcmpne_wide_s8 CMPNE Presult.B, Pg/Z, Zop1.B, Zop2.D</summary>
  public static Vector<sbyte> CompareNotEqualTo(Vector<sbyte> left, Vector<long> right);

  /// <summary>svbool_t svcmpne_f32 FCMNE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> CompareNotEqualTo(Vector<float> left, Vector<float> right);

  /// <summary>svbool_t svcmpne_u16 CMPNE Presult.H, Pg/Z, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> CompareNotEqualTo(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svcmpne_u32 CMPNE Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<uint> CompareNotEqualTo(Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svcmpne_u64 CMPNE Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> CompareNotEqualTo(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svbool_t svcmpuo_f64 FCMUO Presult.D, Pg/Z, Zop1.D, Zop2.D</summary>
  public static Vector<double> CompareUnordered(Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svcmpuo_f32 FCMUO Presult.S, Pg/Z, Zop1.S, Zop2.S</summary>
  public static Vector<float> CompareUnordered(Vector<float> left, Vector<float> right);

  /// <summary>svuint32_t svadrh[_u32base]_[s32]index(svuint32_t bases, svint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #1]</summary>
  public static Vector<uint> Compute16BitAddresses(Vector<uint> bases, Vector<int> indices);

  /// <summary>svuint32_t svadrh[_u32base]_[u32]index(svuint32_t bases, svuint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #1]</summary>
  public static Vector<uint> Compute16BitAddresses(Vector<uint> bases, Vector<uint> indices);

  /// <summary>svuint64_t svadrh[_u64base]_[s64]index(svuint64_t bases, svint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> Compute16BitAddresses(Vector<ulong> bases, Vector<long> indices);

  /// <summary>svuint64_t svadrh[_u64base]_[u64]index(svuint64_t bases, svuint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> Compute16BitAddresses(Vector<ulong> bases, Vector<ulong> indices);

  /// <summary>svuint32_t svadrw[_u32base]_[s32]index(svuint32_t bases, svint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #2]</summary>
  public static Vector<uint> Compute32BitAddresses(Vector<uint> bases, Vector<int> indices);

  /// <summary>svuint32_t svadrw[_u32base]_[u32]index(svuint32_t bases, svuint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #2]</summary>
  public static Vector<uint> Compute32BitAddresses(Vector<uint> bases, Vector<uint> indices);

  /// <summary>svuint64_t svadrw[_u64base]_[s64]index(svuint64_t bases, svint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> Compute32BitAddresses(Vector<ulong> bases, Vector<long> indices);

  /// <summary>svuint64_t svadrw[_u64base]_[u64]index(svuint64_t bases, svuint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> Compute32BitAddresses(Vector<ulong> bases, Vector<ulong> indices);

  /// <summary>svuint32_t svadrd[_u32base]_[s32]index(svuint32_t bases, svint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #3]</summary>
  public static Vector<uint> Compute64BitAddresses(Vector<uint> bases, Vector<int> indices);

  /// <summary>svuint32_t svadrd[_u32base]_[u32]index(svuint32_t bases, svuint32_t indices) ADR Zresult.S, [Zbases.S, Zindices.S, LSL #3]</summary>
  public static Vector<uint> Compute64BitAddresses(Vector<uint> bases, Vector<uint> indices);

  /// <summary>svuint64_t svadrd[_u64base]_[s64]index(svuint64_t bases, svint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> Compute64BitAddresses(Vector<ulong> bases, Vector<long> indices);

  /// <summary>svuint64_t svadrd[_u64base]_[u64]index(svuint64_t bases, svuint64_t indices) ADR Zresult.D, [Zbases.D, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> Compute64BitAddresses(Vector<ulong> bases, Vector<ulong> indices);

  /// <summary>svuint32_t svadrb[_u32base]_[s32]offset(svuint32_t bases, svint32_t offsets) ADR Zresult.S, [Zbases.S, Zoffsets.S]</summary>
  public static Vector<uint> Compute8BitAddresses(Vector<uint> bases, Vector<int> indices);

  /// <summary>svuint32_t svadrb[_u32base]_[u32]offset(svuint32_t bases, svuint32_t offsets) ADR Zresult.S, [Zbases.S, Zoffsets.S]</summary>
  public static Vector<uint> Compute8BitAddresses(Vector<uint> bases, Vector<uint> indices);

  /// <summary>svuint64_t svadrb[_u64base]_[s64]offset(svuint64_t bases, svint64_t offsets) ADR Zresult.D, [Zbases.D, Zoffsets.D]</summary>
  public static Vector<ulong> Compute8BitAddresses(Vector<ulong> bases, Vector<long> indices);

  /// <summary>svuint64_t svadrb[_u64base]_[u64]offset(svuint64_t bases, svuint64_t offsets) ADR Zresult.D, [Zbases.D, Zoffsets.D]</summary>
  public static Vector<ulong> Compute8BitAddresses(Vector<ulong> bases, Vector<ulong> indices);

  /// <summary>svuint8_t svclasta_u8 CLASTA Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<byte> ConditionalExtractAfterLastActiveElement(Vector<byte> mask, Vector<byte> defaultScalar, Vector<byte> data);

  /// <summary>uint8_t svclasta_n_u8 CLASTA Wtied, Pg, Wtied, Zdata.B</summary>
  public static byte ConditionalExtractAfterLastActiveElement(Vector<byte> mask, byte defaultValue, Vector<byte> data);

  /// <summary>svfloat64_t svclasta_f64 CLASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<double> ConditionalExtractAfterLastActiveElement(Vector<double> mask, Vector<double> defaultScalar, Vector<double> data);

  /// <summary>float64_t svclasta_n_f64 CLASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static double ConditionalExtractAfterLastActiveElement(Vector<double> mask, double defaultValue, Vector<double> data);

  /// <summary>svint16_t svclasta_s16 CLASTA Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<short> ConditionalExtractAfterLastActiveElement(Vector<short> mask, Vector<short> defaultScalar, Vector<short> data);

  /// <summary>int16_t svclasta_n_s16 CLASTA Wtied, Pg, Wtied, Zdata.H</summary>
  public static short ConditionalExtractAfterLastActiveElement(Vector<short> mask, short defaultValue, Vector<short> data);

  /// <summary>svint32_t svclasta_s32 CLASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<int> ConditionalExtractAfterLastActiveElement(Vector<int> mask, Vector<int> defaultScalar, Vector<int> data);

  /// <summary>int32_t svclasta_n_s32 CLASTA Wtied, Pg, Wtied, Zdata.S</summary>
  public static int ConditionalExtractAfterLastActiveElement(Vector<int> mask, int defaultValue, Vector<int> data);

  /// <summary>svint64_t svclasta_s64 CLASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<long> ConditionalExtractAfterLastActiveElement(Vector<long> mask, Vector<long> defaultScalar, Vector<long> data);

  /// <summary>int64_t svclasta_n_s64 CLASTA Xtied, Pg, Xtied, Zdata.D</summary>
  public static long ConditionalExtractAfterLastActiveElement(Vector<long> mask, long defaultValue, Vector<long> data);

  /// <summary>svint8_t svclasta_s8 CLASTA Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<sbyte> ConditionalExtractAfterLastActiveElement(Vector<sbyte> mask, Vector<sbyte> defaultScalar, Vector<sbyte> data);

  /// <summary>int8_t svclasta_n_s8 CLASTA Wtied, Pg, Wtied, Zdata.B</summary>
  public static sbyte ConditionalExtractAfterLastActiveElement(Vector<sbyte> mask, sbyte defaultValue, Vector<sbyte> data);

  /// <summary>svfloat32_t svclasta_f32 CLASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<float> ConditionalExtractAfterLastActiveElement(Vector<float> mask, Vector<float> defaultScalar, Vector<float> data);

  /// <summary>float32_t svclasta_n_f32 CLASTA Stied, Pg, Stied, Zdata.S</summary>
  public static float ConditionalExtractAfterLastActiveElement(Vector<float> mask, float defaultValue, Vector<float> data);

  /// <summary>svuint16_t svclasta_u16 CLASTA Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<ushort> ConditionalExtractAfterLastActiveElement(Vector<ushort> mask, Vector<ushort> defaultScalar, Vector<ushort> data);

  /// <summary>uint16_t svclasta_n_u16 CLASTA Wtied, Pg, Wtied, Zdata.H</summary>
  public static ushort ConditionalExtractAfterLastActiveElement(Vector<ushort> mask, ushort defaultValue, Vector<ushort> data);

  /// <summary>svuint32_t svclasta_u32 CLASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<uint> ConditionalExtractAfterLastActiveElement(Vector<uint> mask, Vector<uint> defaultScalar, Vector<uint> data);

  /// <summary>uint32_t svclasta_n_u32 CLASTA Wtied, Pg, Wtied, Zdata.S</summary>
  public static uint ConditionalExtractAfterLastActiveElement(Vector<uint> mask, uint defaultValue, Vector<uint> data);

  /// <summary>svuint64_t svclasta_u64 CLASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<ulong> ConditionalExtractAfterLastActiveElement(Vector<ulong> mask, Vector<ulong> defaultScalar, Vector<ulong> data);

  /// <summary>uint64_t svclasta_n_u64 CLASTA Xtied, Pg, Xtied, Zdata.D</summary>
  public static ulong ConditionalExtractAfterLastActiveElement(Vector<ulong> mask, ulong defaultValue, Vector<ulong> data);

  /// <summary>svuint8_t svclasta_u8 CLASTA Ztied.B, Pg, Ztied.B, Zdata.B</summary>
  public static Vector<byte> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<byte> mask, Vector<byte> defaultValues, Vector<byte> data);

  /// <summary>svfloat64_t svclasta_f64 CLASTA Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<double> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<double> mask, Vector<double> defaultValues, Vector<double> data);

  /// <summary>svint16_t svclasta_s16 CLASTA Ztied.H, Pg, Ztied.H, Zdata.H</summary>
  public static Vector<short> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<short> mask, Vector<short> defaultValues, Vector<short> data);

  /// <summary>svint32_t svclasta_s32 CLASTA Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<int> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<int> mask, Vector<int> defaultValues, Vector<int> data);

  /// <summary>svint64_t svclasta_s64 CLASTA Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<long> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<long> mask, Vector<long> defaultValues, Vector<long> data);

  /// <summary>svint8_t svclasta_s8 CLASTA Ztied.B, Pg, Ztied.B, Zdata.B</summary>
  public static Vector<sbyte> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<sbyte> mask, Vector<sbyte> defaultValues, Vector<sbyte> data);

  /// <summary>svfloat32_t svclasta_f32 CLASTA Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<float> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<float> mask, Vector<float> defaultValues, Vector<float> data);

  /// <summary>svuint16_t svclasta_u16 CLASTA Ztied.H, Pg, Ztied.H, Zdata.H</summary>
  public static Vector<ushort> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<ushort> mask, Vector<ushort> defaultValues, Vector<ushort> data);

  /// <summary>svuint32_t svclasta_u32 CLASTA Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<uint> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<uint> mask, Vector<uint> defaultValues, Vector<uint> data);

  /// <summary>svuint64_t svclasta_u64 CLASTA Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<ulong> ConditionalExtractAfterLastActiveElementAndReplicate(Vector<ulong> mask, Vector<ulong> defaultValues, Vector<ulong> data);

  /// <summary>svuint8_t svclastb_u8 CLASTB Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<byte> ConditionalExtractLastActiveElement(Vector<byte> mask, Vector<byte> defaultScalar, Vector<byte> data);

  /// <summary>uint8_t svclastb_n_u8 CLASTB Wtied, Pg, Wtied, Zdata.B</summary>
  public static byte ConditionalExtractLastActiveElement(Vector<byte> mask, byte defaultValue, Vector<byte> data);

  /// <summary>svfloat64_t svclastb_f64 CLASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<double> ConditionalExtractLastActiveElement(Vector<double> mask, Vector<double> defaultScalar, Vector<double> data);

  /// <summary>float64_t svclastb_n_f64 CLASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static double ConditionalExtractLastActiveElement(Vector<double> mask, double defaultValue, Vector<double> data);

  /// <summary>svint16_t svclastb_s16 CLASTB Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<short> ConditionalExtractLastActiveElement(Vector<short> mask, Vector<short> defaultScalar, Vector<short> data);

  /// <summary>int16_t svclastb_n_s16 CLASTB Wtied, Pg, Wtied, Zdata.H</summary>
  public static short ConditionalExtractLastActiveElement(Vector<short> mask, short defaultValue, Vector<short> data);

  /// <summary>svint32_t svclastb_s32 CLASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<int> ConditionalExtractLastActiveElement(Vector<int> mask, Vector<int> defaultScalar, Vector<int> data);

  /// <summary>int32_t svclastb_n_s32 CLASTB Wtied, Pg, Wtied, Zdata.S</summary>
  public static int ConditionalExtractLastActiveElement(Vector<int> mask, int defaultValue, Vector<int> data);

  /// <summary>svint64_t svclastb_s64 CLASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<long> ConditionalExtractLastActiveElement(Vector<long> mask, Vector<long> defaultScalar, Vector<long> data);

  /// <summary>int64_t svclastb_n_s64 CLASTB Xtied, Pg, Xtied, Zdata.D</summary>
  public static long ConditionalExtractLastActiveElement(Vector<long> mask, long defaultValue, Vector<long> data);

  /// <summary>svint8_t svclastb_s8 CLASTB Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<sbyte> ConditionalExtractLastActiveElement(Vector<sbyte> mask, Vector<sbyte> defaultScalar, Vector<sbyte> data);

  /// <summary>int8_t svclastb_n_s8 CLASTB Wtied, Pg, Wtied, Zdata.B</summary>
  public static sbyte ConditionalExtractLastActiveElement(Vector<sbyte> mask, sbyte defaultValue, Vector<sbyte> data);

  /// <summary>svfloat32_t svclastb_f32 CLASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<float> ConditionalExtractLastActiveElement(Vector<float> mask, Vector<float> defaultScalar, Vector<float> data);

  /// <summary>float32_t svclastb_n_f32 CLASTB Stied, Pg, Stied, Zdata.S</summary>
  public static float ConditionalExtractLastActiveElement(Vector<float> mask, float defaultValue, Vector<float> data);

  /// <summary>svuint16_t svclastb_u16 CLASTB Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<ushort> ConditionalExtractLastActiveElement(Vector<ushort> mask, Vector<ushort> defaultScalar, Vector<ushort> data);

  /// <summary>uint16_t svclastb_n_u16 CLASTB Wtied, Pg, Wtied, Zdata.H</summary>
  public static ushort ConditionalExtractLastActiveElement(Vector<ushort> mask, ushort defaultValue, Vector<ushort> data);

  /// <summary>svuint32_t svclastb_u32 CLASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<uint> ConditionalExtractLastActiveElement(Vector<uint> mask, Vector<uint> defaultScalar, Vector<uint> data);

  /// <summary>uint32_t svclastb_n_u32 CLASTB Wtied, Pg, Wtied, Zdata.S</summary>
  public static uint ConditionalExtractLastActiveElement(Vector<uint> mask, uint defaultValue, Vector<uint> data);

  /// <summary>svuint64_t svclastb_u64 CLASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<ulong> ConditionalExtractLastActiveElement(Vector<ulong> mask, Vector<ulong> defaultScalar, Vector<ulong> data);

  /// <summary>uint64_t svclastb_n_u64 CLASTB Xtied, Pg, Xtied, Zdata.D</summary>
  public static ulong ConditionalExtractLastActiveElement(Vector<ulong> mask, ulong defaultValue, Vector<ulong> data);

  /// <summary>svuint8_t svclastb_u8 CLASTB Ztied.B, Pg, Ztied.B, Zdata.B</summary>
  public static Vector<byte> ConditionalExtractLastActiveElementAndReplicate(Vector<byte> mask, Vector<byte> defaultValues, Vector<byte> data);

  /// <summary>svfloat64_t svclastb_f64 CLASTB Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<double> ConditionalExtractLastActiveElementAndReplicate(Vector<double> mask, Vector<double> defaultValues, Vector<double> data);

  /// <summary>svint16_t svclastb_s16 CLASTB Ztied.H, Pg, Ztied.H, Zdata.H</summary>
  public static Vector<short> ConditionalExtractLastActiveElementAndReplicate(Vector<short> mask, Vector<short> defaultValues, Vector<short> data);

  /// <summary>svint32_t svclastb_s32 CLASTB Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<int> ConditionalExtractLastActiveElementAndReplicate(Vector<int> mask, Vector<int> defaultValues, Vector<int> data);

  /// <summary>svint64_t svclastb_s64 CLASTB Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<long> ConditionalExtractLastActiveElementAndReplicate(Vector<long> mask, Vector<long> defaultValues, Vector<long> data);

  /// <summary>svint8_t svclastb_s8 CLASTB Ztied.B, Pg, Ztied.B, Zdata.B</summary>
  public static Vector<sbyte> ConditionalExtractLastActiveElementAndReplicate(Vector<sbyte> mask, Vector<sbyte> defaultValues, Vector<sbyte> data);

  /// <summary>svfloat32_t svclastb_f32 CLASTB Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<float> ConditionalExtractLastActiveElementAndReplicate(Vector<float> mask, Vector<float> defaultValues, Vector<float> data);

  /// <summary>svuint16_t svclastb_u16 CLASTB Ztied.H, Pg, Ztied.H, Zdata.H</summary>
  public static Vector<ushort> ConditionalExtractLastActiveElementAndReplicate(Vector<ushort> mask, Vector<ushort> defaultValues, Vector<ushort> data);

  /// <summary>svuint32_t svclastb_u32 CLASTB Ztied.S, Pg, Ztied.S, Zdata.S</summary>
  public static Vector<uint> ConditionalExtractLastActiveElementAndReplicate(Vector<uint> mask, Vector<uint> defaultValues, Vector<uint> data);

  /// <summary>svuint64_t svclastb_u64 CLASTB Ztied.D, Pg, Ztied.D, Zdata.D</summary>
  public static Vector<ulong> ConditionalExtractLastActiveElementAndReplicate(Vector<ulong> mask, Vector<ulong> defaultValues, Vector<ulong> data);

  /// <summary>svuint8_t svsel_u8 svbool_t svsel_b SEL Zresult.B, Pg, Zop1.B, Zop2.B</summary>
  public static Vector<byte> ConditionalSelect(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svsel_f64 SEL Zresult.D, Pg, Zop1.D, Zop2.D</summary>
  public static Vector<double> ConditionalSelect(Vector<double> mask, Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svsel_s16 svbool_t svsel_b SEL Zresult.H, Pg, Zop1.H, Zop2.H</summary>
  public static Vector<short> ConditionalSelect(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svsel_s32 svbool_t svsel_b SEL Zresult.S, Pg, Zop1.S, Zop2.S</summary>
  public static Vector<int> ConditionalSelect(Vector<int> mask, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svsel_s64 svbool_t svsel_b SEL Zresult.D, Pg, Zop1.D, Zop2.D</summary>
  public static Vector<long> ConditionalSelect(Vector<long> mask, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svsel_s8 svbool_t svsel_b SEL Zresult.B, Pg, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> ConditionalSelect(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svsel_f32 SEL Zresult.S, Pg, Zop1.S, Zop2.S</summary>
  public static Vector<float> ConditionalSelect(Vector<float> mask, Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svsel_u16 svbool_t svsel_b SEL Zresult.H, Pg, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> ConditionalSelect(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svsel_u32 svbool_t svsel_b SEL Zresult.S, Pg, Zop1.S, Zop2.S</summary>
  public static Vector<uint> ConditionalSelect(Vector<uint> mask, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svsel_u64 svbool_t svsel_b SEL Zresult.D, Pg, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> ConditionalSelect(Vector<ulong> mask, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svcvt_f64[_s32]_m(svfloat64_t inactive, svbool_t pg, svint32_t op) svfloat64_t svcvt_f64[_s32]_x(svbool_t pg, svint32_t op) svfloat64_t svcvt_f64[_s32]_z(svbool_t pg, svint32_t op) SCVTF Zresult.D, Pg/M, Zop.S</summary>
  public static Vector<double> ConvertToDouble(Vector<int> value);

  /// <summary>svfloat64_t svcvt_f64[_s64]_m(svfloat64_t inactive, svbool_t pg, svint64_t op) svfloat64_t svcvt_f64[_s64]_x(svbool_t pg, svint64_t op) svfloat64_t svcvt_f64[_s64]_z(svbool_t pg, svint64_t op) SCVTF Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> ConvertToDouble(Vector<long> value);

  /// <summary>svfloat64_t svcvt_f64[_f32]_m(svfloat64_t inactive, svbool_t pg, svfloat32_t op) svfloat64_t svcvt_f64[_f32]_x(svbool_t pg, svfloat32_t op) svfloat64_t svcvt_f64[_f32]_z(svbool_t pg, svfloat32_t op) FCVT Zresult.D, Pg/M, Zop.S</summary>
  public static Vector<double> ConvertToDouble(Vector<float> value);

  /// <summary>svfloat64_t svcvt_f64[_u32]_m(svfloat64_t inactive, svbool_t pg, svuint32_t op) svfloat64_t svcvt_f64[_u32]_x(svbool_t pg, svuint32_t op) svfloat64_t svcvt_f64[_u32]_z(svbool_t pg, svuint32_t op) UCVTF Zresult.D, Pg/M, Zop.S</summary>
  public static Vector<double> ConvertToDouble(Vector<uint> value);

  /// <summary>svfloat64_t svcvt_f64[_u64]_m(svfloat64_t inactive, svbool_t pg, svuint64_t op) svfloat64_t svcvt_f64[_u64]_x(svbool_t pg, svuint64_t op) svfloat64_t svcvt_f64[_u64]_z(svbool_t pg, svuint64_t op) UCVTF Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> ConvertToDouble(Vector<ulong> value);

  /// <summary>svint32_t svcvt_s32[_f64]_m(svint32_t inactive, svbool_t pg, svfloat64_t op) svint32_t svcvt_s32[_f64]_x(svbool_t pg, svfloat64_t op) svint32_t svcvt_s32[_f64]_z(svbool_t pg, svfloat64_t op) FCVTZS Zresult.S, Pg/M, Zop.D</summary>
  public static Vector<int> ConvertToInt32(Vector<double> value);

  /// <summary>svint32_t svcvt_s32[_f32]_m(svint32_t inactive, svbool_t pg, svfloat32_t op) svint32_t svcvt_s32[_f32]_x(svbool_t pg, svfloat32_t op) svint32_t svcvt_s32[_f32]_z(svbool_t pg, svfloat32_t op) FCVTZS Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> ConvertToInt32(Vector<float> value);

  /// <summary>svint64_t svcvt_s64[_f64]_m(svint64_t inactive, svbool_t pg, svfloat64_t op) svint64_t svcvt_s64[_f64]_x(svbool_t pg, svfloat64_t op) svint64_t svcvt_s64[_f64]_z(svbool_t pg, svfloat64_t op) FCVTZS Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> ConvertToInt64(Vector<double> value);

  /// <summary>svint64_t svcvt_s64[_f32]_m(svint64_t inactive, svbool_t pg, svfloat32_t op) svint64_t svcvt_s64[_f32]_x(svbool_t pg, svfloat32_t op) svint64_t svcvt_s64[_f32]_z(svbool_t pg, svfloat32_t op) FCVTZS Zresult.D, Pg/M, Zop.S</summary>
  public static Vector<long> ConvertToInt64(Vector<float> value);

  /// <summary>svfloat32_t svcvt_f32[_f64]_m(svfloat32_t inactive, svbool_t pg, svfloat64_t op) svfloat32_t svcvt_f32[_f64]_x(svbool_t pg, svfloat64_t op) svfloat32_t svcvt_f32[_f64]_z(svbool_t pg, svfloat64_t op) FCVT Zresult.S, Pg/M, Zop.D</summary>
  public static Vector<float> ConvertToSingle(Vector<double> value);

  /// <summary>svfloat32_t svcvt_f32[_s32]_m(svfloat32_t inactive, svbool_t pg, svint32_t op) svfloat32_t svcvt_f32[_s32]_x(svbool_t pg, svint32_t op) svfloat32_t svcvt_f32[_s32]_z(svbool_t pg, svint32_t op) SCVTF Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> ConvertToSingle(Vector<int> value);

  /// <summary>svfloat32_t svcvt_f32[_s64]_m(svfloat32_t inactive, svbool_t pg, svint64_t op) svfloat32_t svcvt_f32[_s64]_x(svbool_t pg, svint64_t op) svfloat32_t svcvt_f32[_s64]_z(svbool_t pg, svint64_t op) SCVTF Zresult.S, Pg/M, Zop.D</summary>
  public static Vector<float> ConvertToSingle(Vector<long> value);

  /// <summary>svfloat32_t svcvt_f32[_u32]_m(svfloat32_t inactive, svbool_t pg, svuint32_t op) svfloat32_t svcvt_f32[_u32]_x(svbool_t pg, svuint32_t op) svfloat32_t svcvt_f32[_u32]_z(svbool_t pg, svuint32_t op) UCVTF Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> ConvertToSingle(Vector<uint> value);

  /// <summary>svfloat32_t svcvt_f32[_u64]_m(svfloat32_t inactive, svbool_t pg, svuint64_t op) svfloat32_t svcvt_f32[_u64]_x(svbool_t pg, svuint64_t op) svfloat32_t svcvt_f32[_u64]_z(svbool_t pg, svuint64_t op) UCVTF Zresult.S, Pg/M, Zop.D</summary>
  public static Vector<float> ConvertToSingle(Vector<ulong> value);

  /// <summary>svuint32_t svcvt_u32[_f64]_m(svuint32_t inactive, svbool_t pg, svfloat64_t op) svuint32_t svcvt_u32[_f64]_x(svbool_t pg, svfloat64_t op) svuint32_t svcvt_u32[_f64]_z(svbool_t pg, svfloat64_t op) FCVTZU Zresult.S, Pg/M, Zop.D</summary>
  public static Vector<uint> ConvertToUInt32(Vector<double> value);

  /// <summary>svuint32_t svcvt_u32[_f32]_m(svuint32_t inactive, svbool_t pg, svfloat32_t op) svuint32_t svcvt_u32[_f32]_x(svbool_t pg, svfloat32_t op) svuint32_t svcvt_u32[_f32]_z(svbool_t pg, svfloat32_t op) FCVTZU Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ConvertToUInt32(Vector<float> value);

  /// <summary>svuint64_t svcvt_u64[_f64]_m(svuint64_t inactive, svbool_t pg, svfloat64_t op) svuint64_t svcvt_u64[_f64]_x(svbool_t pg, svfloat64_t op) svuint64_t svcvt_u64[_f64]_z(svbool_t pg, svfloat64_t op) FCVTZU Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ConvertToUInt64(Vector<double> value);

  /// <summary>svuint64_t svcvt_u64[_f32]_m(svuint64_t inactive, svbool_t pg, svfloat32_t op) svuint64_t svcvt_u64[_f32]_x(svbool_t pg, svfloat32_t op) svuint64_t svcvt_u64[_f32]_z(svbool_t pg, svfloat32_t op) FCVTZU Zresult.D, Pg/M, Zop.S</summary>
  public static Vector<ulong> ConvertToUInt64(Vector<float> value);

  /// <summary>uint64_t svcnth_pat(enum svpattern pattern) CNTH Xresult, pattern</summary>
  public static ulong Count16BitElements(SveMaskPattern pattern = 31);

  /// <summary>uint64_t svcntw_pat(enum svpattern pattern) CNTW Xresult, pattern</summary>
  public static ulong Count32BitElements(SveMaskPattern pattern = 31);

  /// <summary>uint64_t svcntd_pat(enum svpattern pattern) CNTD Xresult, pattern</summary>
  public static ulong Count64BitElements(SveMaskPattern pattern = 31);

  /// <summary>uint64_t svcntb_pat(enum svpattern pattern) CNTB Xresult, pattern</summary>
  public static ulong Count8BitElements(SveMaskPattern pattern = 31);

  /// <summary>Call `Sve.CreateBreakAfterMask(totalMask, fromMask)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateBreakAfterMask(Vector<double> totalMask, Vector<double> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<byte> CreateBreakAfterMask(Vector<byte> totalMask, Vector<byte> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<short> CreateBreakAfterMask(Vector<short> totalMask, Vector<short> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<int> CreateBreakAfterMask(Vector<int> totalMask, Vector<int> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<long> CreateBreakAfterMask(Vector<long> totalMask, Vector<long> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<sbyte> CreateBreakAfterMask(Vector<sbyte> totalMask, Vector<sbyte> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<ushort> CreateBreakAfterMask(Vector<ushort> totalMask, Vector<ushort> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<uint> CreateBreakAfterMask(Vector<uint> totalMask, Vector<uint> fromMask);

  /// <summary>svbool_t svbrka[_b]_z(svbool_t pg, svbool_t op) BRKA Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<ulong> CreateBreakAfterMask(Vector<ulong> totalMask, Vector<ulong> fromMask);

  /// <summary>Call `Sve.CreateBreakAfterMask(totalMask, fromMask)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateBreakAfterMask(Vector<float> totalMask, Vector<float> fromMask);

  /// <summary>Call `Sve.CreateBreakAfterPropagateMask(mask, left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateBreakAfterPropagateMask(Vector<double> mask, Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<byte> CreateBreakAfterPropagateMask(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<short> CreateBreakAfterPropagateMask(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<int> CreateBreakAfterPropagateMask(Vector<int> mask, Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<long> CreateBreakAfterPropagateMask(Vector<long> mask, Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<sbyte> CreateBreakAfterPropagateMask(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ushort> CreateBreakAfterPropagateMask(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<uint> CreateBreakAfterPropagateMask(Vector<uint> mask, Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svbrkpa[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPA Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ulong> CreateBreakAfterPropagateMask(Vector<ulong> mask, Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve.CreateBreakAfterPropagateMask(mask, left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateBreakAfterPropagateMask(Vector<float> mask, Vector<float> left, Vector<float> right);

  /// <summary>Call `Sve.CreateBreakBeforeMask(totalMask, fromMask)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateBreakBeforeMask(Vector<double> totalMask, Vector<double> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<byte> CreateBreakBeforeMask(Vector<byte> totalMask, Vector<byte> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<short> CreateBreakBeforeMask(Vector<short> totalMask, Vector<short> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<int> CreateBreakBeforeMask(Vector<int> totalMask, Vector<int> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<long> CreateBreakBeforeMask(Vector<long> totalMask, Vector<long> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<sbyte> CreateBreakBeforeMask(Vector<sbyte> totalMask, Vector<sbyte> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<ushort> CreateBreakBeforeMask(Vector<ushort> totalMask, Vector<ushort> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<uint> CreateBreakBeforeMask(Vector<uint> totalMask, Vector<uint> fromMask);

  /// <summary>svbool_t svbrkb[_b]_z(svbool_t pg, svbool_t op) BRKB Presult.B, Pg/Z, Pop.B</summary>
  public static Vector<ulong> CreateBreakBeforeMask(Vector<ulong> totalMask, Vector<ulong> fromMask);

  /// <summary>Call `Sve.CreateBreakBeforeMask(totalMask, fromMask)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateBreakBeforeMask(Vector<float> totalMask, Vector<float> fromMask);

  /// <summary>Call `Sve.CreateBreakBeforePropagateMask(mask, left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateBreakBeforePropagateMask(Vector<double> mask, Vector<double> left, Vector<double> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<byte> CreateBreakBeforePropagateMask(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<short> CreateBreakBeforePropagateMask(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<int> CreateBreakBeforePropagateMask(Vector<int> mask, Vector<int> left, Vector<int> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<long> CreateBreakBeforePropagateMask(Vector<long> mask, Vector<long> left, Vector<long> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<sbyte> CreateBreakBeforePropagateMask(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ushort> CreateBreakBeforePropagateMask(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<uint> CreateBreakBeforePropagateMask(Vector<uint> mask, Vector<uint> left, Vector<uint> right);

  /// <summary>svbool_t svbrkpb[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKPB Presult.B, Pg/Z, Pop1.B, Pop2.B</summary>
  public static Vector<ulong> CreateBreakBeforePropagateMask(Vector<ulong> mask, Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve.CreateBreakBeforePropagateMask(mask, left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateBreakBeforePropagateMask(Vector<float> mask, Vector<float> left, Vector<float> right);

  /// <summary>Call `Sve.CreateBreakPropagateMask(totalMask, fromMask)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateBreakPropagateMask(Vector<double> totalMask, Vector<double> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<byte> CreateBreakPropagateMask(Vector<byte> totalMask, Vector<byte> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<short> CreateBreakPropagateMask(Vector<short> totalMask, Vector<short> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<int> CreateBreakPropagateMask(Vector<int> totalMask, Vector<int> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<long> CreateBreakPropagateMask(Vector<long> totalMask, Vector<long> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<sbyte> CreateBreakPropagateMask(Vector<sbyte> totalMask, Vector<sbyte> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<ushort> CreateBreakPropagateMask(Vector<ushort> totalMask, Vector<ushort> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<uint> CreateBreakPropagateMask(Vector<uint> totalMask, Vector<uint> fromMask);

  /// <summary>svbool_t svbrkn[_b]_z(svbool_t pg, svbool_t op1, svbool_t op2) BRKN Ptied2.B, Pg/Z, Pop1.B, Ptied2.B</summary>
  public static Vector<ulong> CreateBreakPropagateMask(Vector<ulong> totalMask, Vector<ulong> fromMask);

  /// <summary>Call `Sve.CreateBreakPropagateMask(totalMask, fromMask)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateBreakPropagateMask(Vector<float> totalMask, Vector<float> fromMask);

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<byte> CreateFalseMaskByte();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<double> CreateFalseMaskDouble();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<short> CreateFalseMaskInt16();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<int> CreateFalseMaskInt32();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<long> CreateFalseMaskInt64();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<sbyte> CreateFalseMaskSByte();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<float> CreateFalseMaskSingle();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<ushort> CreateFalseMaskUInt16();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<uint> CreateFalseMaskUInt32();

  /// <summary>svbool_t svpfalse`_b` PFALSE Presult.B</summary>
  public static Vector<ulong> CreateFalseMaskUInt64();

  /// <summary>Call `Sve.CreateMaskForFirstActiveElement(totalMask, fromMask)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateMaskForFirstActiveElement(Vector<double> totalMask, Vector<double> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<byte> CreateMaskForFirstActiveElement(Vector<byte> totalMask, Vector<byte> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<short> CreateMaskForFirstActiveElement(Vector<short> totalMask, Vector<short> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<int> CreateMaskForFirstActiveElement(Vector<int> totalMask, Vector<int> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<long> CreateMaskForFirstActiveElement(Vector<long> totalMask, Vector<long> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<sbyte> CreateMaskForFirstActiveElement(Vector<sbyte> totalMask, Vector<sbyte> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<ushort> CreateMaskForFirstActiveElement(Vector<ushort> totalMask, Vector<ushort> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<uint> CreateMaskForFirstActiveElement(Vector<uint> totalMask, Vector<uint> fromMask);

  /// <summary>svbool_t svpfirst_b PFIRST Ptied.B, Pg, Ptied.B</summary>
  public static Vector<ulong> CreateMaskForFirstActiveElement(Vector<ulong> totalMask, Vector<ulong> fromMask);

  /// <summary>Call `Sve.CreateMaskForFirstActiveElement(totalMask, fromMask)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateMaskForFirstActiveElement(Vector<float> totalMask, Vector<float> fromMask);

  /// <summary>svbool_t svpnext_b8(svbool_t pg, svbool_t op) PNEXT Ptied.B, Pg, Ptied.B</summary>
  public static Vector<byte> CreateMaskForNextActiveElement(Vector<byte> totalMask, Vector<byte> fromMask);

  /// <summary>svbool_t svpnext_b16(svbool_t pg, svbool_t op) PNEXT Ptied.H, Pg, Ptied.H</summary>
  public static Vector<ushort> CreateMaskForNextActiveElement(Vector<ushort> totalMask, Vector<ushort> fromMask);

  /// <summary>svbool_t svpnext_b32(svbool_t pg, svbool_t op) PNEXT Ptied.S, Pg, Ptied.S</summary>
  public static Vector<uint> CreateMaskForNextActiveElement(Vector<uint> totalMask, Vector<uint> fromMask);

  /// <summary>svbool_t svpnext_b64(svbool_t pg, svbool_t op) PNEXT Ptied.D, Pg, Ptied.D</summary>
  public static Vector<ulong> CreateMaskForNextActiveElement(Vector<ulong> totalMask, Vector<ulong> fromMask);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<byte> CreateTrueMaskByte(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<double> CreateTrueMaskDouble(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<short> CreateTrueMaskInt16(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<int> CreateTrueMaskInt32(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<long> CreateTrueMaskInt64(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<sbyte> CreateTrueMaskSByte(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b8(enum svpattern pattern) PTRUE Presult.B, pattern</summary>
  public static Vector<float> CreateTrueMaskSingle(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b16(enum svpattern pattern) PTRUE Presult.H, pattern</summary>
  public static Vector<ushort> CreateTrueMaskUInt16(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b32(enum svpattern pattern) PTRUE Presult.S, pattern</summary>
  public static Vector<uint> CreateTrueMaskUInt32(SveMaskPattern pattern = 31);

  /// <summary>svbool_t svptrue_pat_b64(enum svpattern pattern) PTRUE Presult.D, pattern</summary>
  public static Vector<ulong> CreateTrueMaskUInt64(SveMaskPattern pattern = 31);

  /// <summary>Call `Sve.CreateWhileLessThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanMaskByte(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanMaskByte(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanMaskByte(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanMaskByte(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanMaskDouble(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanMaskDouble(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanMaskDouble(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanMaskDouble(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanMaskInt16(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanMaskInt16(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanMaskInt16(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanMaskInt16(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanMaskInt32(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanMaskInt32(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanMaskInt32(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanMaskInt32(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanMaskInt64(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanMaskInt64(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanMaskInt64(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanMaskInt64(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanMaskSByte(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanMaskSByte(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanMaskSByte(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanMaskSByte(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanMaskSingle(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanMaskSingle(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanMaskSingle(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanMaskSingle(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanMaskUInt16(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanMaskUInt16(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanMaskUInt16(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanMaskUInt16(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanMaskUInt32(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanMaskUInt32(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanMaskUInt32(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanMaskUInt32(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanMaskUInt64(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanMaskUInt64(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanMaskUInt64(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanMaskUInt64(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanOrEqualMaskByte(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanOrEqualMaskByte(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanOrEqualMaskByte(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskByte(left, right)` to obtain a `Vector&lt;byte&gt;` value.</summary>
  public static Vector<byte> CreateWhileLessThanOrEqualMaskByte(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanOrEqualMaskDouble(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanOrEqualMaskDouble(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanOrEqualMaskDouble(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskDouble(left, right)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> CreateWhileLessThanOrEqualMaskDouble(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanOrEqualMaskInt16(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanOrEqualMaskInt16(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanOrEqualMaskInt16(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt16(left, right)` to obtain a `Vector&lt;short&gt;` value.</summary>
  public static Vector<short> CreateWhileLessThanOrEqualMaskInt16(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanOrEqualMaskInt32(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanOrEqualMaskInt32(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanOrEqualMaskInt32(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt32(left, right)` to obtain a `Vector&lt;int&gt;` value.</summary>
  public static Vector<int> CreateWhileLessThanOrEqualMaskInt32(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanOrEqualMaskInt64(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanOrEqualMaskInt64(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanOrEqualMaskInt64(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskInt64(left, right)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> CreateWhileLessThanOrEqualMaskInt64(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanOrEqualMaskSByte(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanOrEqualMaskSByte(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanOrEqualMaskSByte(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSByte(left, right)` to obtain a `Vector&lt;sbyte&gt;` value.</summary>
  public static Vector<sbyte> CreateWhileLessThanOrEqualMaskSByte(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanOrEqualMaskSingle(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanOrEqualMaskSingle(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanOrEqualMaskSingle(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskSingle(left, right)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> CreateWhileLessThanOrEqualMaskSingle(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanOrEqualMaskUInt16(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanOrEqualMaskUInt16(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanOrEqualMaskUInt16(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt16(left, right)` to obtain a `Vector&lt;ushort&gt;` value.</summary>
  public static Vector<ushort> CreateWhileLessThanOrEqualMaskUInt16(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanOrEqualMaskUInt32(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanOrEqualMaskUInt32(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanOrEqualMaskUInt32(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt32(left, right)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> CreateWhileLessThanOrEqualMaskUInt32(ulong left, ulong right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanOrEqualMaskUInt64(int left, int right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanOrEqualMaskUInt64(long left, long right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanOrEqualMaskUInt64(uint left, uint right);

  /// <summary>Call `Sve.CreateWhileLessThanOrEqualMaskUInt64(left, right)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> CreateWhileLessThanOrEqualMaskUInt64(ulong left, ulong right);

  /// <summary>svfloat64_t svdiv[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svdiv[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svdiv[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FDIV Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> Divide(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svdiv[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svdiv[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svdiv[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FDIV Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> Divide(Vector<float> left, Vector<float> right);

  /// <summary>svint32_t svdot_s32 SDOT Ztied1.S, Zop2.B, Zop3.B</summary>
  public static Vector<int> DotProduct(Vector<int> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svint64_t svdot_s64 SDOT Ztied1.D, Zop2.H, Zop3.H</summary>
  public static Vector<long> DotProduct(Vector<long> addend, Vector<short> left, Vector<short> right);

  /// <summary>svuint32_t svdot_u32 UDOT Ztied1.S, Zop2.B, Zop3.B</summary>
  public static Vector<uint> DotProduct(Vector<uint> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svuint64_t svdot_u64 UDOT Ztied1.D, Zop2.H, Zop3.H</summary>
  public static Vector<ulong> DotProduct(Vector<ulong> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svint32_t svdot_lane_s32 SDOT Ztied1.S, Zop2.B, Zop3.B[imm_index]</summary>
  public static Vector<int> DotProductBySelectedScalar(Vector<int> addend, Vector<sbyte> left, Vector<sbyte> right, byte rightIndex);

  /// <summary>svint64_t svdot_lane_s64 SDOT Ztied1.D, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<long> DotProductBySelectedScalar(Vector<long> addend, Vector<short> left, Vector<short> right, byte rightIndex);

  /// <summary>svuint32_t svdot_lane_u32 UDOT Ztied1.S, Zop2.B, Zop3.B[imm_index]</summary>
  public static Vector<uint> DotProductBySelectedScalar(Vector<uint> addend, Vector<byte> left, Vector<byte> right, byte rightIndex);

  /// <summary>svuint64_t svdot_lane_u64 UDOT Ztied1.D, Zop2.H, Zop3.H[imm_index]</summary>
  public static Vector<ulong> DotProductBySelectedScalar(Vector<ulong> addend, Vector<ushort> left, Vector<ushort> right, byte rightIndex);

  /// <summary>svuint8_t svdup_lane_u8 DUP Zresult.B, Zdata.B[index]</summary>
  public static Vector<byte> DuplicateSelectedScalarToVector(Vector<byte> data, byte index);

  /// <summary>svfloat64_t svdup_lane_f64 DUP Zresult.D, Zdata.D[index]</summary>
  public static Vector<double> DuplicateSelectedScalarToVector(Vector<double> data, byte index);

  /// <summary>svint16_t svdup_lane_s16 DUP Zresult.H, Zdata.H[index]</summary>
  public static Vector<short> DuplicateSelectedScalarToVector(Vector<short> data, byte index);

  /// <summary>svint32_t svdup_lane_s32 DUP Zresult.S, Zdata.S[index]</summary>
  public static Vector<int> DuplicateSelectedScalarToVector(Vector<int> data, byte index);

  /// <summary>svint64_t svdup_lane_s64 DUP Zresult.D, Zdata.D[index]</summary>
  public static Vector<long> DuplicateSelectedScalarToVector(Vector<long> data, byte index);

  /// <summary>svint8_t svdup_lane_s8 DUP Zresult.B, Zdata.B[index]</summary>
  public static Vector<sbyte> DuplicateSelectedScalarToVector(Vector<sbyte> data, byte index);

  /// <summary>svfloat32_t svdup_lane_f32 DUP Zresult.S, Zdata.S[index]</summary>
  public static Vector<float> DuplicateSelectedScalarToVector(Vector<float> data, byte index);

  /// <summary>svuint16_t svdup_lane_u16 DUP Zresult.H, Zdata.H[index]</summary>
  public static Vector<ushort> DuplicateSelectedScalarToVector(Vector<ushort> data, byte index);

  /// <summary>svuint32_t svdup_lane_u32 DUP Zresult.S, Zdata.S[index]</summary>
  public static Vector<uint> DuplicateSelectedScalarToVector(Vector<uint> data, byte index);

  /// <summary>svuint64_t svdup_lane_u64 DUP Zresult.D, Zdata.D[index]</summary>
  public static Vector<ulong> DuplicateSelectedScalarToVector(Vector<ulong> data, byte index);

  /// <summary>svuint8_t svlasta_u8 LASTA Btied, Pg, Zdata.B</summary>
  public static Vector<byte> ExtractAfterLastActiveElement(Vector<byte> mask, Vector<byte> data);

  /// <summary>uint8_t svlasta_n_u8 LASTA Wtied, Pg, Wtied, Zdata.B</summary>
  public static byte ExtractAfterLastActiveElementScalar(Vector<byte> mask, Vector<byte> data);

  /// <summary>svfloat64_t svlasta_f64 LASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<double> ExtractAfterLastActiveElement(Vector<double> mask, Vector<double> data);

  /// <summary>float64_t svlasta_n_f64 LASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static double ExtractAfterLastActiveElementScalar(Vector<double> mask, Vector<double> data);

  /// <summary>svint16_t svlasta_s16 LASTA Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<short> ExtractAfterLastActiveElement(Vector<short> mask, Vector<short> data);

  /// <summary>int16_t svlasta_n_s16 LASTA Wtied, Pg, Wtied, Zdata.H</summary>
  public static short ExtractAfterLastActiveElementScalar(Vector<short> mask, Vector<short> data);

  /// <summary>svint32_t svlasta_s32 LASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<int> ExtractAfterLastActiveElement(Vector<int> mask, Vector<int> data);

  /// <summary>int32_t svlasta_n_s32 LASTA Wtied, Pg, Wtied, Zdata.S</summary>
  public static int ExtractAfterLastActiveElementScalar(Vector<int> mask, Vector<int> data);

  /// <summary>svint64_t svlasta_s64 LASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<long> ExtractAfterLastActiveElement(Vector<long> mask, Vector<long> data);

  /// <summary>int64_t svlasta_n_s64 LASTA Xtied, Pg, Xtied, Zdata.D</summary>
  public static long ExtractAfterLastActiveElementScalar(Vector<long> mask, Vector<long> data);

  /// <summary>svint8_t svlasta_s8 LASTA Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<sbyte> ExtractAfterLastActiveElement(Vector<sbyte> mask, Vector<sbyte> data);

  /// <summary>int8_t svlasta_n_s8 LASTA Wtied, Pg, Wtied, Zdata.B</summary>
  public static sbyte ExtractAfterLastActiveElementScalar(Vector<sbyte> mask, Vector<sbyte> data);

  /// <summary>svfloat32_t svlasta_f32 LASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<float> ExtractAfterLastActiveElement(Vector<float> mask, Vector<float> data);

  /// <summary>float32_t svlasta_n_f32 LASTA Stied, Pg, Stied, Zdata.S</summary>
  public static float ExtractAfterLastActiveElementScalar(Vector<float> mask, Vector<float> data);

  /// <summary>svuint16_t svlasta_u16 LASTA Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<ushort> ExtractAfterLastActiveElement(Vector<ushort> mask, Vector<ushort> data);

  /// <summary>uint16_t svlasta_n_u16 LASTA Wtied, Pg, Wtied, Zdata.H</summary>
  public static ushort ExtractAfterLastActiveElementScalar(Vector<ushort> mask, Vector<ushort> data);

  /// <summary>svuint32_t svlasta_u32 LASTA Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<uint> ExtractAfterLastActiveElement(Vector<uint> mask, Vector<uint> data);

  /// <summary>uint32_t svlasta_n_u32 LASTA Wtied, Pg, Wtied, Zdata.S</summary>
  public static uint ExtractAfterLastActiveElementScalar(Vector<uint> mask, Vector<uint> data);

  /// <summary>svuint64_t svlasta_u64 LASTA Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<ulong> ExtractAfterLastActiveElement(Vector<ulong> mask, Vector<ulong> data);

  /// <summary>uint64_t svlasta_n_u64 LASTA Xtied, Pg, Xtied, Zdata.D</summary>
  public static ulong ExtractAfterLastActiveElementScalar(Vector<ulong> mask, Vector<ulong> data);

  /// <summary>svuint8_t svlastb_u8 LASTB Btied, Pg, Zdata.B</summary>
  public static Vector<byte> ExtractLastActiveElement(Vector<byte> mask, Vector<byte> data);

  /// <summary>uint8_t svlastb_n_u8 LASTA Wtied, Pg, Wtied, Zdata.B</summary>
  public static byte ExtractLastActiveElementScalar(Vector<byte> mask, Vector<byte> data);

  /// <summary>svfloat64_t svlastb_f64 LASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<double> ExtractLastActiveElement(Vector<double> mask, Vector<double> data);

  /// <summary>float64_t svlastb_n_f64 LASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static double ExtractLastActiveElementScalar(Vector<double> mask, Vector<double> data);

  /// <summary>svint16_t svlastb_s16 LASTB Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<short> ExtractLastActiveElement(Vector<short> mask, Vector<short> data);

  /// <summary>int16_t svlastb_n_s16 LASTB Wtied, Pg, Wtied, Zdata.H</summary>
  public static short ExtractLastActiveElementScalar(Vector<short> mask, Vector<short> data);

  /// <summary>svint32_t svlastb_s32 LASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<int> ExtractLastActiveElement(Vector<int> mask, Vector<int> data);

  /// <summary>int32_t svlastb_n_s32 LASTB Wtied, Pg, Wtied, Zdata.S</summary>
  public static int ExtractLastActiveElementScalar(Vector<int> mask, Vector<int> data);

  /// <summary>svint64_t svlastb_s64 LASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<long> ExtractLastActiveElement(Vector<long> mask, Vector<long> data);

  /// <summary>int64_t svlastb_n_s64 LASTB Xtied, Pg, Xtied, Zdata.D</summary>
  public static long ExtractLastActiveElementScalar(Vector<long> mask, Vector<long> data);

  /// <summary>svint8_t svlastb_s8 LASTB Btied, Pg, Btied, Zdata.B</summary>
  public static Vector<sbyte> ExtractLastActiveElement(Vector<sbyte> mask, Vector<sbyte> data);

  /// <summary>int8_t svlastb_n_s8 LASTB Wtied, Pg, Wtied, Zdata.B</summary>
  public static sbyte ExtractLastActiveElementScalar(Vector<sbyte> mask, Vector<sbyte> data);

  /// <summary>svfloat32_t svlastb_f32 LASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<float> ExtractLastActiveElement(Vector<float> mask, Vector<float> data);

  /// <summary>float32_t svlastb_n_f32 LASTB Stied, Pg, Stied, Zdata.S</summary>
  public static float ExtractLastActiveElementScalar(Vector<float> mask, Vector<float> data);

  /// <summary>svuint16_t svlastb_u16 LASTB Htied, Pg, Htied, Zdata.H</summary>
  public static Vector<ushort> ExtractLastActiveElement(Vector<ushort> mask, Vector<ushort> data);

  /// <summary>uint16_t svlastb_n_u16 LASTB Wtied, Pg, Wtied, Zdata.H</summary>
  public static ushort ExtractLastActiveElementScalar(Vector<ushort> mask, Vector<ushort> data);

  /// <summary>svuint32_t svlastb_u32 LASTB Stied, Pg, Stied, Zdata.S</summary>
  public static Vector<uint> ExtractLastActiveElement(Vector<uint> mask, Vector<uint> data);

  /// <summary>uint32_t svlastb_n_u32 LASTB Wtied, Pg, Wtied, Zdata.S</summary>
  public static uint ExtractLastActiveElementScalar(Vector<uint> mask, Vector<uint> data);

  /// <summary>svuint64_t svlastb_u64 LASTB Dtied, Pg, Dtied, Zdata.D</summary>
  public static Vector<ulong> ExtractLastActiveElement(Vector<ulong> mask, Vector<ulong> data);

  /// <summary>uint64_t svlastb_n_u64 LASTB Xtied, Pg, Xtied, Zdata.D</summary>
  public static ulong ExtractLastActiveElementScalar(Vector<ulong> mask, Vector<ulong> data);

  /// <summary>svuint8_t svext_u8 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<byte> ExtractVector(Vector<byte> upper, Vector<byte> lower, byte index);

  /// <summary>svfloat64_t svext_f64 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 8</summary>
  public static Vector<double> ExtractVector(Vector<double> upper, Vector<double> lower, byte index);

  /// <summary>svint16_t svext_s16 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 2</summary>
  public static Vector<short> ExtractVector(Vector<short> upper, Vector<short> lower, byte index);

  /// <summary>svint32_t svext_s32 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 4</summary>
  public static Vector<int> ExtractVector(Vector<int> upper, Vector<int> lower, byte index);

  /// <summary>svint64_t svext_s64 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 8</summary>
  public static Vector<long> ExtractVector(Vector<long> upper, Vector<long> lower, byte index);

  /// <summary>svint8_t svext_s8 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3</summary>
  public static Vector<sbyte> ExtractVector(Vector<sbyte> upper, Vector<sbyte> lower, byte index);

  /// <summary>svfloat32_t svext_f32 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 4</summary>
  public static Vector<float> ExtractVector(Vector<float> upper, Vector<float> lower, byte index);

  /// <summary>svuint16_t svext_u16 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 2</summary>
  public static Vector<ushort> ExtractVector(Vector<ushort> upper, Vector<ushort> lower, byte index);

  /// <summary>svuint32_t svext_u32 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 4</summary>
  public static Vector<uint> ExtractVector(Vector<uint> upper, Vector<uint> lower, byte index);

  /// <summary>svuint64_t svext_u64 EXT Ztied1.B, Ztied1.B, Zop2.B, #imm3 * 8</summary>
  public static Vector<ulong> ExtractVector(Vector<ulong> upper, Vector<ulong> lower, byte index);

  /// <summary>svfloat64_t svexpa_f64 FEXPA Zresult.D, Zop.D</summary>
  public static Vector<double> FloatingPointExponentialAccelerator(Vector<ulong> value);

  /// <summary>svfloat32_t svexpa_f32 FEXPA Zresult.S, Zop.S</summary>
  public static Vector<float> FloatingPointExponentialAccelerator(Vector<uint> value);

  /// <summary>svfloat64_t svmla[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svmla[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svmla[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) FMLA Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<double> FusedMultiplyAdd(Vector<double> addend, Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svmla[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svmla[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svmla[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) FMLA Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<float> FusedMultiplyAdd(Vector<float> addend, Vector<float> left, Vector<float> right);

  /// <summary>svfloat64_t svmla_lane_f64 FMLA Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<double> FusedMultiplyAddBySelectedScalar(Vector<double> addend, Vector<double> left, Vector<double> right, byte rightIndex);

  /// <summary>svfloat32_t svmla_lane_f32 FMLA Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<float> FusedMultiplyAddBySelectedScalar(Vector<float> addend, Vector<float> left, Vector<float> right, byte rightIndex);

  /// <summary>svfloat64_t svnmla[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svnmla[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svnmla[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) FNMLA Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<double> FusedMultiplyAddNegated(Vector<double> addend, Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svnmla[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svnmla[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svnmla[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) FNMLA Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<float> FusedMultiplyAddNegated(Vector<float> addend, Vector<float> left, Vector<float> right);

  /// <summary>svfloat64_t svmls[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svmls[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svmls[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) FMLS Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<double> FusedMultiplySubtract(Vector<double> minuend, Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svmls[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svmls[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svmls[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) FMLS Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<float> FusedMultiplySubtract(Vector<float> minuend, Vector<float> left, Vector<float> right);

  /// <summary>svfloat64_t svmls_lane_f64 FMLS Ztied1.D, Zop2.D, Zop3.D[imm_index]</summary>
  public static Vector<double> FusedMultiplySubtractBySelectedScalar(Vector<double> minuend, Vector<double> left, Vector<double> right, byte rightIndex);

  /// <summary>svfloat32_t svmls_lane_f32 FMLS Ztied1.S, Zop2.S, Zop3.S[imm_index]</summary>
  public static Vector<float> FusedMultiplySubtractBySelectedScalar(Vector<float> minuend, Vector<float> left, Vector<float> right, byte rightIndex);

  /// <summary>svfloat64_t svnmls[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svnmls[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) svfloat64_t svnmls[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3) FNMLS Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<double> FusedMultiplySubtractNegated(Vector<double> minuend, Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svnmls[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svnmls[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) svfloat32_t svnmls[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3) FNMLS Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<float> FusedMultiplySubtractNegated(Vector<float> minuend, Vector<float> left, Vector<float> right);

  /// <summary>void svprfh_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.S, SXTW #1]</summary>
  public static void GatherPrefetch16Bit(Vector<short> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void GatherPrefetch16Bit(Vector<short> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.S, UXTW #1]</summary>
  public static void GatherPrefetch16Bit(Vector<short> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_u64base PRFH op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch16Bit(Vector<short> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void GatherPrefetch16Bit(Vector<short> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.S, SXTW #1]</summary>
  public static void GatherPrefetch16Bit(Vector<ushort> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void GatherPrefetch16Bit(Vector<ushort> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.S, UXTW #1]</summary>
  public static void GatherPrefetch16Bit(Vector<ushort> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_u64base PRFH op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch16Bit(Vector<ushort> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfh_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFH op, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void GatherPrefetch16Bit(Vector<ushort> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.S, SXTW #2]</summary>
  public static void GatherPrefetch32Bit(Vector<int> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void GatherPrefetch32Bit(Vector<int> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.S, UXTW #2]</summary>
  public static void GatherPrefetch32Bit(Vector<int> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_u64base PRFW op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch32Bit(Vector<int> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void GatherPrefetch32Bit(Vector<int> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.S, SXTW #2]</summary>
  public static void GatherPrefetch32Bit(Vector<uint> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void GatherPrefetch32Bit(Vector<uint> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.S, UXTW #2]</summary>
  public static void GatherPrefetch32Bit(Vector<uint> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_u64base PRFW op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch32Bit(Vector<uint> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfw_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFW op, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void GatherPrefetch32Bit(Vector<uint> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.S, SXTW #3]</summary>
  public static void GatherPrefetch64Bit(Vector<long> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.D, LSL #3]</summary>
  public static void GatherPrefetch64Bit(Vector<long> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.S, UXTW #3]</summary>
  public static void GatherPrefetch64Bit(Vector<long> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_u64base PRFD op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch64Bit(Vector<long> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.D, LSL #3]</summary>
  public static void GatherPrefetch64Bit(Vector<long> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[s32]index(svbool_t pg, const void *base, svint32_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.S, SXTW #3]</summary>
  public static void GatherPrefetch64Bit(Vector<ulong> mask, void* address, Vector<int> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[s64]index(svbool_t pg, const void *base, svint64_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.D, LSL #3]</summary>
  public static void GatherPrefetch64Bit(Vector<ulong> mask, void* address, Vector<long> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[u32]index(svbool_t pg, const void *base, svuint32_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.S, UXTW #3]</summary>
  public static void GatherPrefetch64Bit(Vector<ulong> mask, void* address, Vector<uint> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_u64base PRFD op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch64Bit(Vector<ulong> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfd_gather_[u64]index(svbool_t pg, const void *base, svuint64_t indices, enum svprfop op) PRFD op, Pg, [Xbase, Zindices.D, LSL #3]</summary>
  public static void GatherPrefetch64Bit(Vector<ulong> mask, void* address, Vector<ulong> indices, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[s32]offset(svbool_t pg, const void *base, svint32_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void GatherPrefetch8Bit(Vector<byte> mask, void* address, Vector<int> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[s64]offset(svbool_t pg, const void *base, svint64_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.D]</summary>
  public static void GatherPrefetch8Bit(Vector<byte> mask, void* address, Vector<long> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[u32]offset(svbool_t pg, const void *base, svuint32_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void GatherPrefetch8Bit(Vector<byte> mask, void* address, Vector<uint> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_u64base PRFB op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch8Bit(Vector<byte> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[u64]offset(svbool_t pg, const void *base, svuint64_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.D]</summary>
  public static void GatherPrefetch8Bit(Vector<byte> mask, void* address, Vector<ulong> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[s32]offset(svbool_t pg, const void *base, svint32_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void GatherPrefetch8Bit(Vector<sbyte> mask, void* address, Vector<int> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[s64]offset(svbool_t pg, const void *base, svint64_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.D]</summary>
  public static void GatherPrefetch8Bit(Vector<sbyte> mask, void* address, Vector<long> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[u32]offset(svbool_t pg, const void *base, svuint32_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void GatherPrefetch8Bit(Vector<sbyte> mask, void* address, Vector<uint> offsets, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_u64base PRFB op, Pg, [Zbases.D, #0]</summary>
  public static void GatherPrefetch8Bit(Vector<sbyte> mask, Vector<ulong> addresses, SvePrefetchType prefetchType);

  /// <summary>void svprfb_gather_[u64]offset(svbool_t pg, const void *base, svuint64_t offsets, enum svprfop op) PRFB op, Pg, [Xbase, Zoffsets.D]</summary>
  public static void GatherPrefetch8Bit(Vector<sbyte> mask, void* address, Vector<ulong> offsets, SvePrefetchType prefetchType);

  /// <summary>svfloat64_t svld1_gather_s64]index[_f64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<double> GatherVector(Vector<double> mask, double* address, Vector<long> indices);

  /// <summary>svfloat64_t svld1_gather[_u64base]_f64(svbool_t pg, svuint64_t bases) LD1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<double> GatherVector(Vector<double> mask, Vector<ulong> addresses);

  /// <summary>svfloat64_t svld1_gather_u64]index[_f64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<double> GatherVector(Vector<double> mask, double* address, Vector<ulong> indices);

  /// <summary>svint32_t svld1_gather_s32]index[_s32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<int> GatherVector(Vector<int> mask, int* address, Vector<int> indices);

  /// <summary>svint32_t svld1_gather_u32]index[_s32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<int> GatherVector(Vector<int> mask, int* address, Vector<uint> indices);

  /// <summary>svint64_t svld1_gather_s64]index[_s64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<long> GatherVector(Vector<long> mask, long* address, Vector<long> indices);

  /// <summary>svint64_t svld1_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVector(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1_gather_u64]index[_s64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<long> GatherVector(Vector<long> mask, long* address, Vector<ulong> indices);

  /// <summary>svfloat32_t svld1_gather_s32]index[_f32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<float> GatherVector(Vector<float> mask, float* address, Vector<int> indices);

  /// <summary>svfloat32_t svld1_gather_u32]index[_f32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<float> GatherVector(Vector<float> mask, float* address, Vector<uint> indices);

  /// <summary>svuint32_t svld1_gather_s32]index[_u32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<uint> GatherVector(Vector<uint> mask, uint* address, Vector<int> indices);

  /// <summary>svuint32_t svld1_gather_u32]index[_u32 LD1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<uint> GatherVector(Vector<uint> mask, uint* address, Vector<uint> indices);

  /// <summary>svuint64_t svld1_gather_s64]index[_u64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> GatherVector(Vector<ulong> mask, ulong* address, Vector<long> indices);

  /// <summary>svuint64_t svld1_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVector(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1_gather_u64]index[_u64 LD1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> GatherVector(Vector<ulong> mask, ulong* address, Vector<ulong> indices);

  /// <summary>svint32_t svld1ub_gather_[s32]offset_s32(svbool_t pg, const uint8_t *base, svint32_t offsets) LD1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorByteZeroExtend(Vector<int> mask, byte* address, Vector<int> indices);

  /// <summary>svint32_t svld1ub_gather_[u32]offset_s32(svbool_t pg, const uint8_t *base, svuint32_t offsets) LD1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorByteZeroExtend(Vector<int> mask, byte* address, Vector<uint> indices);

  /// <summary>svint64_t svld1ub_gather_[s64]offset_s64(svbool_t pg, const uint8_t *base, svint64_t offsets) LD1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorByteZeroExtend(Vector<long> mask, byte* address, Vector<long> indices);

  /// <summary>svint64_t svld1ub_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1B Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorByteZeroExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1ub_gather_[u64]offset_s64(svbool_t pg, const uint8_t *base, svuint64_t offsets) LD1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorByteZeroExtend(Vector<long> mask, byte* address, Vector<ulong> indices);

  /// <summary>svuint32_t svld1ub_gather_[s32]offset_u32(svbool_t pg, const uint8_t *base, svint32_t offsets) LD1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorByteZeroExtend(Vector<uint> mask, byte* address, Vector<int> indices);

  /// <summary>svuint32_t svld1ub_gather_[u32]offset_u32(svbool_t pg, const uint8_t *base, svuint32_t offsets) LD1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorByteZeroExtend(Vector<uint> mask, byte* address, Vector<uint> indices);

  /// <summary>svuint64_t svld1ub_gather_[s64]offset_u64(svbool_t pg, const uint8_t *base, svint64_t offsets) LD1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtend(Vector<ulong> mask, byte* address, Vector<long> indices);

  /// <summary>svuint64_t svld1ub_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1B Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1ub_gather_[u64]offset_u64(svbool_t pg, const uint8_t *base, svuint64_t offsets) LD1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtend(Vector<ulong> mask, byte* address, Vector<ulong> indices);

  /// <summary>svint32_t svldff1ub_gather_[s32]offset_s32(svbool_t pg, const uint8_t *base, svint32_t offsets) LDFF1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorByteZeroExtendFirstFaulting(Vector<int> mask, byte* address, Vector<int> offsets);

  /// <summary>svint32_t svldff1ub_gather_[u32]offset_s32(svbool_t pg, const uint8_t *base, svuint32_t offsets) LDFF1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorByteZeroExtendFirstFaulting(Vector<int> mask, byte* address, Vector<uint> offsets);

  /// <summary>svint64_t svldff1ub_gather_[s64]offset_s64(svbool_t pg, const uint8_t *base, svint64_t offsets) LDFF1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorByteZeroExtendFirstFaulting(Vector<long> mask, byte* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1ub_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1B Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorByteZeroExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1ub_gather_[u64]offset_s64(svbool_t pg, const uint8_t *base, svuint64_t offsets) LDFF1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorByteZeroExtendFirstFaulting(Vector<long> mask, byte* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svldff1ub_gather_[s32]offset_u32(svbool_t pg, const uint8_t *base, svint32_t offsets) LDFF1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorByteZeroExtendFirstFaulting(Vector<uint> mask, byte* address, Vector<int> offsets);

  /// <summary>svuint32_t svldff1ub_gather_[u32]offset_u32(svbool_t pg, const uint8_t *base, svuint32_t offsets) LDFF1B Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorByteZeroExtendFirstFaulting(Vector<uint> mask, byte* address, Vector<uint> offsets);

  /// <summary>svuint64_t svldff1ub_gather_[s64]offset_u64(svbool_t pg, const uint8_t *base, svint64_t offsets) LDFF1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendFirstFaulting(Vector<ulong> mask, byte* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1ub_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1B Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1ub_gather_[u64]offset_u64(svbool_t pg, const uint8_t *base, svuint64_t offsets) LDFF1B Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorByteZeroExtendFirstFaulting(Vector<ulong> mask, byte* address, Vector<ulong> offsets);

  /// <summary>svfloat64_t svldff1_gather_s64]index[_f64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<double> GatherVectorFirstFaulting(Vector<double> mask, double* address, Vector<long> indices);

  /// <summary>svfloat64_t svldff1_gather[_u64base]_f64(svbool_t pg, svuint64_t bases) LDFF1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<double> GatherVectorFirstFaulting(Vector<double> mask, Vector<ulong> addresses);

  /// <summary>svfloat64_t svldff1_gather_u64]index[_f64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<double> GatherVectorFirstFaulting(Vector<double> mask, double* address, Vector<ulong> indices);

  /// <summary>svint32_t svldff1_gather_s32]index[_s32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<int> GatherVectorFirstFaulting(Vector<int> mask, int* address, Vector<int> indices);

  /// <summary>svint32_t svldff1_gather_u32]index[_s32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<int> GatherVectorFirstFaulting(Vector<int> mask, int* address, Vector<uint> indices);

  /// <summary>svint64_t svldff1_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1_gather_s64]index[_s64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<long> GatherVectorFirstFaulting(Vector<long> mask, long* address, Vector<long> indices);

  /// <summary>svint64_t svldff1_gather_u64]index[_s64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<long> GatherVectorFirstFaulting(Vector<long> mask, long* address, Vector<ulong> indices);

  /// <summary>svfloat32_t svldff1_gather_s32]index[_f32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<float> GatherVectorFirstFaulting(Vector<float> mask, float* address, Vector<int> indices);

  /// <summary>svfloat32_t svldff1_gather_u32]index[_f32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<float> GatherVectorFirstFaulting(Vector<float> mask, float* address, Vector<uint> indices);

  /// <summary>svuint32_t svldff1_gather_s32]index[_u32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #2]</summary>
  public static Vector<uint> GatherVectorFirstFaulting(Vector<uint> mask, uint* address, Vector<int> indices);

  /// <summary>svuint32_t svldff1_gather_u32]index[_u32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #2]</summary>
  public static Vector<uint> GatherVectorFirstFaulting(Vector<uint> mask, uint* address, Vector<uint> indices);

  /// <summary>svuint64_t svldff1_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1D Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1_gather_s64]index[_u64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> GatherVectorFirstFaulting(Vector<ulong> mask, ulong* address, Vector<long> indices);

  /// <summary>svuint64_t svldff1_gather_u64]index[_u64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #3]</summary>
  public static Vector<ulong> GatherVectorFirstFaulting(Vector<ulong> mask, ulong* address, Vector<ulong> indices);

  /// <summary>svint32_t svld1sh_gather_[s32]index_s32(svbool_t pg, const int16_t *base, svint32_t indices) LD1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<int> GatherVectorInt16SignExtend(Vector<int> mask, short* address, Vector<int> indices);

  /// <summary>svint32_t svld1sh_gather_[u32]index_s32(svbool_t pg, const int16_t *base, svuint32_t indices) LD1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<int> GatherVectorInt16SignExtend(Vector<int> mask, short* address, Vector<uint> indices);

  /// <summary>svint64_t svld1sh_gather_[s64]index_s64(svbool_t pg, const int16_t *base, svint64_t indices) LD1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorInt16SignExtend(Vector<long> mask, short* address, Vector<long> indices);

  /// <summary>svint64_t svld1sh_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1SH Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorInt16SignExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1sh_gather_[u64]index_s64(svbool_t pg, const int16_t *base, svuint64_t indices) LD1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorInt16SignExtend(Vector<long> mask, short* address, Vector<ulong> indices);

  /// <summary>svuint32_t svld1sh_gather_[s32]index_u32(svbool_t pg, const int16_t *base, svint32_t indices) LD1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<uint> GatherVectorInt16SignExtend(Vector<uint> mask, short* address, Vector<int> indices);

  /// <summary>svuint32_t svld1sh_gather_[u32]index_u32(svbool_t pg, const int16_t *base, svuint32_t indices) LD1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<uint> GatherVectorInt16SignExtend(Vector<uint> mask, short* address, Vector<uint> indices);

  /// <summary>svuint64_t svld1sh_gather_[s64]index_u64(svbool_t pg, const int16_t *base, svint64_t indices) LD1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtend(Vector<ulong> mask, short* address, Vector<long> indices);

  /// <summary>svuint64_t svld1sh_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1SH Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1sh_gather_[u64]index_u64(svbool_t pg, const int16_t *base, svuint64_t indices) LD1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtend(Vector<ulong> mask, short* address, Vector<ulong> indices);

  /// <summary>svint32_t svldff1sh_gather_[s32]index_s32(svbool_t pg, const int16_t *base, svint32_t indices) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<int> GatherVectorInt16SignExtendFirstFaulting(Vector<int> mask, short* address, Vector<int> indices);

  /// <summary>svint32_t svldff1sh_gather_[u32]index_s32(svbool_t pg, const int16_t *base, svuint32_t indices) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<int> GatherVectorInt16SignExtendFirstFaulting(Vector<int> mask, short* address, Vector<uint> indices);

  /// <summary>svint64_t svldff1sh_gather_[s64]index_s64(svbool_t pg, const int16_t *base, svint64_t indices) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorInt16SignExtendFirstFaulting(Vector<long> mask, short* address, Vector<long> indices);

  /// <summary>svint64_t svldff1sh_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1SH Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorInt16SignExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1sh_gather_[u64]index_s64(svbool_t pg, const int16_t *base, svuint64_t indices) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorInt16SignExtendFirstFaulting(Vector<long> mask, short* address, Vector<ulong> indices);

  /// <summary>svuint32_t svldff1sh_gather_[s32]index_u32(svbool_t pg, const int16_t *base, svint32_t indices) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<uint> GatherVectorInt16SignExtendFirstFaulting(Vector<uint> mask, short* address, Vector<int> indices);

  /// <summary>svuint32_t svldff1sh_gather_[u32]index_u32(svbool_t pg, const int16_t *base, svuint32_t indices) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<uint> GatherVectorInt16SignExtendFirstFaulting(Vector<uint> mask, short* address, Vector<uint> indices);

  /// <summary>svuint64_t svldff1sh_gather_[s64]index_u64(svbool_t pg, const int16_t *base, svint64_t indices) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendFirstFaulting(Vector<ulong> mask, short* address, Vector<long> indices);

  /// <summary>svuint64_t svldff1sh_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1SH Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1sh_gather_[u64]index_u64(svbool_t pg, const int16_t *base, svuint64_t indices) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorInt16SignExtendFirstFaulting(Vector<ulong> mask, short* address, Vector<ulong> indices);

  /// <summary>svint32_t svld1sh_gather_[s32]offset_s32(svbool_t pg, const int16_t *base, svint32_t offsets) LD1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorInt16WithByteOffsetsSignExtend(Vector<int> mask, short* address, Vector<int> offsets);

  /// <summary>svint32_t svld1sh_gather_[u32]offset_s32(svbool_t pg, const int16_t *base, svuint32_t offsets) LD1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorInt16WithByteOffsetsSignExtend(Vector<int> mask, short* address, Vector<uint> offsets);

  /// <summary>svint64_t svld1sh_gather_[s64]offset_s64(svbool_t pg, const int16_t *base, svint64_t offsets) LD1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtend(Vector<long> mask, short* address, Vector<long> offsets);

  /// <summary>svint64_t svld1sh_gather_[u64]offset_s64(svbool_t pg, const int16_t *base, svuint64_t offsets) LD1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtend(Vector<long> mask, short* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svld1sh_gather_[s32]offset_u32(svbool_t pg, const int16_t *base, svint32_t offsets) LD1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorInt16WithByteOffsetsSignExtend(Vector<uint> mask, short* address, Vector<int> offsets);

  /// <summary>svuint32_t svld1sh_gather_[u32]offset_u32(svbool_t pg, const int16_t *base, svuint32_t offsets) LD1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorInt16WithByteOffsetsSignExtend(Vector<uint> mask, short* address, Vector<uint> offsets);

  /// <summary>svuint64_t svld1sh_gather_[s64]offset_u64(svbool_t pg, const int16_t *base, svint64_t offsets) LD1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtend(Vector<ulong> mask, short* address, Vector<long> offsets);

  /// <summary>svuint64_t svld1sh_gather_[u64]offset_u64(svbool_t pg, const int16_t *base, svuint64_t offsets) LD1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtend(Vector<ulong> mask, short* address, Vector<ulong> offsets);

  /// <summary>svint64_t svld1sw_gather_[s64]index_s64(svbool_t pg, const int32_t *base, svint64_t indices) LD1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorInt32SignExtend(Vector<long> mask, int* address, Vector<long> indices);

  /// <summary>svint32_t svldff1sh_gather_[s32]offset_s32(svbool_t pg, const int16_t *base, svint32_t offsets) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<int> mask, short* address, Vector<int> offsets);

  /// <summary>svint32_t svldff1sh_gather_[u32]offset_s32(svbool_t pg, const int16_t *base, svuint32_t offsets) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<int> mask, short* address, Vector<uint> offsets);

  /// <summary>svint64_t svldff1sh_gather_[s64]offset_s64(svbool_t pg, const int16_t *base, svint64_t offsets) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<long> mask, short* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1sh_gather_[u64]offset_s64(svbool_t pg, const int16_t *base, svuint64_t offsets) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<long> mask, short* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svldff1sh_gather_[s32]offset_u32(svbool_t pg, const int16_t *base, svint32_t offsets) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<uint> mask, short* address, Vector<int> offsets);

  /// <summary>svuint32_t svldff1sh_gather_[u32]offset_u32(svbool_t pg, const int16_t *base, svuint32_t offsets) LDFF1SH Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<uint> mask, short* address, Vector<uint> offsets);

  /// <summary>svuint64_t svldff1sh_gather_[s64]offset_u64(svbool_t pg, const int16_t *base, svint64_t offsets) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<ulong> mask, short* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1sh_gather_[u64]offset_u64(svbool_t pg, const int16_t *base, svuint64_t offsets) LDFF1SH Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt16WithByteOffsetsSignExtendFirstFaulting(Vector<ulong> mask, short* address, Vector<ulong> offsets);

  /// <summary>svint64_t svld1sw_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1SW Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorInt32SignExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1sw_gather_[u64]index_s64(svbool_t pg, const int32_t *base, svuint64_t indices) LD1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorInt32SignExtend(Vector<long> mask, int* address, Vector<ulong> indices);

  /// <summary>svuint64_t svld1sw_gather_[s64]index_u64(svbool_t pg, const int32_t *base, svint64_t indices) LD1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtend(Vector<ulong> mask, int* address, Vector<long> indices);

  /// <summary>svuint64_t svld1sw_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1SW Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1sw_gather_[u64]index_u64(svbool_t pg, const int32_t *base, svuint64_t indices) LD1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtend(Vector<ulong> mask, int* address, Vector<ulong> indices);

  /// <summary>svint64_t svldff1sw_gather_[s64]index_s64(svbool_t pg, const int32_t *base, svint64_t indices) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorInt32SignExtendFirstFaulting(Vector<long> mask, int* address, Vector<long> indices);

  /// <summary>svint64_t svldff1sw_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1SW Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorInt32SignExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1sw_gather_[u64]index_s64(svbool_t pg, const int32_t *base, svuint64_t indices) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorInt32SignExtendFirstFaulting(Vector<long> mask, int* address, Vector<ulong> indices);

  /// <summary>svuint64_t svldff1sw_gather_[s64]index_u64(svbool_t pg, const int32_t *base, svint64_t indices) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendFirstFaulting(Vector<ulong> mask, int* address, Vector<long> indices);

  /// <summary>svuint64_t svldff1sw_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1SW Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1sw_gather_[u64]index_u64(svbool_t pg, const int32_t *base, svuint64_t indices) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorInt32SignExtendFirstFaulting(Vector<ulong> mask, int* address, Vector<ulong> indices);

  /// <summary>svint64_t svld1sw_gather_[s64]offset_s64(svbool_t pg, const int32_t *base, svint64_t offsets) LD1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtend(Vector<long> mask, int* address, Vector<long> offsets);

  /// <summary>svint64_t svld1sw_gather_[u64]offset_s64(svbool_t pg, const int32_t *base, svuint64_t offsets) LD1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtend(Vector<long> mask, int* address, Vector<ulong> offsets);

  /// <summary>svuint64_t svld1sw_gather_[s64]offset_u64(svbool_t pg, const int32_t *base, svint64_t offsets) LD1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtend(Vector<ulong> mask, int* address, Vector<long> offsets);

  /// <summary>svuint64_t svld1sw_gather_[u64]offset_u64(svbool_t pg, const int32_t *base, svuint64_t offsets) LD1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtend(Vector<ulong> mask, int* address, Vector<ulong> offsets);

  /// <summary>svint64_t svldff1sw_gather_[s64]offset_s64(svbool_t pg, const int32_t *base, svint64_t offsets) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtendFirstFaulting(Vector<long> mask, int* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1sw_gather_[u64]offset_s64(svbool_t pg, const int32_t *base, svuint64_t offsets) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorInt32WithByteOffsetsSignExtendFirstFaulting(Vector<long> mask, int* address, Vector<ulong> offsets);

  /// <summary>svuint64_t svldff1sw_gather_[s64]offset_u64(svbool_t pg, const int32_t *base, svint64_t offsets) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtendFirstFaulting(Vector<ulong> mask, int* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1sw_gather_[u64]offset_u64(svbool_t pg, const int32_t *base, svuint64_t offsets) LDFF1SW Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorInt32WithByteOffsetsSignExtendFirstFaulting(Vector<ulong> mask, int* address, Vector<ulong> offsets);

  /// <summary>svint32_t svld1sb_gather_[s32]offset_s32(svbool_t pg, const int8_t *base, svint32_t offsets) LD1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorSByteSignExtend(Vector<int> mask, sbyte* address, Vector<int> indices);

  /// <summary>svint32_t svld1sb_gather_[u32]offset_s32(svbool_t pg, const int8_t *base, svuint32_t offsets) LD1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorSByteSignExtend(Vector<int> mask, sbyte* address, Vector<uint> indices);

  /// <summary>svint64_t svld1sb_gather_[s64]offset_s64(svbool_t pg, const int8_t *base, svint64_t offsets) LD1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorSByteSignExtend(Vector<long> mask, sbyte* address, Vector<long> indices);

  /// <summary>svint64_t svld1sb_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1SB Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorSByteSignExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1sb_gather_[u64]offset_s64(svbool_t pg, const int8_t *base, svuint64_t offsets) LD1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorSByteSignExtend(Vector<long> mask, sbyte* address, Vector<ulong> indices);

  /// <summary>svuint32_t svld1sb_gather_[s32]offset_u32(svbool_t pg, const int8_t *base, svint32_t offsets) LD1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorSByteSignExtend(Vector<uint> mask, sbyte* address, Vector<int> indices);

  /// <summary>svuint32_t svld1sb_gather_[u32]offset_u32(svbool_t pg, const int8_t *base, svuint32_t offsets) LD1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorSByteSignExtend(Vector<uint> mask, sbyte* address, Vector<uint> indices);

  /// <summary>svuint64_t svld1sb_gather_[s64]offset_u64(svbool_t pg, const int8_t *base, svint64_t offsets) LD1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtend(Vector<ulong> mask, sbyte* address, Vector<long> indices);

  /// <summary>svuint64_t svld1sb_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1SB Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1sb_gather_[u64]offset_u64(svbool_t pg, const int8_t *base, svuint64_t offsets) LD1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtend(Vector<ulong> mask, sbyte* address, Vector<ulong> indices);

  /// <summary>svint32_t svldff1sb_gather_[s32]offset_s32(svbool_t pg, const int8_t *base, svint32_t offsets) LDFF1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorSByteSignExtendFirstFaulting(Vector<int> mask, sbyte* address, Vector<int> offsets);

  /// <summary>svint32_t svldff1sb_gather_[u32]offset_s32(svbool_t pg, const int8_t *base, svuint32_t offsets) LDFF1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorSByteSignExtendFirstFaulting(Vector<int> mask, sbyte* address, Vector<uint> offsets);

  /// <summary>svint64_t svldff1sb_gather_[s64]offset_s64(svbool_t pg, const int8_t *base, svint64_t offsets) LDFF1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorSByteSignExtendFirstFaulting(Vector<long> mask, sbyte* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1sb_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1SB Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorSByteSignExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1sb_gather_[u64]offset_s64(svbool_t pg, const int8_t *base, svuint64_t offsets) LDFF1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorSByteSignExtendFirstFaulting(Vector<long> mask, sbyte* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svldff1sb_gather_[s32]offset_u32(svbool_t pg, const int8_t *base, svint32_t offsets) LDFF1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorSByteSignExtendFirstFaulting(Vector<uint> mask, sbyte* address, Vector<int> offsets);

  /// <summary>svuint32_t svldff1sb_gather_[u32]offset_u32(svbool_t pg, const int8_t *base, svuint32_t offsets) LDFF1SB Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorSByteSignExtendFirstFaulting(Vector<uint> mask, sbyte* address, Vector<uint> offsets);

  /// <summary>svuint64_t svldff1sb_gather_[s64]offset_u64(svbool_t pg, const int8_t *base, svint64_t offsets) LDFF1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendFirstFaulting(Vector<ulong> mask, sbyte* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1sb_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1SB Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1sb_gather_[u64]offset_u64(svbool_t pg, const int8_t *base, svuint64_t offsets) LDFF1SB Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorSByteSignExtendFirstFaulting(Vector<ulong> mask, sbyte* address, Vector<ulong> offsets);

  /// <summary>svint32_t svld1uh_gather_[s32]offset_s32(svbool_t pg, const uint16_t *base, svint32_t offsets) LD1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<int> mask, ushort* address, Vector<int> offsets);

  /// <summary>svint32_t svld1uh_gather_[u32]offset_s32(svbool_t pg, const uint16_t *base, svuint32_t offsets) LD1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<int> mask, ushort* address, Vector<uint> offsets);

  /// <summary>svint64_t svld1uh_gather_[s64]offset_s64(svbool_t pg, const uint16_t *base, svint64_t offsets) LD1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<long> mask, ushort* address, Vector<long> offsets);

  /// <summary>svint64_t svld1uh_gather_[u64]offset_s64(svbool_t pg, const uint16_t *base, svuint64_t offsets) LD1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<long> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svld1uh_gather_[s32]offset_u32(svbool_t pg, const uint16_t *base, svint32_t offsets) LD1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<uint> mask, ushort* address, Vector<int> offsets);

  /// <summary>svuint32_t svld1uh_gather_[u32]offset_u32(svbool_t pg, const uint16_t *base, svuint32_t offsets) LD1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<uint> mask, ushort* address, Vector<uint> offsets);

  /// <summary>svuint64_t svld1uh_gather_[s64]offset_u64(svbool_t pg, const uint16_t *base, svint64_t offsets) LD1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<ulong> mask, ushort* address, Vector<long> offsets);

  /// <summary>svuint64_t svld1uh_gather_[u64]offset_u64(svbool_t pg, const uint16_t *base, svuint64_t offsets) LD1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtend(Vector<ulong> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>svint32_t svldff1uh_gather_[s32]offset_s32(svbool_t pg, const uint16_t *base, svint32_t offsets) LDFF1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<int> mask, ushort* address, Vector<int> offsets);

  /// <summary>svint32_t svldff1uh_gather_[u32]offset_s32(svbool_t pg, const uint16_t *base, svuint32_t offsets) LDFF1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<int> mask, ushort* address, Vector<uint> offsets);

  /// <summary>svint64_t svldff1uh_gather_[s64]offset_s64(svbool_t pg, const uint16_t *base, svint64_t offsets) LDFF1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<long> mask, ushort* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1uh_gather_[u64]offset_s64(svbool_t pg, const uint16_t *base, svuint64_t offsets) LDFF1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<long> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>svuint32_t svldff1uh_gather_[s32]offset_u32(svbool_t pg, const uint16_t *base, svint32_t offsets) LDFF1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<uint> mask, ushort* address, Vector<int> offsets);

  /// <summary>svuint32_t svldff1uh_gather_[u32]offset_u32(svbool_t pg, const uint16_t *base, svuint32_t offsets) LDFF1H Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<uint> mask, ushort* address, Vector<uint> offsets);

  /// <summary>svuint64_t svldff1uh_gather_[s64]offset_u64(svbool_t pg, const uint16_t *base, svint64_t offsets) LDFF1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<ulong> mask, ushort* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1uh_gather_[u64]offset_u64(svbool_t pg, const uint16_t *base, svuint64_t offsets) LDFF1H Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt16WithByteOffsetsZeroExtendFirstFaulting(Vector<ulong> mask, ushort* address, Vector<ulong> offsets);

  /// <summary>svint32_t svld1uh_gather_[s32]index_s32(svbool_t pg, const uint16_t *base, svint32_t indices) LD1H Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<int> GatherVectorUInt16ZeroExtend(Vector<int> mask, ushort* address, Vector<int> indices);

  /// <summary>svint32_t svld1uh_gather_[u32]index_s32(svbool_t pg, const uint16_t *base, svuint32_t indices) LD1H Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<int> GatherVectorUInt16ZeroExtend(Vector<int> mask, ushort* address, Vector<uint> indices);

  /// <summary>svint64_t svld1uh_gather_[s64]index_s64(svbool_t pg, const uint16_t *base, svint64_t indices) LD1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtend(Vector<long> mask, ushort* address, Vector<long> indices);

  /// <summary>svint64_t svld1uh_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1H Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1uh_gather_[u64]index_s64(svbool_t pg, const uint16_t *base, svuint64_t indices) LD1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtend(Vector<long> mask, ushort* address, Vector<ulong> indices);

  /// <summary>svuint32_t svld1uh_gather_[s32]index_u32(svbool_t pg, const uint16_t *base, svint32_t indices) LD1H Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<uint> GatherVectorUInt16ZeroExtend(Vector<uint> mask, ushort* address, Vector<int> indices);

  /// <summary>svuint32_t svld1uh_gather_[u32]index_u32(svbool_t pg, const uint16_t *base, svuint32_t indices) LD1H Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<uint> GatherVectorUInt16ZeroExtend(Vector<uint> mask, ushort* address, Vector<uint> indices);

  /// <summary>svuint64_t svld1uh_gather_[s64]index_u64(svbool_t pg, const uint16_t *base, svint64_t indices) LD1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtend(Vector<ulong> mask, ushort* address, Vector<long> indices);

  /// <summary>svuint64_t svld1uh_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1H Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1uh_gather_[u64]index_u64(svbool_t pg, const uint16_t *base, svuint64_t indices) LD1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtend(Vector<ulong> mask, ushort* address, Vector<ulong> indices);

  /// <summary>svint32_t svldff1uh_gather_[s32]index_s32(svbool_t pg, const uint16_t *base, svint32_t indices) LDFF1H Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<int> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<int> mask, ushort* address, Vector<int> indices);

  /// <summary>svint32_t svldff1uh_gather_[u32]index_s32(svbool_t pg, const uint16_t *base, svuint32_t indices) LDFF1H Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<int> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<int> mask, ushort* address, Vector<uint> indices);

  /// <summary>svint64_t svldff1uh_gather_[s64]index_s64(svbool_t pg, const uint16_t *base, svint64_t indices) LDFF1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<long> mask, ushort* address, Vector<long> indices);

  /// <summary>svint64_t svldff1uh_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1H Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1uh_gather_[u64]index_s64(svbool_t pg, const uint16_t *base, svuint64_t indices) LDFF1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<long> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<long> mask, ushort* address, Vector<ulong> indices);

  /// <summary>svuint32_t svldff1uh_gather_[s32]index_u32(svbool_t pg, const uint16_t *base, svint32_t indices) LDFF1H Zresult.S, Pg/Z, [Xbase, Zindices.S, SXTW #1]</summary>
  public static Vector<uint> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<uint> mask, ushort* address, Vector<int> indices);

  /// <summary>svuint32_t svldff1uh_gather_[u32]index_u32(svbool_t pg, const uint16_t *base, svuint32_t indices) LDFF1H Zresult.S, Pg/Z, [Xbase, Zindices.S, UXTW #1]</summary>
  public static Vector<uint> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<uint> mask, ushort* address, Vector<uint> indices);

  /// <summary>svuint64_t svldff1uh_gather_[s64]index_u64(svbool_t pg, const uint16_t *base, svint64_t indices) LDFF1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<ulong> mask, ushort* address, Vector<long> indices);

  /// <summary>svuint64_t svldff1uh_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1H Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1uh_gather_[u64]index_u64(svbool_t pg, const uint16_t *base, svuint64_t indices) LDFF1H Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #1]</summary>
  public static Vector<ulong> GatherVectorUInt16ZeroExtendFirstFaulting(Vector<ulong> mask, ushort* address, Vector<ulong> indices);

  /// <summary>svint64_t svld1uw_gather_[s64]offset_s64(svbool_t pg, const uint32_t *base, svint64_t offsets) LD1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtend(Vector<long> mask, uint* address, Vector<long> offsets);

  /// <summary>svint64_t svld1uw_gather_[u64]offset_s64(svbool_t pg, const uint32_t *base, svuint64_t offsets) LD1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtend(Vector<long> mask, uint* address, Vector<ulong> offsets);

  /// <summary>svuint64_t svld1uw_gather_[s64]offset_u64(svbool_t pg, const uint32_t *base, svint64_t offsets) LD1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtend(Vector<ulong> mask, uint* address, Vector<long> offsets);

  /// <summary>svuint64_t svld1uw_gather_[u64]offset_u64(svbool_t pg, const uint32_t *base, svuint64_t offsets) LD1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtend(Vector<ulong> mask, uint* address, Vector<ulong> offsets);

  /// <summary>svint64_t svldff1uw_gather_[s64]offset_s64(svbool_t pg, const uint32_t *base, svint64_t offsets) LDFF1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtendFirstFaulting(Vector<long> mask, uint* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1uw_gather_[u64]offset_s64(svbool_t pg, const uint32_t *base, svuint64_t offsets) LDFF1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorUInt32WithByteOffsetsZeroExtendFirstFaulting(Vector<long> mask, uint* address, Vector<ulong> offsets);

  /// <summary>svuint64_t svldff1uw_gather_[s64]offset_u64(svbool_t pg, const uint32_t *base, svint64_t offsets) LDFF1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtendFirstFaulting(Vector<ulong> mask, uint* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1uw_gather_[u64]offset_u64(svbool_t pg, const uint32_t *base, svuint64_t offsets) LDFF1W Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorUInt32WithByteOffsetsZeroExtendFirstFaulting(Vector<ulong> mask, uint* address, Vector<ulong> offsets);

  /// <summary>svint64_t svld1uw_gather_[s64]index_s64(svbool_t pg, const uint32_t *base, svint64_t indices) LD1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtend(Vector<long> mask, uint* address, Vector<long> indices);

  /// <summary>svint64_t svld1uw_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LD1W Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtend(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svld1uw_gather_[u64]index_s64(svbool_t pg, const uint32_t *base, svuint64_t indices) LD1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtend(Vector<long> mask, uint* address, Vector<ulong> indices);

  /// <summary>svuint64_t svld1uw_gather_[s64]index_u64(svbool_t pg, const uint32_t *base, svint64_t indices) LD1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtend(Vector<ulong> mask, uint* address, Vector<long> indices);

  /// <summary>svuint64_t svld1uw_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LD1W Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtend(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svld1uw_gather_[u64]index_u64(svbool_t pg, const uint32_t *base, svuint64_t indices) LD1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtend(Vector<ulong> mask, uint* address, Vector<ulong> indices);

  /// <summary>svint64_t svldff1uw_gather_[s64]index_s64(svbool_t pg, const uint32_t *base, svint64_t indices) LDFF1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<long> mask, uint* address, Vector<long> indices);

  /// <summary>svint64_t svldff1uw_gather[_u64base]_s64(svbool_t pg, svuint64_t bases) LDFF1W Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<long> mask, Vector<ulong> addresses);

  /// <summary>svint64_t svldff1uw_gather_[u64]index_s64(svbool_t pg, const uint32_t *base, svuint64_t indices) LDFF1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<long> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<long> mask, uint* address, Vector<ulong> indices);

  /// <summary>svuint64_t svldff1uw_gather_[s64]index_u64(svbool_t pg, const uint32_t *base, svint64_t indices) LDFF1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<ulong> mask, uint* address, Vector<long> indices);

  /// <summary>svuint64_t svldff1uw_gather[_u64base]_u64(svbool_t pg, svuint64_t bases) LDFF1W Zresult.D, Pg/Z, [Zbases.D, #0]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<ulong> mask, Vector<ulong> addresses);

  /// <summary>svuint64_t svldff1uw_gather_[u64]index_u64(svbool_t pg, const uint32_t *base, svuint64_t indices) LDFF1W Zresult.D, Pg/Z, [Xbase, Zindices.D, LSL #2]</summary>
  public static Vector<ulong> GatherVectorUInt32ZeroExtendFirstFaulting(Vector<ulong> mask, uint* address, Vector<ulong> indices);

  /// <summary>svfloat64_t svldff1_gather_s64]offset[_f64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<double> GatherVectorWithByteOffsetFirstFaulting(Vector<double> mask, double* address, Vector<long> offsets);

  /// <summary>svfloat64_t svldff1_gather_u64]offset[_f64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<double> GatherVectorWithByteOffsetFirstFaulting(Vector<double> mask, double* address, Vector<ulong> offsets);

  /// <summary>svint32_t svldff1_gather_s32]offset[_s32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorWithByteOffsetFirstFaulting(Vector<int> mask, int* address, Vector<int> offsets);

  /// <summary>svint32_t svldff1_gather_u32]offset[_s32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorWithByteOffsetFirstFaulting(Vector<int> mask, int* address, Vector<uint> offsets);

  /// <summary>svint64_t svldff1_gather_s64]offset[_s64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorWithByteOffsetFirstFaulting(Vector<long> mask, long* address, Vector<long> offsets);

  /// <summary>svint64_t svldff1_gather_u64]offset[_s64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorWithByteOffsetFirstFaulting(Vector<long> mask, long* address, Vector<ulong> offsets);

  /// <summary>svfloat32_t svldff1_gather_s32]offset[_f32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<float> GatherVectorWithByteOffsetFirstFaulting(Vector<float> mask, float* address, Vector<int> offsets);

  /// <summary>svfloat32_t svldff1_gather_u32]offset[_f32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<float> GatherVectorWithByteOffsetFirstFaulting(Vector<float> mask, float* address, Vector<uint> offsets);

  /// <summary>svuint32_t svldff1_gather_s32]offset[_u32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorWithByteOffsetFirstFaulting(Vector<uint> mask, uint* address, Vector<int> offsets);

  /// <summary>svuint32_t svldff1_gather_u32]offset[_u32 LDFF1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorWithByteOffsetFirstFaulting(Vector<uint> mask, uint* address, Vector<uint> offsets);

  /// <summary>svuint64_t svldff1_gather_s64]offset[_u64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorWithByteOffsetFirstFaulting(Vector<ulong> mask, ulong* address, Vector<long> offsets);

  /// <summary>svuint64_t svldff1_gather_u64]offset[_u64 LDFF1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorWithByteOffsetFirstFaulting(Vector<ulong> mask, ulong* address, Vector<ulong> offsets);

  /// <summary>svfloat64_t svld1_gather_s64]offset[_f64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<double> GatherVectorWithByteOffsets(Vector<double> mask, double* address, Vector<long> offsets);

  /// <summary>svfloat64_t svld1_gather_u64]offset[_f64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<double> GatherVectorWithByteOffsets(Vector<double> mask, double* address, Vector<ulong> offsets);

  /// <summary>svint32_t svld1_gather_s32]offset[_s32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<int> GatherVectorWithByteOffsets(Vector<int> mask, int* address, Vector<int> offsets);

  /// <summary>svint32_t svld1_gather_u32]offset[_s32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<int> GatherVectorWithByteOffsets(Vector<int> mask, int* address, Vector<uint> offsets);

  /// <summary>svint64_t svld1_gather_s64]offset[_s64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorWithByteOffsets(Vector<long> mask, long* address, Vector<long> offsets);

  /// <summary>svint64_t svld1_gather_u64]offset[_s64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<long> GatherVectorWithByteOffsets(Vector<long> mask, long* address, Vector<ulong> offsets);

  /// <summary>svfloat32_t svld1_gather_s32]offset[_f32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<float> GatherVectorWithByteOffsets(Vector<float> mask, float* address, Vector<int> offsets);

  /// <summary>svfloat32_t svld1_gather_u32]offset[_f32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<float> GatherVectorWithByteOffsets(Vector<float> mask, float* address, Vector<uint> offsets);

  /// <summary>svuint32_t svld1_gather_s32]offset[_u32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, SXTW]</summary>
  public static Vector<uint> GatherVectorWithByteOffsets(Vector<uint> mask, uint* address, Vector<int> offsets);

  /// <summary>svuint32_t svld1_gather_u32]offset[_u32 LD1W Zresult.S, Pg/Z, [Xbase, Zoffsets.S, UXTW]</summary>
  public static Vector<uint> GatherVectorWithByteOffsets(Vector<uint> mask, uint* address, Vector<uint> offsets);

  /// <summary>svuint64_t svld1_gather_s64]offset[_u64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorWithByteOffsets(Vector<ulong> mask, ulong* address, Vector<long> offsets);

  /// <summary>svuint64_t svld1_gather_u64]offset[_u64 LD1D Zresult.D, Pg/Z, [Xbase, Zoffsets.D]</summary>
  public static Vector<ulong> GatherVectorWithByteOffsets(Vector<ulong> mask, ulong* address, Vector<ulong> offsets);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<byte> mask, Vector<byte> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<double> mask, Vector<double> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<short> mask, Vector<short> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<int> mask, Vector<int> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<long> mask, Vector<long> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<sbyte> mask, Vector<sbyte> from);

  /// <summary>uint64_t svcntp_b8(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.B</summary>
  public static ulong GetActiveElementCount(Vector<float> mask, Vector<float> from);

  /// <summary>uint64_t svcntp_b16(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.H</summary>
  public static ulong GetActiveElementCount(Vector<ushort> mask, Vector<ushort> from);

  /// <summary>uint64_t svcntp_b32(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.S</summary>
  public static ulong GetActiveElementCount(Vector<uint> mask, Vector<uint> from);

  /// <summary>uint64_t svcntp_b64(svbool_t pg, svbool_t op) CNTP Xresult, Pg, Pop.D</summary>
  public static ulong GetActiveElementCount(Vector<ulong> mask, Vector<ulong> from);

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<byte> GetFfrByte();

  /// <summary>Call `Sve.GetFfrDouble()` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> GetFfrDouble();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<short> GetFfrInt16();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<int> GetFfrInt32();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<long> GetFfrInt64();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<sbyte> GetFfrSByte();

  /// <summary>Call `Sve.GetFfrSingle()` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> GetFfrSingle();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<ushort> GetFfrUInt16();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<uint> GetFfrUInt32();

  /// <summary>svbool_t svrdffr() RDFFR Presult.B</summary>
  public static Vector<ulong> GetFfrUInt64();

  /// <summary>svuint8_t svinsr_n_u8 INSR Ztied1.B, Wop2 INSR Ztied1.B, Bop2</summary>
  public static Vector<byte> InsertIntoShiftedVector(Vector<byte> left, byte right);

  /// <summary>svfloat64_t svinsr_n_f64 INSR Ztied1.D, Xop2 INSR Ztied1.D, Dop2</summary>
  public static Vector<double> InsertIntoShiftedVector(Vector<double> left, double right);

  /// <summary>svint16_t svinsr_n_s16 INSR Ztied1.H, Wop2 INSR Ztied1.H, Hop2</summary>
  public static Vector<short> InsertIntoShiftedVector(Vector<short> left, short right);

  /// <summary>svint32_t svinsr_n_s32 INSR Ztied1.S, Wop2 INSR Ztied1.S, Sop2</summary>
  public static Vector<int> InsertIntoShiftedVector(Vector<int> left, int right);

  /// <summary>svint64_t svinsr_n_s64 INSR Ztied1.D, Xop2 INSR Ztied1.D, Dop2</summary>
  public static Vector<long> InsertIntoShiftedVector(Vector<long> left, long right);

  /// <summary>svint8_t svinsr_n_s8 INSR Ztied1.B, Wop2 INSR Ztied1.B, Bop2</summary>
  public static Vector<sbyte> InsertIntoShiftedVector(Vector<sbyte> left, sbyte right);

  /// <summary>svfloat32_t svinsr_n_f32 INSR Ztied1.S, Wop2 INSR Ztied1.S, Sop2</summary>
  public static Vector<float> InsertIntoShiftedVector(Vector<float> left, float right);

  /// <summary>svuint16_t svinsr_n_u16 INSR Ztied1.H, Wop2 INSR Ztied1.H, Hop2</summary>
  public static Vector<ushort> InsertIntoShiftedVector(Vector<ushort> left, ushort right);

  /// <summary>svuint32_t svinsr_n_u32 INSR Ztied1.S, Wop2 INSR Ztied1.S, Sop2</summary>
  public static Vector<uint> InsertIntoShiftedVector(Vector<uint> left, uint right);

  /// <summary>svuint64_t svinsr_n_u64 INSR Ztied1.D, Xop2 INSR Ztied1.D, Dop2</summary>
  public static Vector<ulong> InsertIntoShiftedVector(Vector<ulong> left, ulong right);

  /// <summary>svuint8_t svcls[_s8]_m(svuint8_t inactive, svbool_t pg, svint8_t op) svuint8_t svcls[_s8]_x(svbool_t pg, svint8_t op) svuint8_t svcls[_s8]_z(svbool_t pg, svint8_t op) CLS Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> LeadingSignCount(Vector<sbyte> value);

  /// <summary>svuint16_t svcls[_s16]_m(svuint16_t inactive, svbool_t pg, svint16_t op) svuint16_t svcls[_s16]_x(svbool_t pg, svint16_t op) svuint16_t svcls[_s16]_z(svbool_t pg, svint16_t op) CLS Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> LeadingSignCount(Vector<short> value);

  /// <summary>svuint32_t svcls[_s32]_m(svuint32_t inactive, svbool_t pg, svint32_t op) svuint32_t svcls[_s32]_x(svbool_t pg, svint32_t op) svuint32_t svcls[_s32]_z(svbool_t pg, svint32_t op) CLS Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> LeadingSignCount(Vector<int> value);

  /// <summary>svuint64_t svcls[_s64]_m(svuint64_t inactive, svbool_t pg, svint64_t op) svuint64_t svcls[_s64]_x(svbool_t pg, svint64_t op) svuint64_t svcls[_s64]_z(svbool_t pg, svint64_t op) CLS Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> LeadingSignCount(Vector<long> value);

  /// <summary>svuint8_t svclz[_s8]_m(svuint8_t inactive, svbool_t pg, svint8_t op) svuint8_t svclz[_s8]_x(svbool_t pg, svint8_t op) svuint8_t svclz[_s8]_z(svbool_t pg, svint8_t op) CLZ Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> LeadingZeroCount(Vector<sbyte> value);

  /// <summary>svuint8_t svclz[_u8]_m(svuint8_t inactive, svbool_t pg, svuint8_t op) svuint8_t svclz[_u8]_x(svbool_t pg, svuint8_t op) svuint8_t svclz[_u8]_z(svbool_t pg, svuint8_t op) CLZ Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> LeadingZeroCount(Vector<byte> value);

  /// <summary>svuint16_t svclz[_s16]_m(svuint16_t inactive, svbool_t pg, svint16_t op) svuint16_t svclz[_s16]_x(svbool_t pg, svint16_t op) svuint16_t svclz[_s16]_z(svbool_t pg, svint16_t op) CLZ Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> LeadingZeroCount(Vector<short> value);

  /// <summary>svuint16_t svclz[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svclz[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svclz[_u16]_z(svbool_t pg, svuint16_t op) CLZ Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> LeadingZeroCount(Vector<ushort> value);

  /// <summary>svuint32_t svclz[_s32]_m(svuint32_t inactive, svbool_t pg, svint32_t op) svuint32_t svclz[_s32]_x(svbool_t pg, svint32_t op) svuint32_t svclz[_s32]_z(svbool_t pg, svint32_t op) CLZ Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> LeadingZeroCount(Vector<int> value);

  /// <summary>svuint32_t svclz[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svclz[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svclz[_u32]_z(svbool_t pg, svuint32_t op) CLZ Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> LeadingZeroCount(Vector<uint> value);

  /// <summary>svuint64_t svclz[_s64]_m(svuint64_t inactive, svbool_t pg, svint64_t op) svuint64_t svclz[_s64]_x(svbool_t pg, svint64_t op) svuint64_t svclz[_s64]_z(svbool_t pg, svint64_t op) CLZ Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> LeadingZeroCount(Vector<long> value);

  /// <summary>svuint64_t svclz[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svclz[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svclz[_u64]_z(svbool_t pg, svuint64_t op) CLZ Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> LeadingZeroCount(Vector<ulong> value);

  /// <summary>svuint8_t svld1_u8 LD1B Zresult.B, Pg/Z, [Xarray, Xindex] LD1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<byte> LoadVector(Vector<byte> mask, byte* address);

  /// <summary>svfloat64_t svld1_f64 LD1D Zresult.D, Pg/Z, [Xarray, Xindex, LSL #3] LD1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<double> LoadVector(Vector<double> mask, double* address);

  /// <summary>svint16_t svld1_s16 LD1H Zresult.H, Pg/Z, [Xarray, Xindex, LSL #1] LD1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVector(Vector<short> mask, short* address);

  /// <summary>svint32_t svld1_s32 LD1W Zresult.S, Pg/Z, [Xarray, Xindex, LSL #2] LD1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVector(Vector<int> mask, int* address);

  /// <summary>svint64_t svld1_s64 LD1D Zresult.D, Pg/Z, [Xarray, Xindex, LSL #3] LD1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVector(Vector<long> mask, long* address);

  /// <summary>svint8_t svld1_s8 LD1B Zresult.B, Pg/Z, [Xarray, Xindex] LD1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<sbyte> LoadVector(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32_t svld1_f32 LD1W Zresult.S, Pg/Z, [Xarray, Xindex, LSL #2] LD1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<float> LoadVector(Vector<float> mask, float* address);

  /// <summary>svuint16_t svld1_u16 LD1H Zresult.H, Pg/Z, [Xarray, Xindex, LSL #1] LD1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVector(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32_t svld1_u32 LD1W Zresult.S, Pg/Z, [Xarray, Xindex, LSL #2] LD1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVector(Vector<uint> mask, uint* address);

  /// <summary>svuint64_t svld1_u64 LD1D Zresult.D, Pg/Z, [Xarray, Xindex, LSL #3] LD1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVector(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8_t svld1rq_u8 LD1RQB Zresult.B, Pg/Z, [Xbase, #0]</summary>
  public static Vector<byte> LoadVector128AndReplicateToVector(Vector<byte> mask, byte* address);

  /// <summary>svfloat64_t svld1rq_f64 LD1RQD Zresult.D, Pg/Z, [Xbase, #0]</summary>
  public static Vector<double> LoadVector128AndReplicateToVector(Vector<double> mask, double* address);

  /// <summary>svint16_t svld1rq_s16 LD1RQH Zresult.H, Pg/Z, [Xbase, #0]</summary>
  public static Vector<short> LoadVector128AndReplicateToVector(Vector<short> mask, short* address);

  /// <summary>svint32_t svld1rq_s32 LD1RQW Zresult.S, Pg/Z, [Xbase, #0]</summary>
  public static Vector<int> LoadVector128AndReplicateToVector(Vector<int> mask, int* address);

  /// <summary>svint64_t svld1rq_s64 LD1RQD Zresult.D, Pg/Z, [Xbase, #0]</summary>
  public static Vector<long> LoadVector128AndReplicateToVector(Vector<long> mask, long* address);

  /// <summary>svint8_t svld1rq_s8 LD1RQB Zresult.B, Pg/Z, [Xbase, #0]</summary>
  public static Vector<sbyte> LoadVector128AndReplicateToVector(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32_t svld1rq_f32 LD1RQW Zresult.S, Pg/Z, [Xbase, #0]</summary>
  public static Vector<float> LoadVector128AndReplicateToVector(Vector<float> mask, float* address);

  /// <summary>svuint16_t svld1rq_u16 LD1RQH Zresult.H, Pg/Z, [Xbase, #0]</summary>
  public static Vector<ushort> LoadVector128AndReplicateToVector(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32_t svld1rq_u32 LD1RQW Zresult.S, Pg/Z, [Xbase, #0]</summary>
  public static Vector<uint> LoadVector128AndReplicateToVector(Vector<uint> mask, uint* address);

  /// <summary>svuint64_t svld1rq_u64 LD1RQD Zresult.D, Pg/Z, [Xbase, #0]</summary>
  public static Vector<ulong> LoadVector128AndReplicateToVector(Vector<ulong> mask, ulong* address);

  /// <summary>svint16_t svldnf1ub_s16(svbool_t pg, const uint8_t *base) LDNF1B Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorByteNonFaultingZeroExtendToInt16(Vector<short> mask, byte* address);

  /// <summary>svint32_t svldnf1ub_s32(svbool_t pg, const uint8_t *base) LDNF1B Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorByteNonFaultingZeroExtendToInt32(Vector<int> mask, byte* address);

  /// <summary>svint64_t svldnf1ub_s64(svbool_t pg, const uint8_t *base) LDNF1B Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorByteNonFaultingZeroExtendToInt64(Vector<long> mask, byte* address);

  /// <summary>svuint16_t svldnf1ub_u16(svbool_t pg, const uint8_t *base) LDNF1B Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorByteNonFaultingZeroExtendToUInt16(Vector<ushort> mask, byte* address);

  /// <summary>svuint32_t svldnf1ub_u32(svbool_t pg, const uint8_t *base) LDNF1B Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorByteNonFaultingZeroExtendToUInt32(Vector<uint> mask, byte* address);

  /// <summary>svuint64_t svldnf1ub_u64(svbool_t pg, const uint8_t *base) LDNF1B Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorByteNonFaultingZeroExtendToUInt64(Vector<ulong> mask, byte* address);

  /// <summary>svint16_t svldff1ub_s16(svbool_t pg, const uint8_t *base) LDFF1B Zresult.H, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<short> LoadVectorByteZeroExtendFirstFaulting(Vector<short> mask, byte* address);

  /// <summary>svint32_t svldff1ub_s32(svbool_t pg, const uint8_t *base) LDFF1B Zresult.S, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<int> LoadVectorByteZeroExtendFirstFaulting(Vector<int> mask, byte* address);

  /// <summary>svint64_t svldff1ub_s64(svbool_t pg, const uint8_t *base) LDFF1B Zresult.D, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<long> LoadVectorByteZeroExtendFirstFaulting(Vector<long> mask, byte* address);

  /// <summary>svuint16_t svldff1ub_u16(svbool_t pg, const uint8_t *base) LDFF1B Zresult.H, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<ushort> LoadVectorByteZeroExtendFirstFaulting(Vector<ushort> mask, byte* address);

  /// <summary>svuint32_t svldff1ub_u32(svbool_t pg, const uint8_t *base) LDFF1B Zresult.S, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<uint> LoadVectorByteZeroExtendFirstFaulting(Vector<uint> mask, byte* address);

  /// <summary>svuint64_t svldff1ub_u64(svbool_t pg, const uint8_t *base) LDFF1B Zresult.D, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<ulong> LoadVectorByteZeroExtendFirstFaulting(Vector<ulong> mask, byte* address);

  /// <summary>svint16_t svld1ub_s16(svbool_t pg, const uint8_t *base) LD1B Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorByteZeroExtendToInt16(Vector<short> mask, byte* address);

  /// <summary>svint32_t svld1ub_s32(svbool_t pg, const uint8_t *base) LD1B Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorByteZeroExtendToInt32(Vector<int> mask, byte* address);

  /// <summary>svint64_t svld1ub_s64(svbool_t pg, const uint8_t *base) LD1B Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorByteZeroExtendToInt64(Vector<long> mask, byte* address);

  /// <summary>svuint16_t svld1ub_u16(svbool_t pg, const uint8_t *base) LD1B Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorByteZeroExtendToUInt16(Vector<ushort> mask, byte* address);

  /// <summary>svuint32_t svld1ub_u32(svbool_t pg, const uint8_t *base) LD1B Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorByteZeroExtendToUInt32(Vector<uint> mask, byte* address);

  /// <summary>svuint64_t svld1ub_u64(svbool_t pg, const uint8_t *base) LD1B Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorByteZeroExtendToUInt64(Vector<ulong> mask, byte* address);

  /// <summary>svint32_t svldnf1sh_s32(svbool_t pg, const int16_t *base) LDNF1SH Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorInt16NonFaultingSignExtendToInt32(Vector<int> mask, short* address);

  /// <summary>svint64_t svldnf1sh_s64(svbool_t pg, const int16_t *base) LDNF1SH Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorInt16NonFaultingSignExtendToInt64(Vector<long> mask, short* address);

  /// <summary>svuint32_t svldnf1sh_u32(svbool_t pg, const int16_t *base) LDNF1SH Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorInt16NonFaultingSignExtendToUInt32(Vector<uint> mask, short* address);

  /// <summary>svuint64_t svldnf1sh_u64(svbool_t pg, const int16_t *base) LDNF1SH Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorInt16NonFaultingSignExtendToUInt64(Vector<ulong> mask, short* address);

  /// <summary>svint32_t svldff1sh_s32(svbool_t pg, const int16_t *base) LDFF1SH Zresult.S, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<int> LoadVectorInt16SignExtendFirstFaulting(Vector<int> mask, short* address);

  /// <summary>svint64_t svldff1sh_s64(svbool_t pg, const int16_t *base) LDFF1SH Zresult.D, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<long> LoadVectorInt16SignExtendFirstFaulting(Vector<long> mask, short* address);

  /// <summary>svuint32_t svldff1sh_u32(svbool_t pg, const int16_t *base) LDFF1SH Zresult.S, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<uint> LoadVectorInt16SignExtendFirstFaulting(Vector<uint> mask, short* address);

  /// <summary>svuint64_t svldff1sh_u64(svbool_t pg, const int16_t *base) LDFF1SH Zresult.D, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<ulong> LoadVectorInt16SignExtendFirstFaulting(Vector<ulong> mask, short* address);

  /// <summary>svint32_t svld1sh_s32(svbool_t pg, const int16_t *base) LD1SH Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorInt16SignExtendToInt32(Vector<int> mask, short* address);

  /// <summary>svint64_t svld1sh_s64(svbool_t pg, const int16_t *base) LD1SH Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorInt16SignExtendToInt64(Vector<long> mask, short* address);

  /// <summary>svuint32_t svld1sh_u32(svbool_t pg, const int16_t *base) LD1SH Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorInt16SignExtendToUInt32(Vector<uint> mask, short* address);

  /// <summary>svuint64_t svld1sh_u64(svbool_t pg, const int16_t *base) LD1SH Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorInt16SignExtendToUInt64(Vector<ulong> mask, short* address);

  /// <summary>svint64_t svldnf1sw_s64(svbool_t pg, const int32_t *base) LDNF1SW Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorInt32NonFaultingSignExtendToInt64(Vector<long> mask, int* address);

  /// <summary>svuint64_t svldnf1sw_u64(svbool_t pg, const int32_t *base) LDNF1SW Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorInt32NonFaultingSignExtendToUInt64(Vector<ulong> mask, int* address);

  /// <summary>svint64_t svldff1sw_s64(svbool_t pg, const int32_t *base) LDFF1SW Zresult.D, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<long> LoadVectorInt32SignExtendFirstFaulting(Vector<long> mask, int* address);

  /// <summary>svuint64_t svldff1sw_u64(svbool_t pg, const int32_t *base) LDFF1SW Zresult.D, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<ulong> LoadVectorInt32SignExtendFirstFaulting(Vector<ulong> mask, int* address);

  /// <summary>svint64_t svld1sw_s64(svbool_t pg, const int32_t *base) LD1SW Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorInt32SignExtendToInt64(Vector<long> mask, int* address);

  /// <summary>svuint64_t svld1sw_u64(svbool_t pg, const int32_t *base) LD1SW Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorInt32SignExtendToUInt64(Vector<ulong> mask, int* address);

  /// <summary>svuint8_t svldnf1_u8 LDNF1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<byte> LoadVectorNonFaulting(Vector<byte> mask, byte* address);

  /// <summary>svfloat64_t svldnf1_f64 LDNF1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<double> LoadVectorNonFaulting(Vector<double> mask, double* address);

  /// <summary>svint16_t svldnf1_s16 LDNF1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorNonFaulting(Vector<short> mask, short* address);

  /// <summary>svint32_t svldnf1_s32 LDNF1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorNonFaulting(Vector<int> mask, int* address);

  /// <summary>svint64_t svldnf1_s64 LDNF1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorNonFaulting(Vector<long> mask, long* address);

  /// <summary>svint8_t svldnf1_s8 LDNF1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<sbyte> LoadVectorNonFaulting(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32_t svldnf1_f32 LDNF1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<float> LoadVectorNonFaulting(Vector<float> mask, float* address);

  /// <summary>svuint16_t svldnf1_u16 LDNF1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorNonFaulting(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32_t svldnf1_u32 LDNF1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorNonFaulting(Vector<uint> mask, uint* address);

  /// <summary>svuint64_t svldnf1_u64 LDNF1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorNonFaulting(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8_t svldnt1_u8 LDNT1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<byte> LoadVectorNonTemporal(Vector<byte> mask, byte* address);

  /// <summary>svfloat64_t svldnt1_f64 LDNT1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<double> LoadVectorNonTemporal(Vector<double> mask, double* address);

  /// <summary>svint16_t svldnt1_s16 LDNT1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorNonTemporal(Vector<short> mask, short* address);

  /// <summary>svint32_t svldnt1_s32 LDNT1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorNonTemporal(Vector<int> mask, int* address);

  /// <summary>svint64_t svldnt1_s64 LDNT1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorNonTemporal(Vector<long> mask, long* address);

  /// <summary>svint8_t svldnt1_s8 LDNT1B Zresult.B, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<sbyte> LoadVectorNonTemporal(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32_t svldnt1_f32 LDNT1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<float> LoadVectorNonTemporal(Vector<float> mask, float* address);

  /// <summary>svuint16_t svldnt1_u16 LDNT1H Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorNonTemporal(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32_t svldnt1_u32 LDNT1W Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorNonTemporal(Vector<uint> mask, uint* address);

  /// <summary>svuint64_t svldnt1_u64 LDNT1D Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorNonTemporal(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8_t svldff1_u8 LDFF1B Zresult.B, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<byte> LoadVectorFirstFaulting(Vector<byte> mask, byte* address);

  /// <summary>svfloat64_t svldff1_f64 LDFF1D Zresult.D, Pg/Z, [Xbase, XZR, LSL #3]</summary>
  public static Vector<double> LoadVectorFirstFaulting(Vector<double> mask, double* address);

  /// <summary>svint16_t svldff1_s16 LDFF1H Zresult.H, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<short> LoadVectorFirstFaulting(Vector<short> mask, short* address);

  /// <summary>svint32_t svldff1_s32 LDFF1W Zresult.S, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<int> LoadVectorFirstFaulting(Vector<int> mask, int* address);

  /// <summary>svint64_t svldff1_s64 LDFF1D Zresult.D, Pg/Z, [Xbase, XZR, LSL #3]</summary>
  public static Vector<long> LoadVectorFirstFaulting(Vector<long> mask, long* address);

  /// <summary>svint8_t svldff1_s8 LDFF1B Zresult.B, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<sbyte> LoadVectorFirstFaulting(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32_t svldff1_f32 LDFF1W Zresult.S, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<float> LoadVectorFirstFaulting(Vector<float> mask, float* address);

  /// <summary>svuint16_t svldff1_u16 LDFF1H Zresult.H, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<ushort> LoadVectorFirstFaulting(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32_t svldff1_u32 LDFF1W Zresult.S, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<uint> LoadVectorFirstFaulting(Vector<uint> mask, uint* address);

  /// <summary>svuint64_t svldff1_u64 LDFF1D Zresult.D, Pg/Z, [Xbase, XZR, LSL #3]</summary>
  public static Vector<ulong> LoadVectorFirstFaulting(Vector<ulong> mask, ulong* address);

  /// <summary>svint16_t svldnf1sb_s16(svbool_t pg, const int8_t *base) LDNF1SB Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorSByteNonFaultingSignExtendToInt16(Vector<short> mask, sbyte* address);

  /// <summary>svint32_t svldnf1sb_s32(svbool_t pg, const int8_t *base) LDNF1SB Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorSByteNonFaultingSignExtendToInt32(Vector<int> mask, sbyte* address);

  /// <summary>svint64_t svldnf1sb_s64(svbool_t pg, const int8_t *base) LDNF1SB Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorSByteNonFaultingSignExtendToInt64(Vector<long> mask, sbyte* address);

  /// <summary>svuint16_t svldnf1sb_u16(svbool_t pg, const int8_t *base) LDNF1SB Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorSByteNonFaultingSignExtendToUInt16(Vector<ushort> mask, sbyte* address);

  /// <summary>svuint32_t svldnf1sb_u32(svbool_t pg, const int8_t *base) LDNF1SB Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorSByteNonFaultingSignExtendToUInt32(Vector<uint> mask, sbyte* address);

  /// <summary>svuint64_t svldnf1sb_u64(svbool_t pg, const int8_t *base) LDNF1SB Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorSByteNonFaultingSignExtendToUInt64(Vector<ulong> mask, sbyte* address);

  /// <summary>svint16_t svldff1sb_s16(svbool_t pg, const int8_t *base) LDFF1SB Zresult.H, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<short> LoadVectorSByteSignExtendFirstFaulting(Vector<short> mask, sbyte* address);

  /// <summary>svint32_t svldff1sb_s32(svbool_t pg, const int8_t *base) LDFF1SB Zresult.S, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<int> LoadVectorSByteSignExtendFirstFaulting(Vector<int> mask, sbyte* address);

  /// <summary>svint64_t svldff1sb_s64(svbool_t pg, const int8_t *base) LDFF1SB Zresult.D, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<long> LoadVectorSByteSignExtendFirstFaulting(Vector<long> mask, sbyte* address);

  /// <summary>svuint16_t svldff1sb_u16(svbool_t pg, const int8_t *base) LDFF1SB Zresult.H, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<ushort> LoadVectorSByteSignExtendFirstFaulting(Vector<ushort> mask, sbyte* address);

  /// <summary>svuint32_t svldff1sb_u32(svbool_t pg, const int8_t *base) LDFF1SB Zresult.S, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<uint> LoadVectorSByteSignExtendFirstFaulting(Vector<uint> mask, sbyte* address);

  /// <summary>svuint64_t svldff1sb_u64(svbool_t pg, const int8_t *base) LDFF1SB Zresult.D, Pg/Z, [Xbase, XZR]</summary>
  public static Vector<ulong> LoadVectorSByteSignExtendFirstFaulting(Vector<ulong> mask, sbyte* address);

  /// <summary>svint16_t svld1sb_s16(svbool_t pg, const int8_t *base) LD1SB Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<short> LoadVectorSByteSignExtendToInt16(Vector<short> mask, sbyte* address);

  /// <summary>svint32_t svld1sb_s32(svbool_t pg, const int8_t *base) LD1SB Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorSByteSignExtendToInt32(Vector<int> mask, sbyte* address);

  /// <summary>svint64_t svld1sb_s64(svbool_t pg, const int8_t *base) LD1SB Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorSByteSignExtendToInt64(Vector<long> mask, sbyte* address);

  /// <summary>svuint16_t svld1sb_u16(svbool_t pg, const int8_t *base) LD1SB Zresult.H, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ushort> LoadVectorSByteSignExtendToUInt16(Vector<ushort> mask, sbyte* address);

  /// <summary>svuint32_t svld1sb_u32(svbool_t pg, const int8_t *base) LD1SB Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorSByteSignExtendToUInt32(Vector<uint> mask, sbyte* address);

  /// <summary>svuint64_t svld1sb_u64(svbool_t pg, const int8_t *base) LD1SB Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorSByteSignExtendToUInt64(Vector<ulong> mask, sbyte* address);

  /// <summary>svint32_t svldnf1uh_s32(svbool_t pg, const uint16_t *base) LDNF1H Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorUInt16NonFaultingZeroExtendToInt32(Vector<int> mask, ushort* address);

  /// <summary>svint64_t svldnf1uh_s64(svbool_t pg, const uint16_t *base) LDNF1H Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorUInt16NonFaultingZeroExtendToInt64(Vector<long> mask, ushort* address);

  /// <summary>svuint32_t svldnf1uh_u32(svbool_t pg, const uint16_t *base) LDNF1H Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorUInt16NonFaultingZeroExtendToUInt32(Vector<uint> mask, ushort* address);

  /// <summary>svuint64_t svldnf1uh_u64(svbool_t pg, const uint16_t *base) LDNF1H Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorUInt16NonFaultingZeroExtendToUInt64(Vector<ulong> mask, ushort* address);

  /// <summary>svint32_t svldff1uh_s32(svbool_t pg, const uint16_t *base) LDFF1H Zresult.S, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<int> LoadVectorUInt16ZeroExtendFirstFaulting(Vector<int> mask, ushort* address);

  /// <summary>svint64_t svldff1uh_s64(svbool_t pg, const uint16_t *base) LDFF1H Zresult.D, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<long> LoadVectorUInt16ZeroExtendFirstFaulting(Vector<long> mask, ushort* address);

  /// <summary>svuint32_t svldff1uh_u32(svbool_t pg, const uint16_t *base) LDFF1H Zresult.S, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<uint> LoadVectorUInt16ZeroExtendFirstFaulting(Vector<uint> mask, ushort* address);

  /// <summary>svuint64_t svldff1uh_u64(svbool_t pg, const uint16_t *base) LDFF1H Zresult.D, Pg/Z, [Xbase, XZR, LSL #1]</summary>
  public static Vector<ulong> LoadVectorUInt16ZeroExtendFirstFaulting(Vector<ulong> mask, ushort* address);

  /// <summary>svint32_t svld1uh_s32(svbool_t pg, const uint16_t *base) LD1H Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<int> LoadVectorUInt16ZeroExtendToInt32(Vector<int> mask, ushort* address);

  /// <summary>svint64_t svld1uh_s64(svbool_t pg, const uint16_t *base) LD1H Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorUInt16ZeroExtendToInt64(Vector<long> mask, ushort* address);

  /// <summary>svuint32_t svld1uh_u32(svbool_t pg, const uint16_t *base) LD1H Zresult.S, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<uint> LoadVectorUInt16ZeroExtendToUInt32(Vector<uint> mask, ushort* address);

  /// <summary>svuint64_t svld1uh_u64(svbool_t pg, const uint16_t *base) LD1H Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorUInt16ZeroExtendToUInt64(Vector<ulong> mask, ushort* address);

  /// <summary>svint64_t svldnf1uw_s64(svbool_t pg, const uint32_t *base) LDNF1W Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorUInt32NonFaultingZeroExtendToInt64(Vector<long> mask, uint* address);

  /// <summary>svuint64_t svldnf1uw_u64(svbool_t pg, const uint32_t *base) LDNF1W Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorUInt32NonFaultingZeroExtendToUInt64(Vector<ulong> mask, uint* address);

  /// <summary>svint64_t svldff1uw_s64(svbool_t pg, const uint32_t *base) LDFF1W Zresult.D, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<long> LoadVectorUInt32ZeroExtendFirstFaulting(Vector<long> mask, uint* address);

  /// <summary>svuint64_t svldff1uw_u64(svbool_t pg, const uint32_t *base) LDFF1W Zresult.D, Pg/Z, [Xbase, XZR, LSL #2]</summary>
  public static Vector<ulong> LoadVectorUInt32ZeroExtendFirstFaulting(Vector<ulong> mask, uint* address);

  /// <summary>svint64_t svld1uw_s64(svbool_t pg, const uint32_t *base) LD1W Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<long> LoadVectorUInt32ZeroExtendToInt64(Vector<long> mask, uint* address);

  /// <summary>svuint64_t svld1uw_u64(svbool_t pg, const uint32_t *base) LD1W Zresult.D, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static Vector<ulong> LoadVectorUInt32ZeroExtendToUInt64(Vector<ulong> mask, uint* address);

  /// <summary>svuint8x2_t svld2_u8 LD2B {Zresult0.B, Zresult1.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<byte>,Vector<byte>> Load2xVectorAndUnzip(Vector<byte> mask, byte* address);

  /// <summary>svfloat64x2_t svld2_f64 LD2D {Zresult0.D, Zresult1.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<double>,Vector<double>> Load2xVectorAndUnzip(Vector<double> mask, double* address);

  /// <summary>svint16x2_t svld2_s16 LD2H {Zresult0.H, Zresult1.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<short>,Vector<short>> Load2xVectorAndUnzip(Vector<short> mask, short* address);

  /// <summary>svint32x2_t svld2_s32 LD2W {Zresult0.S, Zresult1.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<int>,Vector<int>> Load2xVectorAndUnzip(Vector<int> mask, int* address);

  /// <summary>svint64x2_t svld2_s64 LD2D {Zresult0.D, Zresult1.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<long>,Vector<long>> Load2xVectorAndUnzip(Vector<long> mask, long* address);

  /// <summary>svint8x2_t svld2_s8 LD2B {Zresult0.B, Zresult1.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<sbyte>,Vector<sbyte>> Load2xVectorAndUnzip(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32x2_t svld2_f32 LD2W {Zresult0.S, Zresult1.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<float>,Vector<float>> Load2xVectorAndUnzip(Vector<float> mask, float* address);

  /// <summary>svuint16x2_t svld2_u16 LD2H {Zresult0.H, Zresult1.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ushort>,Vector<ushort>> Load2xVectorAndUnzip(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32x2_t svld2_u32 LD2W {Zresult0.S, Zresult1.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<uint>,Vector<uint>> Load2xVectorAndUnzip(Vector<uint> mask, uint* address);

  /// <summary>svuint64x2_t svld2_u64 LD2D {Zresult0.D, Zresult1.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ulong>,Vector<ulong>> Load2xVectorAndUnzip(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8x3_t svld3_u8 LD3B {Zresult0.B - Zresult2.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<byte>,Vector<byte>,Vector<byte>> Load3xVectorAndUnzip(Vector<byte> mask, byte* address);

  /// <summary>svfloat64x3_t svld3_f64 LD3D {Zresult0.D - Zresult2.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<double>,Vector<double>,Vector<double>> Load3xVectorAndUnzip(Vector<double> mask, double* address);

  /// <summary>svint16x3_t svld3_s16 LD3H {Zresult0.H - Zresult2.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<short>,Vector<short>,Vector<short>> Load3xVectorAndUnzip(Vector<short> mask, short* address);

  /// <summary>svint32x3_t svld3_s32 LD3W {Zresult0.S - Zresult2.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<int>,Vector<int>,Vector<int>> Load3xVectorAndUnzip(Vector<int> mask, int* address);

  /// <summary>svint64x3_t svld3_s64 LD3D {Zresult0.D - Zresult2.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<long>,Vector<long>,Vector<long>> Load3xVectorAndUnzip(Vector<long> mask, long* address);

  /// <summary>svint8x3_t svld3_s8 LD3B {Zresult0.B - Zresult2.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<sbyte>,Vector<sbyte>,Vector<sbyte>> Load3xVectorAndUnzip(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32x3_t svld3_f32 LD3W {Zresult0.S - Zresult2.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<float>,Vector<float>,Vector<float>> Load3xVectorAndUnzip(Vector<float> mask, float* address);

  /// <summary>svuint16x3_t svld3_u16 LD3H {Zresult0.H - Zresult2.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ushort>,Vector<ushort>,Vector<ushort>> Load3xVectorAndUnzip(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32x3_t svld3_u32 LD3W {Zresult0.S - Zresult2.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<uint>,Vector<uint>,Vector<uint>> Load3xVectorAndUnzip(Vector<uint> mask, uint* address);

  /// <summary>svuint64x3_t svld3_u64 LD3D {Zresult0.D - Zresult2.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ulong>,Vector<ulong>,Vector<ulong>> Load3xVectorAndUnzip(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8x4_t svld4_u8 LD4B {Zresult0.B - Zresult3.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<byte>,Vector<byte>,Vector<byte>,Vector<byte>> Load4xVectorAndUnzip(Vector<byte> mask, byte* address);

  /// <summary>svfloat64x4_t svld4_f64 LD4D {Zresult0.D - Zresult3.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<double>,Vector<double>,Vector<double>,Vector<double>> Load4xVectorAndUnzip(Vector<double> mask, double* address);

  /// <summary>svint16x4_t svld4_s16 LD4H {Zresult0.H - Zresult3.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<short>,Vector<short>,Vector<short>,Vector<short>> Load4xVectorAndUnzip(Vector<short> mask, short* address);

  /// <summary>svint32x4_t svld4_s32 LD4W {Zresult0.S - Zresult3.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<int>,Vector<int>,Vector<int>,Vector<int>> Load4xVectorAndUnzip(Vector<int> mask, int* address);

  /// <summary>svint64x4_t svld4_s64 LD4D {Zresult0.D - Zresult3.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<long>,Vector<long>,Vector<long>,Vector<long>> Load4xVectorAndUnzip(Vector<long> mask, long* address);

  /// <summary>svint8x4_t svld4_s8 LD4B {Zresult0.B - Zresult3.B}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<sbyte>,Vector<sbyte>,Vector<sbyte>,Vector<sbyte>> Load4xVectorAndUnzip(Vector<sbyte> mask, sbyte* address);

  /// <summary>svfloat32x4_t svld4_f32 LD4W {Zresult0.S - Zresult3.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<float>,Vector<float>,Vector<float>,Vector<float>> Load4xVectorAndUnzip(Vector<float> mask, float* address);

  /// <summary>svuint16x4_t svld4_u16 LD4H {Zresult0.H - Zresult3.H}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ushort>,Vector<ushort>,Vector<ushort>,Vector<ushort>> Load4xVectorAndUnzip(Vector<ushort> mask, ushort* address);

  /// <summary>svuint32x4_t svld4_u32 LD4W {Zresult0.S - Zresult3.S}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<uint>,Vector<uint>,Vector<uint>,Vector<uint>> Load4xVectorAndUnzip(Vector<uint> mask, uint* address);

  /// <summary>svuint64x4_t svld4_u64 LD4D {Zresult0.D - Zresult3.D}, Pg/Z, [Xbase, #0, MUL VL]</summary>
  public static ValueTuple<Vector<ulong>,Vector<ulong>,Vector<ulong>,Vector<ulong>> Load4xVectorAndUnzip(Vector<ulong> mask, ulong* address);

  /// <summary>svuint8_t svmax[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmax[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmax[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UMAX Ztied1.B, Pg/M, Ztied1.B, Zop2.B UMAX Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<byte> Max(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svmax[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmax[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmax[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMAX Ztied1.D, Pg/M, Ztied1.D, Zop2.D FMAX Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<double> Max(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svmax[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmax[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmax[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SMAX Ztied1.H, Pg/M, Ztied1.H, Zop2.H SMAX Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<short> Max(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmax[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmax[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmax[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SMAX Ztied1.S, Pg/M, Ztied1.S, Zop2.S SMAX Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<int> Max(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmax[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmax[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmax[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SMAX Ztied1.D, Pg/M, Ztied1.D, Zop2.D SMAX Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<long> Max(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmax[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmax[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmax[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SMAX Ztied1.B, Pg/M, Ztied1.B, Zop2.B SMAX Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<sbyte> Max(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svmax[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmax[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmax[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMAX Ztied1.S, Pg/M, Ztied1.S, Zop2.S FMAX Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<float> Max(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svmax[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmax[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmax[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UMAX Ztied1.H, Pg/M, Ztied1.H, Zop2.H UMAX Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<ushort> Max(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmax[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmax[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmax[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UMAX Ztied1.S, Pg/M, Ztied1.S, Zop2.S UMAX Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<uint> Max(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmax[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmax[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmax[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UMAX Ztied1.D, Pg/M, Ztied1.D, Zop2.D UMAX Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<ulong> Max(Vector<ulong> left, Vector<ulong> right);

  /// <summary>uint8_t svmaxv_u8 UMAXV Bresult, Pg, Zop.B</summary>
  public static Vector<byte> MaxAcross(Vector<byte> value);

  /// <summary>float64_t svmaxv_f64 FMAXV Dresult, Pg, Zop.D</summary>
  public static Vector<double> MaxAcross(Vector<double> value);

  /// <summary>int16_t svmaxv_s16 SMAXV Hresult, Pg, Zop.H</summary>
  public static Vector<short> MaxAcross(Vector<short> value);

  /// <summary>int32_t svmaxv_s32 SMAXV Sresult, Pg, Zop.S</summary>
  public static Vector<int> MaxAcross(Vector<int> value);

  /// <summary>int64_t svmaxv_s64 SMAXV Dresult, Pg, Zop.D</summary>
  public static Vector<long> MaxAcross(Vector<long> value);

  /// <summary>int8_t svmaxv_s8 SMAXV Bresult, Pg, Zop.B</summary>
  public static Vector<sbyte> MaxAcross(Vector<sbyte> value);

  /// <summary>float32_t svmaxv_f32 FMAXV Sresult, Pg, Zop.S</summary>
  public static Vector<float> MaxAcross(Vector<float> value);

  /// <summary>uint16_t svmaxv_u16 UMAXV Hresult, Pg, Zop.H</summary>
  public static Vector<ushort> MaxAcross(Vector<ushort> value);

  /// <summary>uint32_t svmaxv_u32 UMAXV Sresult, Pg, Zop.S</summary>
  public static Vector<uint> MaxAcross(Vector<uint> value);

  /// <summary>uint64_t svmaxv_u64 UMAXV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> MaxAcross(Vector<ulong> value);

  /// <summary>svfloat64_t svmaxnm[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmaxnm[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmaxnm[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMAXNM Ztied1.D, Pg/M, Ztied1.D, Zop2.D FMAXNM Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<double> MaxNumber(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svmaxnm[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmaxnm[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmaxnm[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMAXNM Ztied1.S, Pg/M, Ztied1.S, Zop2.S FMAXNM Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<float> MaxNumber(Vector<float> left, Vector<float> right);

  /// <summary>float64_t svmaxnmv_f64 FMAXNMV Dresult, Pg, Zop.D</summary>
  public static Vector<double> MaxNumberAcross(Vector<double> value);

  /// <summary>float32_t svmaxnmv_f32 FMAXNMV Sresult, Pg, Zop.S</summary>
  public static Vector<float> MaxNumberAcross(Vector<float> value);

  /// <summary>svuint8_t svmin[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmin[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmin[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) UMIN Ztied1.B, Pg/M, Ztied1.B, Zop2.B UMIN Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<byte> Min(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svmin[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmin[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmin[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMIN Ztied1.D, Pg/M, Ztied1.D, Zop2.D FMIN Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<double> Min(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svmin[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmin[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmin[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SMIN Ztied1.H, Pg/M, Ztied1.H, Zop2.H SMIN Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<short> Min(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmin[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmin[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmin[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SMIN Ztied1.S, Pg/M, Ztied1.S, Zop2.S SMIN Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<int> Min(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmin[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmin[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmin[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SMIN Ztied1.D, Pg/M, Ztied1.D, Zop2.D SMIN Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<long> Min(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmin[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmin[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmin[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SMIN Ztied1.B, Pg/M, Ztied1.B, Zop2.B SMIN Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<sbyte> Min(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svmin[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmin[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmin[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMIN Ztied1.S, Pg/M, Ztied1.S, Zop2.S FMIN Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<float> Min(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svmin[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmin[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmin[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) UMIN Ztied1.H, Pg/M, Ztied1.H, Zop2.H UMIN Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<ushort> Min(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmin[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmin[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmin[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) UMIN Ztied1.S, Pg/M, Ztied1.S, Zop2.S UMIN Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<uint> Min(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmin[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmin[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmin[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) UMIN Ztied1.D, Pg/M, Ztied1.D, Zop2.D UMIN Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<ulong> Min(Vector<ulong> left, Vector<ulong> right);

  /// <summary>uint8_t svminv_u8 UMINV Bresult, Pg, Zop.B</summary>
  public static Vector<byte> MinAcross(Vector<byte> value);

  /// <summary>float64_t svminv_f64 FMINV Dresult, Pg, Zop.D</summary>
  public static Vector<double> MinAcross(Vector<double> value);

  /// <summary>int16_t svminv_s16 SMINV Hresult, Pg, Zop.H</summary>
  public static Vector<short> MinAcross(Vector<short> value);

  /// <summary>int32_t svminv_s32 SMINV Sresult, Pg, Zop.S</summary>
  public static Vector<int> MinAcross(Vector<int> value);

  /// <summary>int64_t svminv_s64 SMINV Dresult, Pg, Zop.D</summary>
  public static Vector<long> MinAcross(Vector<long> value);

  /// <summary>int8_t svminv_s8 SMINV Bresult, Pg, Zop.B</summary>
  public static Vector<sbyte> MinAcross(Vector<sbyte> value);

  /// <summary>float32_t svminv_f32 FMINV Sresult, Pg, Zop.S</summary>
  public static Vector<float> MinAcross(Vector<float> value);

  /// <summary>uint16_t svminv_u16 UMINV Hresult, Pg, Zop.H</summary>
  public static Vector<ushort> MinAcross(Vector<ushort> value);

  /// <summary>uint32_t svminv_u32 UMINV Sresult, Pg, Zop.S</summary>
  public static Vector<uint> MinAcross(Vector<uint> value);

  /// <summary>uint64_t svminv_u64 UMINV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> MinAcross(Vector<ulong> value);

  /// <summary>svfloat64_t svminnm[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svminnm[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svminnm[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMINNM Ztied1.D, Pg/M, Ztied1.D, Zop2.D FMINNM Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<double> MinNumber(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svminnm[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svminnm[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svminnm[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMINNM Ztied1.S, Pg/M, Ztied1.S, Zop2.S FMINNM Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<float> MinNumber(Vector<float> left, Vector<float> right);

  /// <summary>float64_t svminnmv_f64 FMINNMV Dresult, Pg, Zop.D</summary>
  public static Vector<double> MinNumberAcross(Vector<double> value);

  /// <summary>float32_t svminnmv_f32 FMINNMV Sresult, Pg, Zop.S</summary>
  public static Vector<float> MinNumberAcross(Vector<float> value);

  /// <summary>svuint8_t svmul[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmul[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svmul[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) MUL Ztied1.B, Pg/M, Ztied1.B, Zop2.B MUL Ztied2.B, Pg/M, Ztied2.B, Zop1.B svuint8_t svmul[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2)</summary>
  public static Vector<byte> Multiply(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svmul[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmul[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmul[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMUL Ztied1.D, Pg/M, Ztied1.D, Zop2.D FMUL Ztied2.D, Pg/M, Ztied2.D, Zop1.D svfloat64_t svmul[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2)</summary>
  public static Vector<double> Multiply(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svmul[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmul[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svmul[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) MUL Ztied1.H, Pg/M, Ztied1.H, Zop2.H MUL Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<short> Multiply(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmul[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmul[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svmul[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) MUL Ztied1.S, Pg/M, Ztied1.S, Zop2.S MUL Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<int> Multiply(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmul[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmul[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svmul[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) MUL Ztied1.D, Pg/M, Ztied1.D, Zop2.D MUL Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<long> Multiply(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmul[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmul[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svmul[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) MUL Ztied1.B, Pg/M, Ztied1.B, Zop2.B MUL Ztied2.B, Pg/M, Ztied2.B, Zop1.B</summary>
  public static Vector<sbyte> Multiply(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svmul[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmul[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmul[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMUL Ztied1.S, Pg/M, Ztied1.S, Zop2.S FMUL Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<float> Multiply(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svmul[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmul[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svmul[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) MUL Ztied1.H, Pg/M, Ztied1.H, Zop2.H MUL Ztied2.H, Pg/M, Ztied2.H, Zop1.H</summary>
  public static Vector<ushort> Multiply(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmul[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmul[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svmul[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) MUL Ztied1.S, Pg/M, Ztied1.S, Zop2.S MUL Ztied2.S, Pg/M, Ztied2.S, Zop1.S</summary>
  public static Vector<uint> Multiply(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmul[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmul[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svmul[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) MUL Ztied1.D, Pg/M, Ztied1.D, Zop2.D MUL Ztied2.D, Pg/M, Ztied2.D, Zop1.D</summary>
  public static Vector<ulong> Multiply(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svmla[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) svuint8_t svmla[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) svuint8_t svmla[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) MLA Ztied1.B, Pg/M, Zop2.B, Zop3.B</summary>
  public static Vector<byte> MultiplyAdd(Vector<byte> addend, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svmla[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) svint16_t svmla[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) svint16_t svmla[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) MLA Ztied1.H, Pg/M, Zop2.H, Zop3.H</summary>
  public static Vector<short> MultiplyAdd(Vector<short> addend, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmla[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) svint32_t svmla[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) svint32_t svmla[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) MLA Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<int> MultiplyAdd(Vector<int> addend, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmla[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) svint64_t svmla[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) svint64_t svmla[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) MLA Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<long> MultiplyAdd(Vector<long> addend, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmla[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) svint8_t svmla[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) svint8_t svmla[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) MLA Ztied1.B, Pg/M, Zop2.B, Zop3.B</summary>
  public static Vector<sbyte> MultiplyAdd(Vector<sbyte> addend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svmla[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) svuint16_t svmla[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) svuint16_t svmla[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) MLA Ztied1.H, Pg/M, Zop2.H, Zop3.H</summary>
  public static Vector<ushort> MultiplyAdd(Vector<ushort> addend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmla[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) svuint32_t svmla[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) svuint32_t svmla[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) MLA Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<uint> MultiplyAdd(Vector<uint> addend, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmla[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) svuint64_t svmla[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) svuint64_t svmla[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) MLA Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> MultiplyAdd(Vector<ulong> addend, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svcmla[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3, uint64_t imm_rotation) svfloat64_t svcmla[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3, uint64_t imm_rotation) svfloat64_t svcmla[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2, svfloat64_t op3, uint64_t imm_rotation) FCMLA Ztied1.D, Pg/M, Zop2.D, Zop3.D, #imm_rotation</summary>
  public static Vector<double> MultiplyAddRotateComplex(Vector<double> addend, Vector<double> left, Vector<double> right, byte rotation);

  /// <summary>svfloat32_t svcmla[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3, uint64_t imm_rotation) svfloat32_t svcmla[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3, uint64_t imm_rotation) svfloat32_t svcmla[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2, svfloat32_t op3, uint64_t imm_rotation) FCMLA Ztied1.S, Pg/M, Zop2.S, Zop3.S, #imm_rotation</summary>
  public static Vector<float> MultiplyAddRotateComplex(Vector<float> addend, Vector<float> left, Vector<float> right, byte rotation);

  /// <summary>svfloat32_t svcmla_lane_f32 FCMLA Ztied1.S, Zop2.S, Zop3.S[imm_index], #imm_rotation</summary>
  public static Vector<float> MultiplyAddRotateComplexBySelectedScalar(Vector<float> addend, Vector<float> left, Vector<float> right, byte rightIndex, byte rotation);

  /// <summary>svfloat64_t svmul_lane_f64 FMUL Zresult.D, Zop1.D, Zop2.D[imm_index]</summary>
  public static Vector<double> MultiplyBySelectedScalar(Vector<double> left, Vector<double> right, byte rightIndex);

  /// <summary>svfloat32_t svmul_lane_f32 FMUL Zresult.S, Zop1.S, Zop2.S[imm_index]</summary>
  public static Vector<float> MultiplyBySelectedScalar(Vector<float> left, Vector<float> right, byte rightIndex);

  /// <summary>svfloat64_t svmulx[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmulx[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svmulx[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FMULX Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> MultiplyExtended(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svmulx[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmulx[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svmulx[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FMULX Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> MultiplyExtended(Vector<float> left, Vector<float> right);

  /// <summary>svuint8_t svmls[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) svuint8_t svmls[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) svuint8_t svmls[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2, svuint8_t op3) MLS Ztied1.B, Pg/M, Zop2.B, Zop3.B</summary>
  public static Vector<byte> MultiplySubtract(Vector<byte> minuend, Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svmls[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) svint16_t svmls[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) svint16_t svmls[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2, svint16_t op3) MLS Ztied1.H, Pg/M, Zop2.H, Zop3.H</summary>
  public static Vector<short> MultiplySubtract(Vector<short> minuend, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svmls[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) svint32_t svmls[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) svint32_t svmls[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2, svint32_t op3) MLS Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<int> MultiplySubtract(Vector<int> minuend, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svmls[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) svint64_t svmls[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) svint64_t svmls[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2, svint64_t op3) MLS Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<long> MultiplySubtract(Vector<long> minuend, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svmls[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) svint8_t svmls[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) svint8_t svmls[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2, svint8_t op3) MLS Ztied1.B, Pg/M, Zop2.B, Zop3.B</summary>
  public static Vector<sbyte> MultiplySubtract(Vector<sbyte> minuend, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svmls[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) svuint16_t svmls[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) svuint16_t svmls[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2, svuint16_t op3) MLS Ztied1.H, Pg/M, Zop2.H, Zop3.H</summary>
  public static Vector<ushort> MultiplySubtract(Vector<ushort> minuend, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svmls[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) svuint32_t svmls[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) svuint32_t svmls[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2, svuint32_t op3) MLS Ztied1.S, Pg/M, Zop2.S, Zop3.S</summary>
  public static Vector<uint> MultiplySubtract(Vector<uint> minuend, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svmls[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) svuint64_t svmls[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) svuint64_t svmls[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2, svuint64_t op3) MLS Ztied1.D, Pg/M, Zop2.D, Zop3.D</summary>
  public static Vector<ulong> MultiplySubtract(Vector<ulong> minuend, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svneg[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svneg[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svneg[_f64]_z(svbool_t pg, svfloat64_t op) FNEG Ztied.D, Pg/M, Zop.D</summary>
  public static Vector<double> Negate(Vector<double> value);

  /// <summary>svint16_t svneg[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svneg[_s16]_x(svbool_t pg, svint16_t op) svint16_t svneg[_s16]_z(svbool_t pg, svint16_t op) NEG Ztied.H, Pg/M, Zop.H</summary>
  public static Vector<short> Negate(Vector<short> value);

  /// <summary>svint32_t svneg[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svneg[_s32]_x(svbool_t pg, svint32_t op) svint32_t svneg[_s32]_z(svbool_t pg, svint32_t op) NEG Ztied.S, Pg/M, Zop.S</summary>
  public static Vector<int> Negate(Vector<int> value);

  /// <summary>svint64_t svneg[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svneg[_s64]_x(svbool_t pg, svint64_t op) svint64_t svneg[_s64]_z(svbool_t pg, svint64_t op) NEG Ztied.D, Pg/M, Zop.D</summary>
  public static Vector<long> Negate(Vector<long> value);

  /// <summary>svint8_t svneg[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svneg[_s8]_x(svbool_t pg, svint8_t op) svint8_t svneg[_s8]_z(svbool_t pg, svint8_t op) NEG Ztied.B, Pg/M, Zop.B</summary>
  public static Vector<sbyte> Negate(Vector<sbyte> value);

  /// <summary>svfloat32_t svneg[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svneg[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svneg[_f32]_z(svbool_t pg, svfloat32_t op) FNEG Ztied.S, Pg/M, Zop.S</summary>
  public static Vector<float> Negate(Vector<float> value);

  /// <summary>svuint8_t svnot[_u8]_m(svuint8_t inactive, svbool_t pg, svuint8_t op) svuint8_t svnot[_u8]_x(svbool_t pg, svuint8_t op) svuint8_t svnot[_u8]_z(svbool_t pg, svuint8_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> Not(Vector<byte> value);

  /// <summary>svint16_t svnot[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svnot[_s16]_x(svbool_t pg, svint16_t op) svint16_t svnot[_s16]_z(svbool_t pg, svint16_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> Not(Vector<short> value);

  /// <summary>svint32_t svnot[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svnot[_s32]_x(svbool_t pg, svint32_t op) svint32_t svnot[_s32]_z(svbool_t pg, svint32_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> Not(Vector<int> value);

  /// <summary>svint64_t svnot[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svnot[_s64]_x(svbool_t pg, svint64_t op) svint64_t svnot[_s64]_z(svbool_t pg, svint64_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> Not(Vector<long> value);

  /// <summary>svint8_t svnot[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svnot[_s8]_x(svbool_t pg, svint8_t op) svint8_t svnot[_s8]_z(svbool_t pg, svint8_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<sbyte> Not(Vector<sbyte> value);

  /// <summary>svuint16_t svnot[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svnot[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svnot[_u16]_z(svbool_t pg, svuint16_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> Not(Vector<ushort> value);

  /// <summary>svuint32_t svnot[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svnot[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svnot[_u32]_z(svbool_t pg, svuint32_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> Not(Vector<uint> value);

  /// <summary>svuint64_t svnot[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svnot[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svnot[_u64]_z(svbool_t pg, svuint64_t op) svbool_t svnot[_b]_z(svbool_t pg, svbool_t op) NOT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> Not(Vector<ulong> value);

  /// <summary>svuint8_t svorr[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svorr[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svorr[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<byte> Or(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svorr[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svorr[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svorr[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<short> Or(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svorr[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svorr[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svorr[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<int> Or(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svorr[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svorr[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svorr[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> Or(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svorr[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svorr[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svorr[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<sbyte> Or(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svorr[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svorr[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svorr[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ushort> Or(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svorr[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svorr[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svorr[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<uint> Or(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svorr[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svorr[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svorr[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) ORR Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> Or(Vector<ulong> left, Vector<ulong> right);

  /// <summary>uint8_t svorv_u8 ORV Bresult, Pg, Zop.B</summary>
  public static Vector<byte> OrAcross(Vector<byte> value);

  /// <summary>int16_t svorv_s16 ORV Hresult, Pg, Zop.H</summary>
  public static Vector<short> OrAcross(Vector<short> value);

  /// <summary>int32_t svorv_s32 ORV Sresult, Pg, Zop.S</summary>
  public static Vector<int> OrAcross(Vector<int> value);

  /// <summary>int64_t svorv_s64 ORV Dresult, Pg, Zop.D</summary>
  public static Vector<long> OrAcross(Vector<long> value);

  /// <summary>int8_t svorv_s8 ORV Bresult, Pg, Zop.B</summary>
  public static Vector<sbyte> OrAcross(Vector<sbyte> value);

  /// <summary>uint16_t svorv_u16 ORV Hresult, Pg, Zop.H</summary>
  public static Vector<ushort> OrAcross(Vector<ushort> value);

  /// <summary>uint32_t svorv_u32 ORV Sresult, Pg, Zop.S</summary>
  public static Vector<uint> OrAcross(Vector<uint> value);

  /// <summary>uint64_t svorv_u64 ORV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> OrAcross(Vector<ulong> value);

  /// <summary>svuint8_t svcnt[_s8]_m(svuint8_t inactive, svbool_t pg, svint8_t op) svuint8_t svcnt[_s8]_x(svbool_t pg, svint8_t op) svuint8_t svcnt[_s8]_z(svbool_t pg, svint8_t op) CNT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> PopCount(Vector<sbyte> value);

  /// <summary>svuint8_t svcnt[_u8]_m(svuint8_t inactive, svbool_t pg, svuint8_t op) svuint8_t svcnt[_u8]_x(svbool_t pg, svuint8_t op) svuint8_t svcnt[_u8]_z(svbool_t pg, svuint8_t op) CNT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> PopCount(Vector<byte> value);

  /// <summary>svuint16_t svcnt[_s16]_m(svuint16_t inactive, svbool_t pg, svint16_t op) svuint16_t svcnt[_s16]_x(svbool_t pg, svint16_t op) svuint16_t svcnt[_s16]_z(svbool_t pg, svint16_t op) CNT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> PopCount(Vector<short> value);

  /// <summary>svuint16_t svcnt[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svcnt[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svcnt[_u16]_z(svbool_t pg, svuint16_t op) CNT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> PopCount(Vector<ushort> value);

  /// <summary>svuint32_t svcnt[_s32]_m(svuint32_t inactive, svbool_t pg, svint32_t op) svuint32_t svcnt[_s32]_x(svbool_t pg, svint32_t op) svuint32_t svcnt[_s32]_z(svbool_t pg, svint32_t op) CNT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> PopCount(Vector<int> value);

  /// <summary>svuint32_t svcnt[_f32]_m(svuint32_t inactive, svbool_t pg, svfloat32_t op) svuint32_t svcnt[_f32]_x(svbool_t pg, svfloat32_t op) svuint32_t svcnt[_f32]_z(svbool_t pg, svfloat32_t op) CNT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> PopCount(Vector<float> value);

  /// <summary>svuint32_t svcnt[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svcnt[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svcnt[_u32]_z(svbool_t pg, svuint32_t op) CNT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> PopCount(Vector<uint> value);

  /// <summary>svuint64_t svcnt[_f64]_m(svuint64_t inactive, svbool_t pg, svfloat64_t op) svuint64_t svcnt[_f64]_x(svbool_t pg, svfloat64_t op) svuint64_t svcnt[_f64]_z(svbool_t pg, svfloat64_t op) CNT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> PopCount(Vector<double> value);

  /// <summary>svuint64_t svcnt[_s64]_m(svuint64_t inactive, svbool_t pg, svint64_t op) svuint64_t svcnt[_s64]_x(svbool_t pg, svint64_t op) svuint64_t svcnt[_s64]_z(svbool_t pg, svint64_t op) CNT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> PopCount(Vector<long> value);

  /// <summary>svuint64_t svcnt[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svcnt[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svcnt[_u64]_z(svbool_t pg, svuint64_t op) CNT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> PopCount(Vector<ulong> value);

  /// <summary>void svprfh(svbool_t pg, const void *base, enum svprfop op) PRFH op, Pg, [Xbase, #0, MUL VL]</summary>
  public static void Prefetch16Bit(Vector<ushort> mask, void* address, SvePrefetchType prefetchType);

  /// <summary>void svprfw(svbool_t pg, const void *base, enum svprfop op) PRFW op, Pg, [Xbase, #0, MUL VL]</summary>
  public static void Prefetch32Bit(Vector<uint> mask, void* address, SvePrefetchType prefetchType);

  /// <summary>void svprfd(svbool_t pg, const void *base, enum svprfop op) PRFD op, Pg, [Xbase, #0, MUL VL]</summary>
  public static void Prefetch64Bit(Vector<ulong> mask, void* address, SvePrefetchType prefetchType);

  /// <summary>void svprfb(svbool_t pg, const void *base, enum svprfop op) PRFB op, Pg, [Xbase, #0, MUL VL]</summary>
  public static void Prefetch8Bit(Vector<byte> mask, void* address, SvePrefetchType prefetchType);

  /// <summary>svfloat64_t svrecpe_f64 FRECPE Zresult.D, Zop.D</summary>
  public static Vector<double> ReciprocalEstimate(Vector<double> value);

  /// <summary>svfloat32_t svrecpe_f32 FRECPE Zresult.S, Zop.S</summary>
  public static Vector<float> ReciprocalEstimate(Vector<float> value);

  /// <summary>svfloat64_t svrecpx[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrecpx[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrecpx[_f64]_z(svbool_t pg, svfloat64_t op) FRECPX Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> ReciprocalExponent(Vector<double> value);

  /// <summary>svfloat32_t svrecpx[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrecpx[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrecpx[_f32]_z(svbool_t pg, svfloat32_t op) FRECPX Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> ReciprocalExponent(Vector<float> value);

  /// <summary>svfloat64_t svrsqrte_f64 FRSQRTE Zresult.D, Zop.D</summary>
  public static Vector<double> ReciprocalSqrtEstimate(Vector<double> value);

  /// <summary>svfloat32_t svrsqrte_f32 FRSQRTE Zresult.S, Zop.S</summary>
  public static Vector<float> ReciprocalSqrtEstimate(Vector<float> value);

  /// <summary>svfloat64_t svrsqrts_f64 FRSQRTS Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> ReciprocalSqrtStep(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svrsqrts_f32 FRSQRTS Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> ReciprocalSqrtStep(Vector<float> left, Vector<float> right);

  /// <summary>svfloat64_t svrecps_f64 FRECPS Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> ReciprocalStep(Vector<double> left, Vector<double> right);

  /// <summary>svfloat32_t svrecps_f32 FRECPS Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> ReciprocalStep(Vector<float> left, Vector<float> right);

  /// <summary>svuint8_t svrbit[_u8]_m(svuint8_t inactive, svbool_t pg, svuint8_t op) svuint8_t svrbit[_u8]_x(svbool_t pg, svuint8_t op) svuint8_t svrbit[_u8]_z(svbool_t pg, svuint8_t op) RBIT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<byte> ReverseBits(Vector<byte> value);

  /// <summary>svint16_t svrbit[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svrbit[_s16]_x(svbool_t pg, svint16_t op) svint16_t svrbit[_s16]_z(svbool_t pg, svint16_t op) RBIT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> ReverseBits(Vector<short> value);

  /// <summary>svint32_t svrbit[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svrbit[_s32]_x(svbool_t pg, svint32_t op) svint32_t svrbit[_s32]_z(svbool_t pg, svint32_t op) RBIT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> ReverseBits(Vector<int> value);

  /// <summary>svint64_t svrbit[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svrbit[_s64]_x(svbool_t pg, svint64_t op) svint64_t svrbit[_s64]_z(svbool_t pg, svint64_t op) RBIT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> ReverseBits(Vector<long> value);

  /// <summary>svint8_t svrbit[_s8]_m(svint8_t inactive, svbool_t pg, svint8_t op) svint8_t svrbit[_s8]_x(svbool_t pg, svint8_t op) svint8_t svrbit[_s8]_z(svbool_t pg, svint8_t op) RBIT Zresult.B, Pg/M, Zop.B</summary>
  public static Vector<sbyte> ReverseBits(Vector<sbyte> value);

  /// <summary>svuint16_t svrbit[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svrbit[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svrbit[_u16]_z(svbool_t pg, svuint16_t op) RBIT Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> ReverseBits(Vector<ushort> value);

  /// <summary>svuint32_t svrbit[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svrbit[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svrbit[_u32]_z(svbool_t pg, svuint32_t op) RBIT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ReverseBits(Vector<uint> value);

  /// <summary>svuint64_t svrbit[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svrbit[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svrbit[_u64]_z(svbool_t pg, svuint64_t op) RBIT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ReverseBits(Vector<ulong> value);

  /// <summary>svuint8_t svrev_u8 REV Zresult.B, Zop.B</summary>
  public static Vector<byte> ReverseElement(Vector<byte> value);

  /// <summary>svfloat64_t svrev_f64 REV Zresult.D, Zop.D</summary>
  public static Vector<double> ReverseElement(Vector<double> value);

  /// <summary>svint16_t svrev_s16 REV Zresult.H, Zop.H</summary>
  public static Vector<short> ReverseElement(Vector<short> value);

  /// <summary>svint32_t svrev_s32 REV Zresult.S, Zop.S</summary>
  public static Vector<int> ReverseElement(Vector<int> value);

  /// <summary>svint64_t svrev_s64 REV Zresult.D, Zop.D</summary>
  public static Vector<long> ReverseElement(Vector<long> value);

  /// <summary>svint8_t svrev_s8 REV Zresult.B, Zop.B</summary>
  public static Vector<sbyte> ReverseElement(Vector<sbyte> value);

  /// <summary>svfloat32_t svrev_f32 REV Zresult.S, Zop.S</summary>
  public static Vector<float> ReverseElement(Vector<float> value);

  /// <summary>svuint16_t svrev_u16 REV Zresult.H, Zop.H</summary>
  public static Vector<ushort> ReverseElement(Vector<ushort> value);

  /// <summary>svuint32_t svrev_u32 REV Zresult.S, Zop.S</summary>
  public static Vector<uint> ReverseElement(Vector<uint> value);

  /// <summary>svuint64_t svrev_u64 REV Zresult.D, Zop.D</summary>
  public static Vector<ulong> ReverseElement(Vector<ulong> value);

  /// <summary>svint32_t svrevh[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svrevh[_s32]_x(svbool_t pg, svint32_t op) svint32_t svrevh[_s32]_z(svbool_t pg, svint32_t op) REVH Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> ReverseElement16(Vector<int> value);

  /// <summary>svint64_t svrevh[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svrevh[_s64]_x(svbool_t pg, svint64_t op) svint64_t svrevh[_s64]_z(svbool_t pg, svint64_t op) REVH Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> ReverseElement16(Vector<long> value);

  /// <summary>svuint32_t svrevh[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svrevh[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svrevh[_u32]_z(svbool_t pg, svuint32_t op) REVH Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ReverseElement16(Vector<uint> value);

  /// <summary>svuint64_t svrevh[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svrevh[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svrevh[_u64]_z(svbool_t pg, svuint64_t op) REVH Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ReverseElement16(Vector<ulong> value);

  /// <summary>svint64_t svrevw[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svrevw[_s64]_x(svbool_t pg, svint64_t op) svint64_t svrevw[_s64]_z(svbool_t pg, svint64_t op) REVW Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> ReverseElement32(Vector<long> value);

  /// <summary>svuint64_t svrevw[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svrevw[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svrevw[_u64]_z(svbool_t pg, svuint64_t op) REVW Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ReverseElement32(Vector<ulong> value);

  /// <summary>svint16_t svrevb[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svrevb[_s16]_x(svbool_t pg, svint16_t op) svint16_t svrevb[_s16]_z(svbool_t pg, svint16_t op) REVB Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> ReverseElement8(Vector<short> value);

  /// <summary>svint32_t svrevb[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svrevb[_s32]_x(svbool_t pg, svint32_t op) svint32_t svrevb[_s32]_z(svbool_t pg, svint32_t op) REVB Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> ReverseElement8(Vector<int> value);

  /// <summary>svint64_t svrevb[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svrevb[_s64]_x(svbool_t pg, svint64_t op) svint64_t svrevb[_s64]_z(svbool_t pg, svint64_t op) REVB Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> ReverseElement8(Vector<long> value);

  /// <summary>svuint16_t svrevb[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svrevb[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svrevb[_u16]_z(svbool_t pg, svuint16_t op) REVB Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> ReverseElement8(Vector<ushort> value);

  /// <summary>svuint32_t svrevb[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svrevb[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svrevb[_u32]_z(svbool_t pg, svuint32_t op) REVB Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ReverseElement8(Vector<uint> value);

  /// <summary>svuint64_t svrevb[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svrevb[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svrevb[_u64]_z(svbool_t pg, svuint64_t op) REVB Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ReverseElement8(Vector<ulong> value);

  /// <summary>svfloat64_t svrinta[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrinta[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrinta[_f64]_z(svbool_t pg, svfloat64_t op) FRINTA Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> RoundAwayFromZero(Vector<double> value);

  /// <summary>svfloat32_t svrinta[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrinta[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrinta[_f32]_z(svbool_t pg, svfloat32_t op) FRINTA Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> RoundAwayFromZero(Vector<float> value);

  /// <summary>svfloat64_t svrintn[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrintn[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrintn[_f64]_z(svbool_t pg, svfloat64_t op) FRINTN Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> RoundToNearest(Vector<double> value);

  /// <summary>svfloat32_t svrintn[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrintn[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrintn[_f32]_z(svbool_t pg, svfloat32_t op) FRINTN Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> RoundToNearest(Vector<float> value);

  /// <summary>svfloat64_t svrintm[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrintm[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrintm[_f64]_z(svbool_t pg, svfloat64_t op) FRINTM Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> RoundToNegativeInfinity(Vector<double> value);

  /// <summary>svfloat32_t svrintm[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrintm[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrintm[_f32]_z(svbool_t pg, svfloat32_t op) FRINTM Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> RoundToNegativeInfinity(Vector<float> value);

  /// <summary>svfloat64_t svrintp[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrintp[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrintp[_f64]_z(svbool_t pg, svfloat64_t op) FRINTP Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> RoundToPositiveInfinity(Vector<double> value);

  /// <summary>svfloat32_t svrintp[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrintp[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrintp[_f32]_z(svbool_t pg, svfloat32_t op) FRINTP Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> RoundToPositiveInfinity(Vector<float> value);

  /// <summary>svfloat64_t svrintz[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svrintz[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svrintz[_f64]_z(svbool_t pg, svfloat64_t op) FRINTZ Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> RoundToZero(Vector<double> value);

  /// <summary>svfloat32_t svrintz[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svrintz[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svrintz[_f32]_z(svbool_t pg, svfloat32_t op) FRINTZ Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> RoundToZero(Vector<float> value);

  /// <summary>int32_t svqdech_pat_n_s32 SQDECH Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingDecrementBy16BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqdech_pat_n_s64 SQDECH Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingDecrementBy16BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqdech_pat_n_u32 UQDECH Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingDecrementBy16BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqdech_pat_n_u64 UQDECH Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingDecrementBy16BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint16_t svqdech_pat_s16 SQDECH Ztied.H, pattern, MUL #imm_factor</summary>
  public static Vector<short> SaturatingDecrementBy16BitElementCount(Vector<short> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint16_t svqdech_pat_u16 UQDECH Ztied.H, pattern, MUL #imm_factor</summary>
  public static Vector<ushort> SaturatingDecrementBy16BitElementCount(Vector<ushort> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqdecw_pat_n_s32 SQDECW Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingDecrementBy32BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqdecw_pat_n_s64 SQDECW Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingDecrementBy32BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqdecw_pat_n_u32 UQDECW Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingDecrementBy32BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqdecw_pat_n_u64 UQDECW Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingDecrementBy32BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint32_t svqdecw_pat_s32 SQDECW Ztied.S, pattern, MUL #imm_factor</summary>
  public static Vector<int> SaturatingDecrementBy32BitElementCount(Vector<int> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint32_t svqdecw_pat_u32 UQDECW Ztied.S, pattern, MUL #imm_factor</summary>
  public static Vector<uint> SaturatingDecrementBy32BitElementCount(Vector<uint> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqdecd_pat_n_s32 SQDECD Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingDecrementBy64BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqdecd_pat_n_s64 SQDECD Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingDecrementBy64BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqdecd_pat_n_u32 UQDECD Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingDecrementBy64BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqdecd_pat_n_u64 UQDECD Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingDecrementBy64BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint64_t svqdecd_pat_s64 SQDECD Ztied.D, pattern, MUL #imm_factor</summary>
  public static Vector<long> SaturatingDecrementBy64BitElementCount(Vector<long> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint64_t svqdecd_pat_u64 UQDECD Ztied.D, pattern, MUL #imm_factor</summary>
  public static Vector<ulong> SaturatingDecrementBy64BitElementCount(Vector<ulong> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqdecb_pat_n_s32 SQDECB Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingDecrementBy8BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqdecb_pat_n_s64 SQDECB Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingDecrementBy8BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqdecb_pat_n_u32 UQDECB Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingDecrementBy8BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqdecb_pat_n_u64 UQDECB Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingDecrementBy8BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqdecp[_n_s32]_b8(int32_t op, svbool_t pg) SQDECP Xtied, Pg.B, Wtied</summary>
  public static long SaturatingDecrementByActiveElementCount(int value, Vector<byte> from);

  /// <summary>int64_t svqdecp[_n_s64]_b8(int64_t op, svbool_t pg) SQDECP Xtied, Pg.B</summary>
  public static long SaturatingDecrementByActiveElementCount(long value, Vector<byte> from);

  /// <summary>uint32_t svqdecp[_n_u32]_b8(uint32_t op, svbool_t pg) UQDECP Wtied, Pg.B</summary>
  public static ulong SaturatingDecrementByActiveElementCount(uint value, Vector<byte> from);

  /// <summary>uint64_t svqdecp[_n_u64]_b8(uint64_t op, svbool_t pg) UQDECP Xtied, Pg.B</summary>
  public static ulong SaturatingDecrementByActiveElementCount(ulong value, Vector<byte> from);

  /// <summary>svint16_t svqdecp_s16 SQDECP Ztied.H, Pg</summary>
  public static Vector<short> SaturatingDecrementByActiveElementCount(Vector<short> value, Vector<short> from);

  /// <summary>svint32_t svqdecp_s32 SQDECP Ztied.S, Pg</summary>
  public static Vector<int> SaturatingDecrementByActiveElementCount(Vector<int> value, Vector<int> from);

  /// <summary>svint64_t svqdecp_s64 SQDECP Ztied.D, Pg</summary>
  public static Vector<long> SaturatingDecrementByActiveElementCount(Vector<long> value, Vector<long> from);

  /// <summary>int32_t svqdecp[_n_s32]_b16(int32_t op, svbool_t pg) SQDECP Xtied, Pg.H, Wtied</summary>
  public static long SaturatingDecrementByActiveElementCount(int value, Vector<ushort> from);

  /// <summary>int64_t svqdecp[_n_s64]_b16(int64_t op, svbool_t pg) SQDECP Xtied, Pg.H</summary>
  public static long SaturatingDecrementByActiveElementCount(long value, Vector<ushort> from);

  /// <summary>uint32_t svqdecp[_n_u32]_b16(uint32_t op, svbool_t pg) UQDECP Wtied, Pg.H</summary>
  public static ulong SaturatingDecrementByActiveElementCount(uint value, Vector<ushort> from);

  /// <summary>uint64_t svqdecp[_n_u64]_b16(uint64_t op, svbool_t pg) UQDECP Xtied, Pg.H</summary>
  public static ulong SaturatingDecrementByActiveElementCount(ulong value, Vector<ushort> from);

  /// <summary>svuint16_t svqdecp_u16 UQDECP Ztied.H, Pg</summary>
  public static Vector<ushort> SaturatingDecrementByActiveElementCount(Vector<ushort> value, Vector<ushort> from);

  /// <summary>int32_t svqdecp[_n_s32]_b32(int32_t op, svbool_t pg) SQDECP Xtied, Pg.S, Wtied</summary>
  public static long SaturatingDecrementByActiveElementCount(int value, Vector<uint> from);

  /// <summary>int64_t svqdecp[_n_s64]_b32(int64_t op, svbool_t pg) SQDECP Xtied, Pg.S</summary>
  public static long SaturatingDecrementByActiveElementCount(long value, Vector<uint> from);

  /// <summary>uint32_t svqdecp[_n_u32]_b32(uint32_t op, svbool_t pg) UQDECP Wtied, Pg.S</summary>
  public static ulong SaturatingDecrementByActiveElementCount(uint value, Vector<uint> from);

  /// <summary>uint64_t svqdecp[_n_u64]_b32(uint64_t op, svbool_t pg) UQDECP Xtied, Pg.S</summary>
  public static ulong SaturatingDecrementByActiveElementCount(ulong value, Vector<uint> from);

  /// <summary>svuint32_t svqdecp_u32 UQDECP Ztied.S, Pg</summary>
  public static Vector<uint> SaturatingDecrementByActiveElementCount(Vector<uint> value, Vector<uint> from);

  /// <summary>int32_t svqdecp[_n_s32]_b64(int32_t op, svbool_t pg) SQDECP Xtied, Pg.D, Wtied</summary>
  public static long SaturatingDecrementByActiveElementCount(int value, Vector<ulong> from);

  /// <summary>int64_t svqdecp[_n_s64]_b64(int64_t op, svbool_t pg) SQDECP Xtied, Pg.D</summary>
  public static long SaturatingDecrementByActiveElementCount(long value, Vector<ulong> from);

  /// <summary>uint32_t svqdecp[_n_u32]_b64(uint32_t op, svbool_t pg) UQDECP Wtied, Pg.D</summary>
  public static ulong SaturatingDecrementByActiveElementCount(uint value, Vector<ulong> from);

  /// <summary>uint64_t svqdecp[_n_u64]_b64(uint64_t op, svbool_t pg) UQDECP Xtied, Pg.D</summary>
  public static ulong SaturatingDecrementByActiveElementCount(ulong value, Vector<ulong> from);

  /// <summary>svuint64_t svqdecp_u64 UQDECP Ztied.D, Pg</summary>
  public static Vector<ulong> SaturatingDecrementByActiveElementCount(Vector<ulong> value, Vector<ulong> from);

  /// <summary>int32_t svqinch_pat_n_s32 SQINCH Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingIncrementBy16BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqinch_pat_n_s64 SQINCH Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingIncrementBy16BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqinch_pat_n_u32 UQINCH Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingIncrementBy16BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqinch_pat_n_u64 UQINCH Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingIncrementBy16BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint16_t svqinch_pat_s16 SQINCH Ztied.H, pattern, MUL #imm_factor</summary>
  public static Vector<short> SaturatingIncrementBy16BitElementCount(Vector<short> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint16_t svqinch_pat_u16 UQINCH Ztied.H, pattern, MUL #imm_factor</summary>
  public static Vector<ushort> SaturatingIncrementBy16BitElementCount(Vector<ushort> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqincw_pat_n_s32 SQINCW Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingIncrementBy32BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqincw_pat_n_s64 SQINCW Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingIncrementBy32BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqincw_pat_n_u32 UQINCW Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingIncrementBy32BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqincw_pat_n_u64 UQINCW Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingIncrementBy32BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint32_t svqincw_pat_s32 SQINCW Ztied.S, pattern, MUL #imm_factor</summary>
  public static Vector<int> SaturatingIncrementBy32BitElementCount(Vector<int> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint32_t svqincw_pat_u32 UQINCW Ztied.S, pattern, MUL #imm_factor</summary>
  public static Vector<uint> SaturatingIncrementBy32BitElementCount(Vector<uint> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqincd_pat_n_s32 SQINCD Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingIncrementBy64BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqincd_pat_n_s64 SQINCD Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingIncrementBy64BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqincd_pat_n_u32 UQINCD Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingIncrementBy64BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqincd_pat_n_u64 UQINCD Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingIncrementBy64BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svint64_t svqincd_pat_s64 SQINCD Ztied.D, pattern, MUL #imm_factor</summary>
  public static Vector<long> SaturatingIncrementBy64BitElementCount(Vector<long> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>svuint64_t svqincd_pat_u64 UQINCD Ztied.D, pattern, MUL #imm_factor</summary>
  public static Vector<ulong> SaturatingIncrementBy64BitElementCount(Vector<ulong> value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqincb_pat_n_s32 SQINCB Xtied, Wtied, pattern, MUL #imm_factor</summary>
  public static int SaturatingIncrementBy8BitElementCount(int value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int64_t svqincb_pat_n_s64 SQINCB Xtied, pattern, MUL #imm_factor</summary>
  public static long SaturatingIncrementBy8BitElementCount(long value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint32_t svqincb_pat_n_u32 UQINCB Wtied, pattern, MUL #imm_factor</summary>
  public static uint SaturatingIncrementBy8BitElementCount(uint value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>uint64_t svqincb_pat_n_u64 UQINCB Xtied, pattern, MUL #imm_factor</summary>
  public static ulong SaturatingIncrementBy8BitElementCount(ulong value, byte scale, SveMaskPattern pattern = 31);

  /// <summary>int32_t svqincp[_n_s32]_b8(int32_t op, svbool_t pg) SQINCP Xtied, Pg.B, Wtied</summary>
  public static long SaturatingIncrementByActiveElementCount(int value, Vector<byte> from);

  /// <summary>int64_t svqincp[_n_s64]_b8(int64_t op, svbool_t pg) SQINCP Xtied, Pg.B</summary>
  public static long SaturatingIncrementByActiveElementCount(long value, Vector<byte> from);

  /// <summary>uint32_t svqincp[_n_u32]_b8(uint32_t op, svbool_t pg) UQINCP Wtied, Pg.B</summary>
  public static ulong SaturatingIncrementByActiveElementCount(uint value, Vector<byte> from);

  /// <summary>uint64_t svqincp[_n_u64]_b8(uint64_t op, svbool_t pg) UQINCP Xtied, Pg.B</summary>
  public static ulong SaturatingIncrementByActiveElementCount(ulong value, Vector<byte> from);

  /// <summary>svint16_t svqincp_s16 SQINCP Ztied.H, Pg</summary>
  public static Vector<short> SaturatingIncrementByActiveElementCount(Vector<short> value, Vector<short> from);

  /// <summary>svint32_t svqincp_s32 SQINCP Ztied.S, Pg</summary>
  public static Vector<int> SaturatingIncrementByActiveElementCount(Vector<int> value, Vector<int> from);

  /// <summary>svint64_t svqincp_s64 SQINCP Ztied.D, Pg</summary>
  public static Vector<long> SaturatingIncrementByActiveElementCount(Vector<long> value, Vector<long> from);

  /// <summary>int32_t svqincp[_n_s32]_b16(int32_t op, svbool_t pg) SQINCP Xtied, Pg.H, Wtied</summary>
  public static long SaturatingIncrementByActiveElementCount(int value, Vector<ushort> from);

  /// <summary>int64_t svqincp[_n_s64]_b16(int64_t op, svbool_t pg) SQINCP Xtied, Pg.H</summary>
  public static long SaturatingIncrementByActiveElementCount(long value, Vector<ushort> from);

  /// <summary>uint32_t svqincp[_n_u32]_b16(uint32_t op, svbool_t pg) UQINCP Wtied, Pg.H</summary>
  public static ulong SaturatingIncrementByActiveElementCount(uint value, Vector<ushort> from);

  /// <summary>uint64_t svqincp[_n_u64]_b16(uint64_t op, svbool_t pg) UQINCP Xtied, Pg.H</summary>
  public static ulong SaturatingIncrementByActiveElementCount(ulong value, Vector<ushort> from);

  /// <summary>svuint16_t svqincp_u16 UQINCP Ztied.H, Pg</summary>
  public static Vector<ushort> SaturatingIncrementByActiveElementCount(Vector<ushort> value, Vector<ushort> from);

  /// <summary>int32_t svqincp[_n_s32]_b32(int32_t op, svbool_t pg) SQINCP Xtied, Pg.S, Wtied</summary>
  public static long SaturatingIncrementByActiveElementCount(int value, Vector<uint> from);

  /// <summary>int64_t svqincp[_n_s64]_b32(int64_t op, svbool_t pg) SQINCP Xtied, Pg.S</summary>
  public static long SaturatingIncrementByActiveElementCount(long value, Vector<uint> from);

  /// <summary>uint32_t svqincp[_n_u32]_b32(uint32_t op, svbool_t pg) UQINCP Wtied, Pg.S</summary>
  public static ulong SaturatingIncrementByActiveElementCount(uint value, Vector<uint> from);

  /// <summary>uint64_t svqincp[_n_u64]_b32(uint64_t op, svbool_t pg) UQINCP Xtied, Pg.S</summary>
  public static ulong SaturatingIncrementByActiveElementCount(ulong value, Vector<uint> from);

  /// <summary>svuint32_t svqincp_u32 UQINCP Ztied.S, Pg</summary>
  public static Vector<uint> SaturatingIncrementByActiveElementCount(Vector<uint> value, Vector<uint> from);

  /// <summary>int32_t svqincp[_n_s32]_b64(int32_t op, svbool_t pg) SQINCP Xtied, Pg.D, Wtied</summary>
  public static long SaturatingIncrementByActiveElementCount(int value, Vector<ulong> from);

  /// <summary>int64_t svqincp[_n_s64]_b64(int64_t op, svbool_t pg) SQINCP Xtied, Pg.D</summary>
  public static long SaturatingIncrementByActiveElementCount(long value, Vector<ulong> from);

  /// <summary>uint32_t svqincp[_n_u32]_b64(uint32_t op, svbool_t pg) UQINCP Wtied, Pg.D</summary>
  public static ulong SaturatingIncrementByActiveElementCount(uint value, Vector<ulong> from);

  /// <summary>uint64_t svqincp[_n_u64]_b64(uint64_t op, svbool_t pg) UQINCP Xtied, Pg.D</summary>
  public static ulong SaturatingIncrementByActiveElementCount(ulong value, Vector<ulong> from);

  /// <summary>svuint64_t svqincp_u64 UQINCP Ztied.D, Pg</summary>
  public static Vector<ulong> SaturatingIncrementByActiveElementCount(Vector<ulong> value, Vector<ulong> from);

  /// <summary>svfloat64_t svscale[_f64]_m(svbool_t pg, svfloat64_t op1, svint64_t op2) svfloat64_t svscale[_f64]_x(svbool_t pg, svfloat64_t op1, svint64_t op2) svfloat64_t svscale[_f64]_z(svbool_t pg, svfloat64_t op1, svint64_t op2) FSCALE Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> Scale(Vector<double> left, Vector<long> right);

  /// <summary>svfloat32_t svscale[_f32]_m(svbool_t pg, svfloat32_t op1, svint32_t op2) svfloat32_t svscale[_f32]_x(svbool_t pg, svfloat32_t op1, svint32_t op2) svfloat32_t svscale[_f32]_z(svbool_t pg, svfloat32_t op1, svint32_t op2) FSCALE Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> Scale(Vector<float> left, Vector<int> right);

  /// <summary>void svst1_scatter_s64]offset[_f64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<double> mask, double* address, Vector<long> indicies, Vector<double> data);

  /// <summary>void svst1_scatter_u64base_f64 ST1D Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter(Vector<double> mask, Vector<ulong> addresses, Vector<double> data);

  /// <summary>void svst1_scatter_u64]offset[_f64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<double> mask, double* address, Vector<ulong> indicies, Vector<double> data);

  /// <summary>void svst1_scatter_s32]offset[_s32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter(Vector<int> mask, int* address, Vector<int> indicies, Vector<int> data);

  /// <summary>void svst1_scatter_u32]offset[_s32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter(Vector<int> mask, int* address, Vector<uint> indicies, Vector<int> data);

  /// <summary>void svst1_scatter_s64]offset[_s64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<long> mask, long* address, Vector<long> indicies, Vector<long> data);

  /// <summary>void svst1_scatter_u64base_s64 ST1D Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>void svst1_scatter_u64]offset[_s64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<long> mask, long* address, Vector<ulong> indicies, Vector<long> data);

  /// <summary>void svst1_scatter_s32]offset[_f32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter(Vector<float> mask, float* address, Vector<int> indicies, Vector<float> data);

  /// <summary>void svst1_scatter_u32]offset[_f32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter(Vector<float> mask, float* address, Vector<uint> indicies, Vector<float> data);

  /// <summary>void svst1_scatter_s32]offset[_u32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter(Vector<uint> mask, uint* address, Vector<int> indicies, Vector<uint> data);

  /// <summary>void svst1_scatter_u32]offset[_u32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter(Vector<uint> mask, uint* address, Vector<uint> indicies, Vector<uint> data);

  /// <summary>void svst1_scatter_s64]offset[_u64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<ulong> mask, ulong* address, Vector<long> indicies, Vector<ulong> data);

  /// <summary>void svst1_scatter_u64base_u64 ST1D Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>void svst1_scatter_u64]offset[_u64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter(Vector<ulong> mask, ulong* address, Vector<ulong> indicies, Vector<ulong> data);

  /// <summary>void svst1h_scatter_u64base_s64 ST1H Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter16BitNarrowing(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>void svst1h_scatter_u64base_u64 ST1H Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter16BitNarrowing(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>void svst1h_scatter_s32]index[_s32 ST1H Zdata.S, Pg, [Xbase, Zindices.S, SXTW #1]</summary>
  public static void Scatter16BitNarrowing(Vector<int> mask, short* address, Vector<int> indices, Vector<int> data);

  /// <summary>void svst1h_scatter_u32]index[_s32 ST1H Zdata.S, Pg, [Xbase, Zindices.S, UXTW #1]</summary>
  public static void Scatter16BitNarrowing(Vector<int> mask, short* address, Vector<uint> indices, Vector<int> data);

  /// <summary>void svst1h_scatter_s64]index[_s64 ST1H Zdata.D, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void Scatter16BitNarrowing(Vector<long> mask, short* address, Vector<long> indices, Vector<long> data);

  /// <summary>void svst1h_scatter_u64]index[_s64 ST1H Zdata.D, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void Scatter16BitNarrowing(Vector<long> mask, short* address, Vector<ulong> indices, Vector<long> data);

  /// <summary>void svst1h_scatter_s32]index[_u32 ST1H Zdata.S, Pg, [Xbase, Zindices.S, SXTW #1]</summary>
  public static void Scatter16BitNarrowing(Vector<uint> mask, ushort* address, Vector<int> indices, Vector<uint> data);

  /// <summary>void svst1h_scatter_u32]index[_u32 ST1H Zdata.S, Pg, [Xbase, Zindices.S, UXTW #1]</summary>
  public static void Scatter16BitNarrowing(Vector<uint> mask, ushort* address, Vector<uint> indices, Vector<uint> data);

  /// <summary>void svst1h_scatter_s64]index[_u64 ST1H Zdata.D, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void Scatter16BitNarrowing(Vector<ulong> mask, ushort* address, Vector<long> indices, Vector<ulong> data);

  /// <summary>void svst1h_scatter_u64]index[_u64 ST1H Zdata.D, Pg, [Xbase, Zindices.D, LSL #1]</summary>
  public static void Scatter16BitNarrowing(Vector<ulong> mask, ushort* address, Vector<ulong> indices, Vector<ulong> data);

  /// <summary>void svst1h_scatter_s32]offset[_s32 ST1H Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<int> mask, short* address, Vector<int> offsets, Vector<int> data);

  /// <summary>void svst1h_scatter_u32]offset[_s32 ST1H Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<int> mask, short* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>void svst1h_scatter_s64]offset[_s64 ST1H Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<long> mask, short* address, Vector<long> offsets, Vector<long> data);

  /// <summary>void svst1h_scatter_u64]offset[_s64 ST1H Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<long> mask, short* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>void svst1h_scatter_s32]offset[_u32 ST1H Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<uint> mask, ushort* address, Vector<int> offsets, Vector<uint> data);

  /// <summary>void svst1h_scatter_u32]offset[_u32 ST1H Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<uint> mask, ushort* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>void svst1h_scatter_s64]offset[_u64 ST1H Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<ulong> mask, ushort* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>void svst1h_scatter_u64]offset[_u64 ST1H Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter16BitWithByteOffsetsNarrowing(Vector<ulong> mask, ushort* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>void svst1w_scatter_u64base_s64 ST1W Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter32BitNarrowing(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>void svst1w_scatter_u64base_u64 ST1W Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter32BitNarrowing(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>void svst1w_scatter_s64]index[_s64 ST1W Zdata.D, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void Scatter32BitNarrowing(Vector<long> mask, int* address, Vector<long> indices, Vector<long> data);

  /// <summary>void svst1w_scatter_u64]index[_s64 ST1W Zdata.D, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void Scatter32BitNarrowing(Vector<long> mask, int* address, Vector<ulong> indices, Vector<long> data);

  /// <summary>void svst1w_scatter_s64]index[_u64 ST1W Zdata.D, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void Scatter32BitNarrowing(Vector<ulong> mask, uint* address, Vector<long> indices, Vector<ulong> data);

  /// <summary>void svst1w_scatter_u64]index[_u64 ST1W Zdata.D, Pg, [Xbase, Zindices.D, LSL #2]</summary>
  public static void Scatter32BitNarrowing(Vector<ulong> mask, uint* address, Vector<ulong> indices, Vector<ulong> data);

  /// <summary>void svst1w_scatter_s64]offset[_s64 ST1W Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter32BitWithByteOffsetsNarrowing(Vector<long> mask, int* address, Vector<long> offsets, Vector<long> data);

  /// <summary>void svst1w_scatter_u64]offset[_s64 ST1W Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter32BitWithByteOffsetsNarrowing(Vector<long> mask, int* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>void svst1w_scatter_s64]offset[_u64 ST1W Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter32BitWithByteOffsetsNarrowing(Vector<ulong> mask, uint* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>void svst1w_scatter_u64]offset[_u64 ST1W Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter32BitWithByteOffsetsNarrowing(Vector<ulong> mask, uint* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>void svst1b_scatter_u64base_s64 ST1B Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter8BitNarrowing(Vector<long> mask, Vector<ulong> addresses, Vector<long> data);

  /// <summary>void svst1b_scatter_u64base_u64 ST1B Zdata.D, Pg, [Zbases.D, #0]</summary>
  public static void Scatter8BitNarrowing(Vector<ulong> mask, Vector<ulong> addresses, Vector<ulong> data);

  /// <summary>void svst1b_scatter_s32]offset[_s32 ST1B Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<int> mask, sbyte* address, Vector<int> offsets, Vector<int> data);

  /// <summary>void svst1b_scatter_u32]offset[_s32 ST1B Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<int> mask, sbyte* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>void svst1b_scatter_s64]offset[_s64 ST1B Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<long> mask, sbyte* address, Vector<long> offsets, Vector<long> data);

  /// <summary>void svst1b_scatter_u64]offset[_s64 ST1B Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<long> mask, sbyte* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>void svst1b_scatter_s32]offset[_u32 ST1B Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<uint> mask, byte* address, Vector<int> offsets, Vector<uint> data);

  /// <summary>void svst1b_scatter_u32]offset[_u32 ST1B Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<uint> mask, byte* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>void svst1b_scatter_s64]offset[_u64 ST1B Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<ulong> mask, byte* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>void svst1b_scatter_u64]offset[_u64 ST1B Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void Scatter8BitWithByteOffsetsNarrowing(Vector<ulong> mask, byte* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>void svst1_scatter_s64]offset[_f64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<double> mask, double* address, Vector<long> offsets, Vector<double> data);

  /// <summary>void svst1_scatter_u64]offset[_f64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<double> mask, double* address, Vector<ulong> offsets, Vector<double> data);

  /// <summary>void svst1_scatter_s32]offset[_s32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<int> mask, int* address, Vector<int> offsets, Vector<int> data);

  /// <summary>void svst1_scatter_u32]offset[_s32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<int> mask, int* address, Vector<uint> offsets, Vector<int> data);

  /// <summary>void svst1_scatter_s64]offset[_s64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<long> mask, long* address, Vector<long> offsets, Vector<long> data);

  /// <summary>void svst1_scatter_u64]offset[_s64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<long> mask, long* address, Vector<ulong> offsets, Vector<long> data);

  /// <summary>void svst1_scatter_s32]offset[_f32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<float> mask, float* address, Vector<int> offsets, Vector<float> data);

  /// <summary>void svst1_scatter_u32]offset[_f32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<float> mask, float* address, Vector<uint> offsets, Vector<float> data);

  /// <summary>void svst1_scatter_s32]offset[_u32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, SXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<uint> mask, uint* address, Vector<int> offsets, Vector<uint> data);

  /// <summary>void svst1_scatter_u32]offset[_u32 ST1W Zdata.S, Pg, [Xbase, Zoffsets.S, UXTW]</summary>
  public static void ScatterWithByteOffsets(Vector<uint> mask, uint* address, Vector<uint> offsets, Vector<uint> data);

  /// <summary>void svst1_scatter_s64]offset[_u64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<ulong> mask, ulong* address, Vector<long> offsets, Vector<ulong> data);

  /// <summary>void svst1_scatter_u64]offset[_u64 ST1D Zdata.D, Pg, [Xbase, Zoffsets.D]</summary>
  public static void ScatterWithByteOffsets(Vector<ulong> mask, ulong* address, Vector<ulong> offsets, Vector<ulong> data);

  /// <summary>Call `Sve.SetFfr(value)`.</summary>
  public static void SetFfr(Vector<double> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<byte> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<short> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<int> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<long> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<sbyte> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<ushort> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<uint> value);

  /// <summary>void svwrffr(svbool_t op) WRFFR Pop.B</summary>
  public static void SetFfr(Vector<ulong> value);

  /// <summary>Call `Sve.SetFfr(value)`.</summary>
  public static void SetFfr(Vector<float> value);

  /// <summary>svuint8_t svlsl[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svlsl[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svlsl[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) LSL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> ShiftLeftLogical(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint8_t svlsl_wide[_u8]_m(svbool_t pg, svuint8_t op1, svuint64_t op2) svuint8_t svlsl_wide[_u8]_x(svbool_t pg, svuint8_t op1, svuint64_t op2) LSL Ztied1.B, Pg/M, Ztied1.B, Zop2.D LSL Zresult.B, Zop1.B, Zop2.D</summary>
  public static Vector<byte> ShiftLeftLogical(Vector<byte> left, Vector<ulong> right);

  /// <summary>svint16_t svlsl[_s16]_m(svbool_t pg, svint16_t op1, svuint16_t op2) svint16_t svlsl[_s16]_x(svbool_t pg, svint16_t op1, svuint16_t op2) svint16_t svlsl[_s16]_z(svbool_t pg, svint16_t op1, svuint16_t op2) LSL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> ShiftLeftLogical(Vector<short> left, Vector<ushort> right);

  /// <summary>svint16_t svlsl_wide[_s16]_m(svbool_t pg, svint16_t op1, svuint64_t op2) svint16_t svlsl_wide[_s16]_x(svbool_t pg, svint16_t op1, svuint64_t op2) svint16_t svlsl_wide[_s16]_z(svbool_t pg, svint16_t op1, svuint64_t op2) LSL Ztied1.H, Pg/M, Ztied1.H, Zop2.D</summary>
  public static Vector<short> ShiftLeftLogical(Vector<short> left, Vector<ulong> right);

  /// <summary>svint32_t svlsl[_s32]_m(svbool_t pg, svint32_t op1, svuint32_t op2) svint32_t svlsl[_s32]_x(svbool_t pg, svint32_t op1, svuint32_t op2) svint32_t svlsl[_s32]_z(svbool_t pg, svint32_t op1, svuint32_t op2) LSL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> ShiftLeftLogical(Vector<int> left, Vector<uint> right);

  /// <summary>svint32_t svlsl_wide[_s32]_m(svbool_t pg, svint32_t op1, svuint64_t op2) svint32_t svlsl_wide[_s32]_x(svbool_t pg, svint32_t op1, svuint64_t op2) svint32_t svlsl_wide[_s32]_z(svbool_t pg, svint32_t op1, svuint64_t op2) LSL Ztied1.S, Pg/M, Ztied1.S, Zop2.D</summary>
  public static Vector<int> ShiftLeftLogical(Vector<int> left, Vector<ulong> right);

  /// <summary>svint64_t svlsl[_s64]_m(svbool_t pg, svint64_t op1, svuint64_t op2) svint64_t svlsl[_s64]_x(svbool_t pg, svint64_t op1, svuint64_t op2) svint64_t svlsl[_s64]_z(svbool_t pg, svint64_t op1, svuint64_t op2) LSL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> ShiftLeftLogical(Vector<long> left, Vector<ulong> right);

  /// <summary>svint8_t svlsl[_s8]_m(svbool_t pg, svint8_t op1, svuint8_t op2) svint8_t svlsl[_s8]_x(svbool_t pg, svint8_t op1, svuint8_t op2) svint8_t svlsl[_s8]_z(svbool_t pg, svint8_t op1, svuint8_t op2) LSL Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> ShiftLeftLogical(Vector<sbyte> left, Vector<byte> right);

  /// <summary>svint8_t svlsl_wide[_s8]_m(svbool_t pg, svint8_t op1, svuint64_t op2) svint8_t svlsl_wide[_s8]_x(svbool_t pg, svint8_t op1, svuint64_t op2) svint8_t svlsl_wide[_s8]_z(svbool_t pg, svint8_t op1, svuint64_t op2) LSL Ztied1.B, Pg/M, Ztied1.B, Zop2.D</summary>
  public static Vector<sbyte> ShiftLeftLogical(Vector<sbyte> left, Vector<ulong> right);

  /// <summary>svuint16_t svlsl[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svlsl[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svlsl[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) LSL Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> ShiftLeftLogical(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint16_t svlsl_wide[_u16]_m(svbool_t pg, svuint16_t op1, svuint64_t op2) svuint16_t svlsl_wide[_u16]_x(svbool_t pg, svuint16_t op1, svuint64_t op2) svuint16_t svlsl_wide[_u16]_z(svbool_t pg, svuint16_t op1, svuint64_t op2) LSL Ztied1.H, Pg/M, Ztied1.H, Zop2.D</summary>
  public static Vector<ushort> ShiftLeftLogical(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svuint32_t svlsl[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svlsl[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svlsl[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) LSL Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> ShiftLeftLogical(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svlsl_wide[_u32]_m(svbool_t pg, svuint32_t op1, svuint64_t op2) svuint32_t svlsl_wide[_u32]_x(svbool_t pg, svuint32_t op1, svuint64_t op2) svuint32_t svlsl_wide[_u32]_z(svbool_t pg, svuint32_t op1, svuint64_t op2) LSL Ztied1.S, Pg/M, Ztied1.S, Zop2.D</summary>
  public static Vector<uint> ShiftLeftLogical(Vector<uint> left, Vector<ulong> right);

  /// <summary>svuint64_t svlsl[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svlsl[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svlsl[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) LSL Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> ShiftLeftLogical(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint16_t svasr[_s16]_m(svbool_t pg, svint16_t op1, svuint16_t op2) svint16_t svasr[_s16]_x(svbool_t pg, svint16_t op1, svuint16_t op2) svint16_t svasr[_s16]_z(svbool_t pg, svint16_t op1, svuint16_t op2) ASR Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> ShiftRightArithmetic(Vector<short> left, Vector<ushort> right);

  /// <summary>svint16_t svasr_wide[_s16]_m(svbool_t pg, svint16_t op1, svuint64_t op2) svint16_t svasr_wide[_s16]_x(svbool_t pg, svint16_t op1, svuint64_t op2) svint16_t svasr_wide[_s16]_z(svbool_t pg, svint16_t op1, svuint64_t op2) ASR Ztied1.H, Pg/M, Ztied1.H, Zop2.D</summary>
  public static Vector<short> ShiftRightArithmetic(Vector<short> left, Vector<ulong> right);

  /// <summary>svint32_t svasr[_s32]_m(svbool_t pg, svint32_t op1, svuint32_t op2) svint32_t svasr[_s32]_x(svbool_t pg, svint32_t op1, svuint32_t op2) svint32_t svasr[_s32]_z(svbool_t pg, svint32_t op1, svuint32_t op2) ASR Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> ShiftRightArithmetic(Vector<int> left, Vector<uint> right);

  /// <summary>svint32_t svasr_wide[_s32]_m(svbool_t pg, svint32_t op1, svuint64_t op2) svint32_t svasr_wide[_s32]_x(svbool_t pg, svint32_t op1, svuint64_t op2) svint32_t svasr_wide[_s32]_z(svbool_t pg, svint32_t op1, svuint64_t op2) ASR Ztied1.S, Pg/M, Ztied1.S, Zop2.D</summary>
  public static Vector<int> ShiftRightArithmetic(Vector<int> left, Vector<ulong> right);

  /// <summary>svint64_t svasr[_s64]_m(svbool_t pg, svint64_t op1, svuint64_t op2) svint64_t svasr[_s64]_x(svbool_t pg, svint64_t op1, svuint64_t op2) svint64_t svasr[_s64]_z(svbool_t pg, svint64_t op1, svuint64_t op2) ASR Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> ShiftRightArithmetic(Vector<long> left, Vector<ulong> right);

  /// <summary>svint8_t svasr[_s8]_m(svbool_t pg, svint8_t op1, svuint8_t op2) svint8_t svasr[_s8]_x(svbool_t pg, svint8_t op1, svuint8_t op2) svint8_t svasr[_s8]_z(svbool_t pg, svint8_t op1, svuint8_t op2) ASR Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> ShiftRightArithmetic(Vector<sbyte> left, Vector<byte> right);

  /// <summary>svint8_t svasr_wide[_s8]_m(svbool_t pg, svint8_t op1, svuint64_t op2) svint8_t svasr_wide[_s8]_x(svbool_t pg, svint8_t op1, svuint64_t op2) svint8_t svasr_wide[_s8]_z(svbool_t pg, svint8_t op1, svuint64_t op2) ASR Ztied1.B, Pg/M, Ztied1.B, Zop2.D</summary>
  public static Vector<sbyte> ShiftRightArithmetic(Vector<sbyte> left, Vector<ulong> right);

  /// <summary>svint16_t svasrd[_n_s16]_m(svbool_t pg, svint16_t op1, uint64_t imm2) svint16_t svasrd[_n_s16]_x(svbool_t pg, svint16_t op1, uint64_t imm2) svint16_t svasrd[_n_s16]_z(svbool_t pg, svint16_t op1, uint64_t imm2) ASRD Ztied1.H, Pg/M, Ztied1.H, #imm2</summary>
  public static Vector<short> ShiftRightArithmeticForDivide(Vector<short> value, byte control);

  /// <summary>svint32_t svasrd[_n_s32]_m(svbool_t pg, svint32_t op1, uint64_t imm2) svint32_t svasrd[_n_s32]_x(svbool_t pg, svint32_t op1, uint64_t imm2) svint32_t svasrd[_n_s32]_z(svbool_t pg, svint32_t op1, uint64_t imm2) ASRD Ztied1.S, Pg/M, Ztied1.S, #imm2</summary>
  public static Vector<int> ShiftRightArithmeticForDivide(Vector<int> value, byte control);

  /// <summary>svint64_t svasrd[_n_s64]_m(svbool_t pg, svint64_t op1, uint64_t imm2) svint64_t svasrd[_n_s64]_x(svbool_t pg, svint64_t op1, uint64_t imm2) svint64_t svasrd[_n_s64]_z(svbool_t pg, svint64_t op1, uint64_t imm2) ASRD Ztied1.D, Pg/M, Ztied1.D, #imm2</summary>
  public static Vector<long> ShiftRightArithmeticForDivide(Vector<long> value, byte control);

  /// <summary>svint8_t svasrd[_n_s8]_m(svbool_t pg, svint8_t op1, uint64_t imm2) svint8_t svasrd[_n_s8]_x(svbool_t pg, svint8_t op1, uint64_t imm2) svint8_t svasrd[_n_s8]_z(svbool_t pg, svint8_t op1, uint64_t imm2) ASRD Ztied1.B, Pg/M, Ztied1.B, #imm2</summary>
  public static Vector<sbyte> ShiftRightArithmeticForDivide(Vector<sbyte> value, byte control);

  /// <summary>svuint8_t svlsr[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svlsr[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svlsr[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) LSR Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> ShiftRightLogical(Vector<byte> left, Vector<byte> right);

  /// <summary>svuint8_t svlsr_wide[_u8]_m(svbool_t pg, svuint8_t op1, svuint64_t op2) svuint8_t svlsr_wide[_u8]_x(svbool_t pg, svuint8_t op1, svuint64_t op2) svuint8_t svlsr_wide[_u8]_z(svbool_t pg, svuint8_t op1, svuint64_t op2) LSR Ztied1.B, Pg/M, Ztied1.B, Zop2.D</summary>
  public static Vector<byte> ShiftRightLogical(Vector<byte> left, Vector<ulong> right);

  /// <summary>svuint16_t svlsr[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svlsr[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svlsr[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) LSR Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> ShiftRightLogical(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint16_t svlsr_wide[_u16]_m(svbool_t pg, svuint16_t op1, svuint64_t op2) svuint16_t svlsr_wide[_u16]_x(svbool_t pg, svuint16_t op1, svuint64_t op2) svuint16_t svlsr_wide[_u16]_z(svbool_t pg, svuint16_t op1, svuint64_t op2) LSR Ztied1.H, Pg/M, Ztied1.H, Zop2.D</summary>
  public static Vector<ushort> ShiftRightLogical(Vector<ushort> left, Vector<ulong> right);

  /// <summary>svuint32_t svlsr[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svlsr[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svlsr[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) LSR Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> ShiftRightLogical(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint32_t svlsr_wide[_u32]_m(svbool_t pg, svuint32_t op1, svuint64_t op2) svuint32_t svlsr_wide[_u32]_x(svbool_t pg, svuint32_t op1, svuint64_t op2) svuint32_t svlsr_wide[_u32]_z(svbool_t pg, svuint32_t op1, svuint64_t op2) LSR Ztied1.S, Pg/M, Ztied1.S, Zop2.D</summary>
  public static Vector<uint> ShiftRightLogical(Vector<uint> left, Vector<ulong> right);

  /// <summary>svuint64_t svlsr[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svlsr[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svlsr[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) LSR Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> ShiftRightLogical(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svint32_t svexth[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svexth[_s32]_x(svbool_t pg, svint32_t op) svint32_t svexth[_s32]_z(svbool_t pg, svint32_t op) SXTH Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> SignExtend16(Vector<int> value);

  /// <summary>svint64_t svexth[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svexth[_s64]_x(svbool_t pg, svint64_t op) svint64_t svexth[_s64]_z(svbool_t pg, svint64_t op) SXTH Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> SignExtend16(Vector<long> value);

  /// <summary>svint64_t svextw[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svextw[_s64]_x(svbool_t pg, svint64_t op) svint64_t svextw[_s64]_z(svbool_t pg, svint64_t op) SXTW Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> SignExtend32(Vector<long> value);

  /// <summary>svint16_t svextb[_s16]_m(svint16_t inactive, svbool_t pg, svint16_t op) svint16_t svextb[_s16]_x(svbool_t pg, svint16_t op) svint16_t svextb[_s16]_z(svbool_t pg, svint16_t op) SXTB Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<short> SignExtend8(Vector<short> value);

  /// <summary>svint32_t svextb[_s32]_m(svint32_t inactive, svbool_t pg, svint32_t op) svint32_t svextb[_s32]_x(svbool_t pg, svint32_t op) svint32_t svextb[_s32]_z(svbool_t pg, svint32_t op) SXTB Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<int> SignExtend8(Vector<int> value);

  /// <summary>svint64_t svextb[_s64]_m(svint64_t inactive, svbool_t pg, svint64_t op) svint64_t svextb[_s64]_x(svbool_t pg, svint64_t op) svint64_t svextb[_s64]_z(svbool_t pg, svint64_t op) SXTB Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<long> SignExtend8(Vector<long> value);

  /// <summary>svint16_t svunpklo_s16 SUNPKLO Zresult.H, Zop.B</summary>
  public static Vector<short> SignExtendWideningLower(Vector<sbyte> value);

  /// <summary>svint32_t svunpklo_s32 SUNPKLO Zresult.S, Zop.H</summary>
  public static Vector<int> SignExtendWideningLower(Vector<short> value);

  /// <summary>svint64_t svunpklo_s64 SUNPKLO Zresult.D, Zop.S</summary>
  public static Vector<long> SignExtendWideningLower(Vector<int> value);

  /// <summary>svint16_t svunpkhi_s16 SUNPKHI Zresult.H, Zop.B</summary>
  public static Vector<short> SignExtendWideningUpper(Vector<sbyte> value);

  /// <summary>svint32_t svunpkhi_s32 SUNPKHI Zresult.S, Zop.H</summary>
  public static Vector<int> SignExtendWideningUpper(Vector<short> value);

  /// <summary>svint64_t svunpkhi_s64 SUNPKHI Zresult.D, Zop.S</summary>
  public static Vector<long> SignExtendWideningUpper(Vector<int> value);

  /// <summary>svuint8_t svsplice_u8 SPLICE Ztied1.B, Pg, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> Splice(Vector<byte> mask, Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svsplice_f64 SPLICE Ztied1.D, Pg, Ztied1.D, Zop2.D</summary>
  public static Vector<double> Splice(Vector<double> mask, Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svsplice_s16 SPLICE Ztied1.H, Pg, Ztied1.H, Zop2.H</summary>
  public static Vector<short> Splice(Vector<short> mask, Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svsplice_s32 SPLICE Ztied1.S, Pg, Ztied1.S, Zop2.S</summary>
  public static Vector<int> Splice(Vector<int> mask, Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svsplice_s64 SPLICE Ztied1.D, Pg, Ztied1.D, Zop2.D</summary>
  public static Vector<long> Splice(Vector<long> mask, Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svsplice_s8 SPLICE Ztied1.B, Pg, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> Splice(Vector<sbyte> mask, Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svsplice_f32 SPLICE Ztied1.S, Pg, Ztied1.S, Zop2.S</summary>
  public static Vector<float> Splice(Vector<float> mask, Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svsplice_u16 SPLICE Ztied1.H, Pg, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> Splice(Vector<ushort> mask, Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svsplice_u32 SPLICE Ztied1.S, Pg, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> Splice(Vector<uint> mask, Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svsplice_u64 SPLICE Ztied1.D, Pg, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> Splice(Vector<ulong> mask, Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svsqrt[_f64]_m(svfloat64_t inactive, svbool_t pg, svfloat64_t op) svfloat64_t svsqrt[_f64]_x(svbool_t pg, svfloat64_t op) svfloat64_t svsqrt[_f64]_z(svbool_t pg, svfloat64_t op) FSQRT Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<double> Sqrt(Vector<double> value);

  /// <summary>svfloat32_t svsqrt[_f32]_m(svfloat32_t inactive, svbool_t pg, svfloat32_t op) svfloat32_t svsqrt[_f32]_x(svbool_t pg, svfloat32_t op) svfloat32_t svsqrt[_f32]_z(svbool_t pg, svfloat32_t op) FSQRT Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<float> Sqrt(Vector<float> value);

  /// <summary>void svst1_u8 ST1B Zdata.B, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<byte> mask, byte* address, Vector<byte> data);

  /// <summary>void svst2_u8 ST2B {Zdata0.B, Zdata1.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<byte> mask, byte* address, ValueTuple<Vector<byte>,Vector<byte>> data);

  /// <summary>void svst3_u8 ST3B {Zdata0.B - Zdata2.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<byte> mask, byte* address, ValueTuple<Vector<byte>,Vector<byte>,Vector<byte>> data);

  /// <summary>void svst4_u8 ST4B {Zdata0.B - Zdata3.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<byte> mask, byte* address, ValueTuple<Vector<byte>,Vector<byte>,Vector<byte>,Vector<byte>> data);

  /// <summary>void svst1_f64 ST1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<double> mask, double* address, Vector<double> data);

  /// <summary>void svst2_f64 ST2D {Zdata0.D, Zdata1.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<double> mask, double* address, ValueTuple<Vector<double>,Vector<double>> data);

  /// <summary>void svst3_f64 ST3D {Zdata0.D - Zdata2.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<double> mask, double* address, ValueTuple<Vector<double>,Vector<double>,Vector<double>> data);

  /// <summary>void svst4_f64 ST4D {Zdata0.D - Zdata3.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<double> mask, double* address, ValueTuple<Vector<double>,Vector<double>,Vector<double>,Vector<double>> data);

  /// <summary>void svst1_s16 ST1H Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<short> mask, short* address, Vector<short> data);

  /// <summary>void svst2_s16 ST2H {Zdata0.H, Zdata1.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<short> mask, short* address, ValueTuple<Vector<short>,Vector<short>> data);

  /// <summary>void svst3_s16 ST3H {Zdata0.H - Zdata2.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<short> mask, short* address, ValueTuple<Vector<short>,Vector<short>,Vector<short>> data);

  /// <summary>void svst4_s16 ST4H {Zdata0.H - Zdata3.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<short> mask, short* address, ValueTuple<Vector<short>,Vector<short>,Vector<short>,Vector<short>> data);

  /// <summary>void svst1_s32 ST1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<int> mask, int* address, Vector<int> data);

  /// <summary>void svst2_s32 ST2W {Zdata0.S, Zdata1.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<int> mask, int* address, ValueTuple<Vector<int>,Vector<int>> data);

  /// <summary>void svst3_s32 ST3W {Zdata0.S - Zdata2.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<int> mask, int* address, ValueTuple<Vector<int>,Vector<int>,Vector<int>> data);

  /// <summary>void svst4_s32 ST4W {Zdata0.S - Zdata3.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<int> mask, int* address, ValueTuple<Vector<int>,Vector<int>,Vector<int>,Vector<int>> data);

  /// <summary>void svst1_s64 ST1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<long> mask, long* address, Vector<long> data);

  /// <summary>void svst2_s64 ST2D {Zdata0.D, Zdata1.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<long> mask, long* address, ValueTuple<Vector<long>,Vector<long>> data);

  /// <summary>void svst3_s64 ST3D {Zdata0.D - Zdata2.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<long> mask, long* address, ValueTuple<Vector<long>,Vector<long>,Vector<long>> data);

  /// <summary>void svst4_s64 ST4D {Zdata0.D - Zdata3.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<long> mask, long* address, ValueTuple<Vector<long>,Vector<long>,Vector<long>,Vector<long>> data);

  /// <summary>void svst1_s8 ST1B Zdata.B, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<sbyte> mask, sbyte* address, Vector<sbyte> data);

  /// <summary>void svst2_s8 ST2B {Zdata0.B, Zdata1.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<sbyte> mask, sbyte* address, ValueTuple<Vector<sbyte>,Vector<sbyte>> data);

  /// <summary>void svst3_s8 ST3B {Zdata0.B - Zdata2.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<sbyte> mask, sbyte* address, ValueTuple<Vector<sbyte>,Vector<sbyte>,Vector<sbyte>> data);

  /// <summary>void svst4_s8 ST4B {Zdata0.B - Zdata3.B}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<sbyte> mask, sbyte* address, ValueTuple<Vector<sbyte>,Vector<sbyte>,Vector<sbyte>,Vector<sbyte>> data);

  /// <summary>void svst1_f32 ST1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<float> mask, float* address, Vector<float> data);

  /// <summary>void svst2_f32 ST2W {Zdata0.S, Zdata1.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<float> mask, float* address, ValueTuple<Vector<float>,Vector<float>> data);

  /// <summary>void svst3_f32 ST3W {Zdata0.S - Zdata2.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<float> mask, float* address, ValueTuple<Vector<float>,Vector<float>,Vector<float>> data);

  /// <summary>void svst4_f32 ST4W {Zdata0.S - Zdata3.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<float> mask, float* address, ValueTuple<Vector<float>,Vector<float>,Vector<float>,Vector<float>> data);

  /// <summary>void svst1_u16 ST1H Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ushort> mask, ushort* address, Vector<ushort> data);

  /// <summary>void svst2_u16 ST2H {Zdata0.H, Zdata1.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ushort> mask, ushort* address, ValueTuple<Vector<ushort>,Vector<ushort>> data);

  /// <summary>void svst3_u16 ST3H {Zdata0.H - Zdata2.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ushort> mask, ushort* address, ValueTuple<Vector<ushort>,Vector<ushort>,Vector<ushort>> data);

  /// <summary>void svst4_u16 ST4H {Zdata0.H - Zdata3.H}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ushort> mask, ushort* address, ValueTuple<Vector<ushort>,Vector<ushort>,Vector<ushort>,Vector<ushort>> data);

  /// <summary>void svst1_u32 ST1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<uint> mask, uint* address, Vector<uint> data);

  /// <summary>void svst2_u32 ST2W {Zdata0.S, Zdata1.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<uint> mask, uint* address, ValueTuple<Vector<uint>,Vector<uint>> data);

  /// <summary>void svst3_u32 ST3W {Zdata0.S - Zdata2.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<uint> mask, uint* address, ValueTuple<Vector<uint>,Vector<uint>,Vector<uint>> data);

  /// <summary>void svst4_u32 ST4W {Zdata0.S - Zdata3.S}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<uint> mask, uint* address, ValueTuple<Vector<uint>,Vector<uint>,Vector<uint>,Vector<uint>> data);

  /// <summary>void svst1_u64 ST1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ulong> mask, ulong* address, Vector<ulong> data);

  /// <summary>void svst2_u64 ST2D {Zdata0.D, Zdata1.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ulong> mask, ulong* address, ValueTuple<Vector<ulong>,Vector<ulong>> data);

  /// <summary>void svst3_u64 ST3D {Zdata0.D - Zdata2.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ulong> mask, ulong* address, ValueTuple<Vector<ulong>,Vector<ulong>,Vector<ulong>> data);

  /// <summary>void svst4_u64 ST4D {Zdata0.D - Zdata3.D}, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreAndZip(Vector<ulong> mask, ulong* address, ValueTuple<Vector<ulong>,Vector<ulong>,Vector<ulong>,Vector<ulong>> data);

  /// <summary>void svst1b_s16 ST1B Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<short> mask, sbyte* address, Vector<short> data);

  /// <summary>void svst1b_s32 ST1B Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<int> mask, sbyte* address, Vector<int> data);

  /// <summary>void svst1h_s32 ST1H Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<int> mask, short* address, Vector<int> data);

  /// <summary>void svst1b_s64 ST1B Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<long> mask, sbyte* address, Vector<long> data);

  /// <summary>void svst1h_s64 ST1H Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<long> mask, short* address, Vector<long> data);

  /// <summary>void svst1w_s64 ST1W Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<long> mask, int* address, Vector<long> data);

  /// <summary>void svst1b_u16 ST1B Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<ushort> mask, byte* address, Vector<ushort> data);

  /// <summary>void svst1b_u32 ST1B Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<uint> mask, byte* address, Vector<uint> data);

  /// <summary>void svst1h_u32 ST1H Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<uint> mask, ushort* address, Vector<uint> data);

  /// <summary>void svst1b_u64 ST1B Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<ulong> mask, byte* address, Vector<ulong> data);

  /// <summary>void svst1h_u64 ST1H Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<ulong> mask, ushort* address, Vector<ulong> data);

  /// <summary>void svst1w_u64 ST1W Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNarrowing(Vector<ulong> mask, uint* address, Vector<ulong> data);

  /// <summary>void svstnt1_u8 STNT1B Zdata.B, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<byte> mask, byte* address, Vector<byte> data);

  /// <summary>void svstnt1_f64 STNT1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<double> mask, double* address, Vector<double> data);

  /// <summary>void svstnt1_s16 STNT1H Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<short> mask, short* address, Vector<short> data);

  /// <summary>void svstnt1_s32 STNT1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<int> mask, int* address, Vector<int> data);

  /// <summary>void svstnt1_s64 STNT1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<long> mask, long* address, Vector<long> data);

  /// <summary>void svstnt1_s8 STNT1B Zdata.B, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<sbyte> mask, sbyte* address, Vector<sbyte> data);

  /// <summary>void svstnt1_f32 STNT1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<float> mask, float* address, Vector<float> data);

  /// <summary>void svstnt1_u16 STNT1H Zdata.H, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<ushort> mask, ushort* address, Vector<ushort> data);

  /// <summary>void svstnt1_u32 STNT1W Zdata.S, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<uint> mask, uint* address, Vector<uint> data);

  /// <summary>void svstnt1_u64 STNT1D Zdata.D, Pg, [Xbase, #0, MUL VL]</summary>
  public static void StoreNonTemporal(Vector<ulong> mask, ulong* address, Vector<ulong> data);

  /// <summary>svuint8_t svsub[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svsub[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t svsub[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) SUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> Subtract(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svsub[_f64]_m(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svsub[_f64]_x(svbool_t pg, svfloat64_t op1, svfloat64_t op2) svfloat64_t svsub[_f64]_z(svbool_t pg, svfloat64_t op1, svfloat64_t op2) FSUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<double> Subtract(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svsub[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svsub[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t svsub[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) SUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> Subtract(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svsub[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svsub[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t svsub[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) SUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> Subtract(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svsub[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svsub[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t svsub[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) SUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> Subtract(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svsub[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svsub[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t svsub[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) SUB Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> Subtract(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svsub[_f32]_m(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svsub[_f32]_x(svbool_t pg, svfloat32_t op1, svfloat32_t op2) svfloat32_t svsub[_f32]_z(svbool_t pg, svfloat32_t op1, svfloat32_t op2) FSUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<float> Subtract(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svsub[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svsub[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t svsub[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) SUB Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> Subtract(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svsub[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svsub[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t svsub[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) SUB Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> Subtract(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svsub[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svsub[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t svsub[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) SUB Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> Subtract(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svqsub_u8 UQSUB Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> SubtractSaturate(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t svqsub_s16 SQSUB Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> SubtractSaturate(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svqsub_s32 SQSUB Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> SubtractSaturate(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svqsub_s64 SQSUB Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> SubtractSaturate(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svqsub_s8 SQSUB Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> SubtractSaturate(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t svqsub_u16 UQSUB Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> SubtractSaturate(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svqsub_u32 UQSUB Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> SubtractSaturate(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svqsub_u64 UQSUB Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> SubtractSaturate(Vector<ulong> left, Vector<ulong> right);

  /// <summary>Call `Sve.TestAnyTrue(mask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestAnyTrue(Vector<double> mask, Vector<double> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<byte> mask, Vector<byte> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<short> mask, Vector<short> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<int> mask, Vector<int> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<long> mask, Vector<long> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<sbyte> mask, Vector<sbyte> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<ushort> mask, Vector<ushort> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<uint> mask, Vector<uint> rightMask);

  /// <summary>bool svptest_any(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestAnyTrue(Vector<ulong> mask, Vector<ulong> rightMask);

  /// <summary>Call `Sve.TestAnyTrue(mask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestAnyTrue(Vector<float> mask, Vector<float> rightMask);

  /// <summary>Call `Sve.TestFirstTrue(leftMask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestFirstTrue(Vector<double> leftMask, Vector<double> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<byte> leftMask, Vector<byte> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<short> leftMask, Vector<short> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<int> leftMask, Vector<int> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<long> leftMask, Vector<long> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<sbyte> leftMask, Vector<sbyte> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<ushort> leftMask, Vector<ushort> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<uint> leftMask, Vector<uint> rightMask);

  /// <summary>bool svptest_first(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestFirstTrue(Vector<ulong> leftMask, Vector<ulong> rightMask);

  /// <summary>Call `Sve.TestFirstTrue(leftMask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestFirstTrue(Vector<float> leftMask, Vector<float> rightMask);

  /// <summary>Call `Sve.TestLastTrue(leftMask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestLastTrue(Vector<double> leftMask, Vector<double> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<byte> leftMask, Vector<byte> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<short> leftMask, Vector<short> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<int> leftMask, Vector<int> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<long> leftMask, Vector<long> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<sbyte> leftMask, Vector<sbyte> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<ushort> leftMask, Vector<ushort> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<uint> leftMask, Vector<uint> rightMask);

  /// <summary>bool svptest_last(svbool_t pg, svbool_t op) PTEST</summary>
  public static bool TestLastTrue(Vector<ulong> leftMask, Vector<ulong> rightMask);

  /// <summary>Call `Sve.TestLastTrue(leftMask, rightMask)` to obtain a `bool` value.</summary>
  public static bool TestLastTrue(Vector<float> leftMask, Vector<float> rightMask);

  /// <summary>svuint8_t svtrn1_u8 TRN1 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> TransposeEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svtrn1_f64 TRN1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> TransposeEven(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svtrn1_s16 TRN1 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> TransposeEven(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svtrn1_s32 TRN1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> TransposeEven(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svtrn1_s64 TRN1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> TransposeEven(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svtrn1_s8 TRN1 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> TransposeEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svtrn1_f32 TRN1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> TransposeEven(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svtrn1_u16 TRN1 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> TransposeEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svtrn1_u32 TRN1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> TransposeEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svtrn1_u64 TRN1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> TransposeEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svtrn2_u8 TRN2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> TransposeOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svtrn2_f64 TRN2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> TransposeOdd(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svtrn2_s16 TRN2 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> TransposeOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svtrn2_s32 TRN2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> TransposeOdd(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svtrn2_s64 TRN2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> TransposeOdd(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svtrn2_s8 TRN2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> TransposeOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svtrn2_f32 TRN2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> TransposeOdd(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svtrn2_u16 TRN2 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> TransposeOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svtrn2_u32 TRN2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> TransposeOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svtrn2_u64 TRN2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> TransposeOdd(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svfloat64_t svtmad_f64 FTMAD Ztied1.D, Ztied1.D, Zop2.D, #imm3</summary>
  public static Vector<double> TrigonometricMultiplyAddCoefficient(Vector<double> left, Vector<double> right, byte control);

  /// <summary>svfloat32_t svtmad_f32 FTMAD Ztied1.S, Ztied1.S, Zop2.S, #imm3</summary>
  public static Vector<float> TrigonometricMultiplyAddCoefficient(Vector<float> left, Vector<float> right, byte control);

  /// <summary>svfloat64_t svtssel_f64 FTSSEL Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> TrigonometricSelectCoefficient(Vector<double> value, Vector<ulong> selector);

  /// <summary>svfloat32_t svtssel_f32 FTSSEL Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> TrigonometricSelectCoefficient(Vector<float> value, Vector<uint> selector);

  /// <summary>svfloat64_t svtsmul_f64 FTSMUL Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> TrigonometricStartingValue(Vector<double> value, Vector<ulong> sign);

  /// <summary>svfloat32_t svtsmul_f32 FTSMUL Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> TrigonometricStartingValue(Vector<float> value, Vector<uint> sign);

  /// <summary>svuint8_t svuzp1_u8 svbool_t svuzp1_b8(svbool_t op1, svbool_t op2)</summary>
  public static Vector<byte> UnzipEven(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svuzp1_f64 UZP1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> UnzipEven(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svuzp1_s16 UZP1 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> UnzipEven(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svuzp1_s32 UZP1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> UnzipEven(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svuzp1_s64 UZP1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> UnzipEven(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svuzp1_s8 UZP1 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> UnzipEven(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svuzp1_f32 UZP1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> UnzipEven(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svuzp1_u16 UZP1 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> UnzipEven(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svuzp1_u32 UZP1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> UnzipEven(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svuzp1_u64 UZP1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> UnzipEven(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svuzp2_u8 UZP2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> UnzipOdd(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svuzp2_f64 UZP2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> UnzipOdd(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svuzp2_s16 UZP2 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> UnzipOdd(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svuzp2_s32 UZP2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> UnzipOdd(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svuzp2_s64 UZP2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> UnzipOdd(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svuzp2_s8 UZP2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> UnzipOdd(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svuzp2_f32 UZP2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> UnzipOdd(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svuzp2_u16 UZP2 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<ushort> UnzipOdd(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svuzp2_u32 UZP2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<uint> UnzipOdd(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svuzp2_u64 UZP2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<ulong> UnzipOdd(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svtbl_u8 TBL Zresult.B, {Zdata.B}, Zindices.B</summary>
  public static Vector<byte> VectorTableLookup(Vector<byte> data, Vector<byte> indices);

  /// <summary>svfloat64_t svtbl_f64 TBL Zresult.D, {Zdata.D}, Zindices.D</summary>
  public static Vector<double> VectorTableLookup(Vector<double> data, Vector<ulong> indices);

  /// <summary>svint16_t svtbl_s16 TBL Zresult.H, {Zdata.H}, Zindices.H</summary>
  public static Vector<short> VectorTableLookup(Vector<short> data, Vector<ushort> indices);

  /// <summary>svint32_t svtbl_s32 TBL Zresult.S, {Zdata.S}, Zindices.S</summary>
  public static Vector<int> VectorTableLookup(Vector<int> data, Vector<uint> indices);

  /// <summary>svint64_t svtbl_s64 TBL Zresult.D, {Zdata.D}, Zindices.D</summary>
  public static Vector<long> VectorTableLookup(Vector<long> data, Vector<ulong> indices);

  /// <summary>svint8_t svtbl_s8 TBL Zresult.B, {Zdata.B}, Zindices.B</summary>
  public static Vector<sbyte> VectorTableLookup(Vector<sbyte> data, Vector<byte> indices);

  /// <summary>svfloat32_t svtbl_f32 TBL Zresult.S, {Zdata.S}, Zindices.S</summary>
  public static Vector<float> VectorTableLookup(Vector<float> data, Vector<uint> indices);

  /// <summary>svuint16_t svtbl_u16 TBL Zresult.H, {Zdata.H}, Zindices.H</summary>
  public static Vector<ushort> VectorTableLookup(Vector<ushort> data, Vector<ushort> indices);

  /// <summary>svuint32_t svtbl_u32 TBL Zresult.S, {Zdata.S}, Zindices.S</summary>
  public static Vector<uint> VectorTableLookup(Vector<uint> data, Vector<uint> indices);

  /// <summary>svuint64_t svtbl_u64 TBL Zresult.D, {Zdata.D}, Zindices.D</summary>
  public static Vector<ulong> VectorTableLookup(Vector<ulong> data, Vector<ulong> indices);

  /// <summary>svuint8_t sveor[_u8]_m(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t sveor[_u8]_x(svbool_t pg, svuint8_t op1, svuint8_t op2) svuint8_t sveor[_u8]_z(svbool_t pg, svuint8_t op1, svuint8_t op2) EOR Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<byte> Xor(Vector<byte> left, Vector<byte> right);

  /// <summary>svint16_t sveor[_s16]_m(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t sveor[_s16]_x(svbool_t pg, svint16_t op1, svint16_t op2) svint16_t sveor[_s16]_z(svbool_t pg, svint16_t op1, svint16_t op2) EOR Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<short> Xor(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t sveor[_s32]_m(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t sveor[_s32]_x(svbool_t pg, svint32_t op1, svint32_t op2) svint32_t sveor[_s32]_z(svbool_t pg, svint32_t op1, svint32_t op2) EOR Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<int> Xor(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t sveor[_s64]_m(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t sveor[_s64]_x(svbool_t pg, svint64_t op1, svint64_t op2) svint64_t sveor[_s64]_z(svbool_t pg, svint64_t op1, svint64_t op2) EOR Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<long> Xor(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t sveor[_s8]_m(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t sveor[_s8]_x(svbool_t pg, svint8_t op1, svint8_t op2) svint8_t sveor[_s8]_z(svbool_t pg, svint8_t op1, svint8_t op2) EOR Ztied1.B, Pg/M, Ztied1.B, Zop2.B</summary>
  public static Vector<sbyte> Xor(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svuint16_t sveor[_u16]_m(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t sveor[_u16]_x(svbool_t pg, svuint16_t op1, svuint16_t op2) svuint16_t sveor[_u16]_z(svbool_t pg, svuint16_t op1, svuint16_t op2) EOR Ztied1.H, Pg/M, Ztied1.H, Zop2.H</summary>
  public static Vector<ushort> Xor(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t sveor[_u32]_m(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t sveor[_u32]_x(svbool_t pg, svuint32_t op1, svuint32_t op2) svuint32_t sveor[_u32]_z(svbool_t pg, svuint32_t op1, svuint32_t op2) EOR Ztied1.S, Pg/M, Ztied1.S, Zop2.S</summary>
  public static Vector<uint> Xor(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t sveor[_u64]_m(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t sveor[_u64]_x(svbool_t pg, svuint64_t op1, svuint64_t op2) svuint64_t sveor[_u64]_z(svbool_t pg, svuint64_t op1, svuint64_t op2) EOR Ztied1.D, Pg/M, Ztied1.D, Zop2.D</summary>
  public static Vector<ulong> Xor(Vector<ulong> left, Vector<ulong> right);

  /// <summary>uint8_t sveorv_u8 EORV Bresult, Pg, Zop.B</summary>
  public static Vector<byte> XorAcross(Vector<byte> value);

  /// <summary>int16_t sveorv_s16 EORV Hresult, Pg, Zop.H</summary>
  public static Vector<short> XorAcross(Vector<short> value);

  /// <summary>int32_t sveorv_s32 EORV Sresult, Pg, Zop.S</summary>
  public static Vector<int> XorAcross(Vector<int> value);

  /// <summary>int64_t sveorv_s64 EORV Dresult, Pg, Zop.D</summary>
  public static Vector<long> XorAcross(Vector<long> value);

  /// <summary>int8_t sveorv_s8 EORV Bresult, Pg, Zop.B</summary>
  public static Vector<sbyte> XorAcross(Vector<sbyte> value);

  /// <summary>uint16_t sveorv_u16 EORV Hresult, Pg, Zop.H</summary>
  public static Vector<ushort> XorAcross(Vector<ushort> value);

  /// <summary>uint32_t sveorv_u32 EORV Sresult, Pg, Zop.S</summary>
  public static Vector<uint> XorAcross(Vector<uint> value);

  /// <summary>uint64_t sveorv_u64 EORV Dresult, Pg, Zop.D</summary>
  public static Vector<ulong> XorAcross(Vector<ulong> value);

  /// <summary>svuint32_t svexth[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svexth[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svexth[_u32]_z(svbool_t pg, svuint32_t op) UXTH Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ZeroExtend16(Vector<uint> value);

  /// <summary>svuint64_t svexth[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svexth[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svexth[_u64]_z(svbool_t pg, svuint64_t op) UXTH Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ZeroExtend16(Vector<ulong> value);

  /// <summary>svuint64_t svextw[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svextw[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svextw[_u64]_z(svbool_t pg, svuint64_t op) UXTW Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ZeroExtend32(Vector<ulong> value);

  /// <summary>svuint16_t svextb[_u16]_m(svuint16_t inactive, svbool_t pg, svuint16_t op) svuint16_t svextb[_u16]_x(svbool_t pg, svuint16_t op) svuint16_t svextb[_u16]_z(svbool_t pg, svuint16_t op) UXTB Zresult.H, Pg/M, Zop.H</summary>
  public static Vector<ushort> ZeroExtend8(Vector<ushort> value);

  /// <summary>svuint32_t svextb[_u32]_m(svuint32_t inactive, svbool_t pg, svuint32_t op) svuint32_t svextb[_u32]_x(svbool_t pg, svuint32_t op) svuint32_t svextb[_u32]_z(svbool_t pg, svuint32_t op) UXTB Zresult.S, Pg/M, Zop.S</summary>
  public static Vector<uint> ZeroExtend8(Vector<uint> value);

  /// <summary>svuint64_t svextb[_u64]_m(svuint64_t inactive, svbool_t pg, svuint64_t op) svuint64_t svextb[_u64]_x(svbool_t pg, svuint64_t op) svuint64_t svextb[_u64]_z(svbool_t pg, svuint64_t op) UXTB Zresult.D, Pg/M, Zop.D</summary>
  public static Vector<ulong> ZeroExtend8(Vector<ulong> value);

  /// <summary>svuint16_t svunpklo_u16 UUNPKLO Zresult.H, Zop.B</summary>
  public static Vector<ushort> ZeroExtendWideningLower(Vector<byte> value);

  /// <summary>svuint32_t svunpklo_u32 UUNPKLO Zresult.S, Zop.H</summary>
  public static Vector<uint> ZeroExtendWideningLower(Vector<ushort> value);

  /// <summary>svuint64_t svunpklo_u64 UUNPKLO Zresult.D, Zop.S</summary>
  public static Vector<ulong> ZeroExtendWideningLower(Vector<uint> value);

  /// <summary>svuint16_t svunpkhi_u16 UUNPKHI Zresult.H, Zop.B</summary>
  public static Vector<ushort> ZeroExtendWideningUpper(Vector<byte> value);

  /// <summary>svuint32_t svunpkhi_u32 UUNPKHI Zresult.S, Zop.H</summary>
  public static Vector<uint> ZeroExtendWideningUpper(Vector<ushort> value);

  /// <summary>svuint64_t svunpkhi_u64 UUNPKHI Zresult.D, Zop.S</summary>
  public static Vector<ulong> ZeroExtendWideningUpper(Vector<uint> value);

  /// <summary>svuint8_t svzip2_u8 ZIP2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<byte> ZipHigh(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svzip2_f64 ZIP2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> ZipHigh(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svzip2_s16 ZIP2 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> ZipHigh(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svzip2_s32 ZIP2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> ZipHigh(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svzip2_s64 ZIP2 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> ZipHigh(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svzip2_s8 ZIP2 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> ZipHigh(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svzip2_f32 ZIP2 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> ZipHigh(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svzip2_u16 ZIP2 Zresult.H, Zop1.H, Zop2.H svbool_t svzip2_b16(svbool_t op1, svbool_t op2) ZIP2 Presult.H, Pop1.H, Pop2.H</summary>
  public static Vector<ushort> ZipHigh(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svzip2_u32 ZIP2 Zresult.S, Zop1.S, Zop2.S svbool_t svzip2_b32(svbool_t op1, svbool_t op2) ZIP2 Presult.S, Pop1.S, Pop2.S</summary>
  public static Vector<uint> ZipHigh(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svzip2_u64 ZIP2 Zresult.D, Zop1.D, Zop2.D svbool_t svzip2_b64(svbool_t op1, svbool_t op2) ZIP2 Presult.D, Pop1.D, Pop2.D</summary>
  public static Vector<ulong> ZipHigh(Vector<ulong> left, Vector<ulong> right);

  /// <summary>svuint8_t svzip1_u8 ZIP1 Zresult.B, Zop1.B, Zop2.B svbool_t svzip1_b8(svbool_t op1, svbool_t op2) ZIP1 Presult.B, Pop1.B, Pop2.B</summary>
  public static Vector<byte> ZipLow(Vector<byte> left, Vector<byte> right);

  /// <summary>svfloat64_t svzip1_f64 ZIP1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<double> ZipLow(Vector<double> left, Vector<double> right);

  /// <summary>svint16_t svzip1_s16 ZIP1 Zresult.H, Zop1.H, Zop2.H</summary>
  public static Vector<short> ZipLow(Vector<short> left, Vector<short> right);

  /// <summary>svint32_t svzip1_s32 ZIP1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<int> ZipLow(Vector<int> left, Vector<int> right);

  /// <summary>svint64_t svzip1_s64 ZIP1 Zresult.D, Zop1.D, Zop2.D</summary>
  public static Vector<long> ZipLow(Vector<long> left, Vector<long> right);

  /// <summary>svint8_t svzip1_s8 ZIP1 Zresult.B, Zop1.B, Zop2.B</summary>
  public static Vector<sbyte> ZipLow(Vector<sbyte> left, Vector<sbyte> right);

  /// <summary>svfloat32_t svzip1_f32 ZIP1 Zresult.S, Zop1.S, Zop2.S</summary>
  public static Vector<float> ZipLow(Vector<float> left, Vector<float> right);

  /// <summary>svuint16_t svzip1_u16 ZIP1 Zresult.H, Zop1.H, Zop2.H svbool_t svzip1_b16(svbool_t op1, svbool_t op2) ZIP1 Presult.H, Pop1.H, Pop2.H</summary>
  public static Vector<ushort> ZipLow(Vector<ushort> left, Vector<ushort> right);

  /// <summary>svuint32_t svzip1_u32 ZIP1 Zresult.S, Zop1.S, Zop2.S svbool_t svzip1_b32(svbool_t op1, svbool_t op2) ZIP1 Presult.S, Pop1.S, Pop2.S</summary>
  public static Vector<uint> ZipLow(Vector<uint> left, Vector<uint> right);

  /// <summary>svuint64_t svzip1_u64 ZIP1 Zresult.D, Zop1.D, Zop2.D svbool_t svzip1_b64(svbool_t op1, svbool_t op2) ZIP1 Presult.D, Pop1.D, Pop2.D</summary>
  public static Vector<ulong> ZipLow(Vector<ulong> left, Vector<ulong> right);

  /// <summary>Provides access to the ARM SVE hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }
}
