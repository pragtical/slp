using System.Runtime.Intrinsics.Arm;

/// <summary>Use `SvePrefetchType` from `System.Runtime.Intrinsics.Arm.SvePrefetchType`.</summary>
public enum SvePrefetchType {

  /// <summary>PLDL1KEEP</summary>
  LoadL1Temporal,

  /// <summary>PLDL1STRM</summary>
  LoadL1NonTemporal,

  /// <summary>PLDL2KEEP</summary>
  LoadL2Temporal,

  /// <summary>PLDL2STRM</summary>
  LoadL2NonTemporal,

  /// <summary>PLDL3KEEP</summary>
  LoadL3Temporal,

  /// <summary>PLDL3STRM</summary>
  LoadL3NonTemporal,

  /// <summary>PSTL1KEEP</summary>
  StoreL1Temporal,

  /// <summary>PSTL1STRM</summary>
  StoreL1NonTemporal,

  /// <summary>PSTL2KEEP</summary>
  StoreL2Temporal,

  /// <summary>PSTL2STRM</summary>
  StoreL2NonTemporal,

  /// <summary>PSTL3KEEP</summary>
  StoreL3Temporal,

  /// <summary>PSTL3STRM</summary>
  StoreL3NonTemporal,
}
