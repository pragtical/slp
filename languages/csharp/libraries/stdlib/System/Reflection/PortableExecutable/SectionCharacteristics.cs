using System.Reflection.PortableExecutable;

/// <summary>Use `SectionCharacteristics` from `System.Reflection.PortableExecutable.SectionCharacteristics`.</summary>
public enum SectionCharacteristics {

  /// <summary>Read `SectionCharacteristics.TypeReg` as a `SectionCharacteristics` value.</summary>
  TypeReg,

  /// <summary>Read `SectionCharacteristics.TypeDSect` as a `SectionCharacteristics` value.</summary>
  TypeDSect,

  /// <summary>Read `SectionCharacteristics.TypeNoLoad` as a `SectionCharacteristics` value.</summary>
  TypeNoLoad,

  /// <summary>Read `SectionCharacteristics.TypeGroup` as a `SectionCharacteristics` value.</summary>
  TypeGroup,

  /// <summary>Read `SectionCharacteristics.TypeNoPad` as a `SectionCharacteristics` value.</summary>
  TypeNoPad,

  /// <summary>Read `SectionCharacteristics.TypeCopy` as a `SectionCharacteristics` value.</summary>
  TypeCopy,

  /// <summary>Read `SectionCharacteristics.ContainsCode` as a `SectionCharacteristics` value.</summary>
  ContainsCode,

  /// <summary>Read `SectionCharacteristics.ContainsInitializedData` as a `SectionCharacteristics` value.</summary>
  ContainsInitializedData,

  /// <summary>Read `SectionCharacteristics.ContainsUninitializedData` as a `SectionCharacteristics` value.</summary>
  ContainsUninitializedData,

  /// <summary>Read `SectionCharacteristics.LinkerOther` as a `SectionCharacteristics` value.</summary>
  LinkerOther,

  /// <summary>Read `SectionCharacteristics.LinkerInfo` as a `SectionCharacteristics` value.</summary>
  LinkerInfo,

  /// <summary>Read `SectionCharacteristics.TypeOver` as a `SectionCharacteristics` value.</summary>
  TypeOver,

  /// <summary>Read `SectionCharacteristics.LinkerRemove` as a `SectionCharacteristics` value.</summary>
  LinkerRemove,

  /// <summary>Read `SectionCharacteristics.LinkerComdat` as a `SectionCharacteristics` value.</summary>
  LinkerComdat,

  /// <summary>Read `SectionCharacteristics.MemProtected` as a `SectionCharacteristics` value.</summary>
  MemProtected,

  /// <summary>Read `SectionCharacteristics.NoDeferSpecExc` as a `SectionCharacteristics` value.</summary>
  NoDeferSpecExc,

  /// <summary>Read `SectionCharacteristics.GPRel` as a `SectionCharacteristics` value.</summary>
  GPRel,

  /// <summary>Read `SectionCharacteristics.MemFardata` as a `SectionCharacteristics` value.</summary>
  MemFardata,

  /// <summary>Read `SectionCharacteristics.MemSysheap` as a `SectionCharacteristics` value.</summary>
  MemSysheap,

  /// <summary>Read `SectionCharacteristics.Mem16Bit` as a `SectionCharacteristics` value.</summary>
  Mem16Bit,

  /// <summary>Read `SectionCharacteristics.MemPurgeable` as a `SectionCharacteristics` value.</summary>
  MemPurgeable,

  /// <summary>Read `SectionCharacteristics.MemLocked` as a `SectionCharacteristics` value.</summary>
  MemLocked,

  /// <summary>Read `SectionCharacteristics.MemPreload` as a `SectionCharacteristics` value.</summary>
  MemPreload,

  /// <summary>Read `SectionCharacteristics.Align1Bytes` as a `SectionCharacteristics` value.</summary>
  Align1Bytes,

  /// <summary>Read `SectionCharacteristics.Align2Bytes` as a `SectionCharacteristics` value.</summary>
  Align2Bytes,

  /// <summary>Read `SectionCharacteristics.Align4Bytes` as a `SectionCharacteristics` value.</summary>
  Align4Bytes,

  /// <summary>Read `SectionCharacteristics.Align8Bytes` as a `SectionCharacteristics` value.</summary>
  Align8Bytes,

  /// <summary>Read `SectionCharacteristics.Align16Bytes` as a `SectionCharacteristics` value.</summary>
  Align16Bytes,

  /// <summary>Read `SectionCharacteristics.Align32Bytes` as a `SectionCharacteristics` value.</summary>
  Align32Bytes,

  /// <summary>Read `SectionCharacteristics.Align64Bytes` as a `SectionCharacteristics` value.</summary>
  Align64Bytes,

  /// <summary>Read `SectionCharacteristics.Align128Bytes` as a `SectionCharacteristics` value.</summary>
  Align128Bytes,

  /// <summary>Read `SectionCharacteristics.Align256Bytes` as a `SectionCharacteristics` value.</summary>
  Align256Bytes,

  /// <summary>Read `SectionCharacteristics.Align512Bytes` as a `SectionCharacteristics` value.</summary>
  Align512Bytes,

  /// <summary>Read `SectionCharacteristics.Align1024Bytes` as a `SectionCharacteristics` value.</summary>
  Align1024Bytes,

  /// <summary>Read `SectionCharacteristics.Align2048Bytes` as a `SectionCharacteristics` value.</summary>
  Align2048Bytes,

  /// <summary>Read `SectionCharacteristics.Align4096Bytes` as a `SectionCharacteristics` value.</summary>
  Align4096Bytes,

  /// <summary>Read `SectionCharacteristics.Align8192Bytes` as a `SectionCharacteristics` value.</summary>
  Align8192Bytes,

  /// <summary>Read `SectionCharacteristics.AlignMask` as a `SectionCharacteristics` value.</summary>
  AlignMask,

  /// <summary>Read `SectionCharacteristics.LinkerNRelocOvfl` as a `SectionCharacteristics` value.</summary>
  LinkerNRelocOvfl,

  /// <summary>Read `SectionCharacteristics.MemDiscardable` as a `SectionCharacteristics` value.</summary>
  MemDiscardable,

  /// <summary>Read `SectionCharacteristics.MemNotCached` as a `SectionCharacteristics` value.</summary>
  MemNotCached,

  /// <summary>Read `SectionCharacteristics.MemNotPaged` as a `SectionCharacteristics` value.</summary>
  MemNotPaged,

  /// <summary>Read `SectionCharacteristics.MemShared` as a `SectionCharacteristics` value.</summary>
  MemShared,

  /// <summary>Read `SectionCharacteristics.MemExecute` as a `SectionCharacteristics` value.</summary>
  MemExecute,

  /// <summary>Read `SectionCharacteristics.MemRead` as a `SectionCharacteristics` value.</summary>
  MemRead,

  /// <summary>Read `SectionCharacteristics.MemWrite` as a `SectionCharacteristics` value.</summary>
  MemWrite,
}
