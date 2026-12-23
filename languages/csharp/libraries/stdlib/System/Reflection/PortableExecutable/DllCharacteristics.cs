using System.Reflection.PortableExecutable;

/// <summary>Describes the characteristics of a dynamic link library.</summary>
public enum DllCharacteristics {

  /// <summary>Reserved.</summary>
  ProcessInit,

  /// <summary>Reserved.</summary>
  ProcessTerm,

  /// <summary>Reserved.</summary>
  ThreadInit,

  /// <summary>Reserved.</summary>
  ThreadTerm,

  /// <summary>The image can handle a high entropy 64-bit virtual address space.</summary>
  HighEntropyVirtualAddressSpace,

  /// <summary>The DLL can be relocated.</summary>
  DynamicBase,

  /// <summary>Code integrity checks are enforced.</summary>
  ForceIntegrity,

  /// <summary>The image is NX compatible.</summary>
  NxCompatible,

  /// <summary>The image understands isolation and doesn't want it.</summary>
  NoIsolation,

  /// <summary>The image does not use SEH. No SE handler may reside in this image.</summary>
  NoSeh,

  /// <summary>Do not bind this image.</summary>
  NoBind,

  /// <summary>The image must run inside an AppContainer.</summary>
  AppContainer,

  /// <summary>The driver uses the WDM model.</summary>
  WdmDriver,

  /// <summary>The image supports Control Flow Guard.</summary>
  ControlFlowGuard,

  /// <summary>The image is Terminal Server aware.</summary>
  TerminalServerAware,
}
