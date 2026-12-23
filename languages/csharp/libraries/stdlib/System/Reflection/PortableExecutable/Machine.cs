using System.Reflection.PortableExecutable;

/// <summary>Specifies the target machine's CPU architecture.</summary>
public enum Machine {

  /// <summary>The target CPU is unknown or not specified.</summary>
  Unknown,

  /// <summary>Intel 386.</summary>
  I386,

  /// <summary>MIPS little-endian WCE v2.</summary>
  WceMipsV2,

  /// <summary>Alpha.</summary>
  Alpha,

  /// <summary>Hitachi SH3 little endian.</summary>
  SH3,

  /// <summary>Hitachi SH3 DSP.</summary>
  SH3Dsp,

  /// <summary>Hitachi SH3 little endian.</summary>
  SH3E,

  /// <summary>Hitachi SH4 little endian.</summary>
  SH4,

  /// <summary>Hitachi SH5.</summary>
  SH5,

  /// <summary>ARM little endian.</summary>
  Arm,

  /// <summary>Thumb.</summary>
  Thumb,

  /// <summary>ARM Thumb-2 little endian.</summary>
  ArmThumb2,

  /// <summary>Matsushita AM33.</summary>
  AM33,

  /// <summary>IBM PowerPC little endian.</summary>
  PowerPC,

  /// <summary>PowerPCFP.</summary>
  PowerPCFP,

  /// <summary>Intel 64.</summary>
  IA64,

  /// <summary>MIPS.</summary>
  MIPS16,

  /// <summary>ALPHA64.</summary>
  Alpha64,

  /// <summary>MIPS with FPU.</summary>
  MipsFpu,

  /// <summary>MIPS16 with FPU.</summary>
  MipsFpu16,

  /// <summary>Infineon.</summary>
  Tricore,

  /// <summary>EFI Byte Code.</summary>
  Ebc,

  /// <summary>RISCV32</summary>
  RiscV32,

  /// <summary>RISCV64</summary>
  RiscV64,

  /// <summary>RISCV128</summary>
  RiscV128,

  /// <summary>LOONGARCH32</summary>
  LoongArch32,

  /// <summary>LOONGARCH64</summary>
  LoongArch64,

  /// <summary>AMD64 (K8).</summary>
  Amd64,

  /// <summary>M32R little-endian.</summary>
  M32R,

  /// <summary>ARM64.</summary>
  Arm64,
}
