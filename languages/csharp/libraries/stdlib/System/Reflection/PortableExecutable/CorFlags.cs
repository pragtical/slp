using System.Reflection.PortableExecutable;

/// <summary>Represents the runtime flags for a .NET executable image.</summary>
public enum CorFlags {

  /// <summary>Indicates that this image only contains IL code.</summary>
  ILOnly,

  /// <summary>Indicates that this image can only be loaded into a 32-bit process.</summary>
  Requires32Bit,

  /// <summary>Indicates that this image is a library that only contains IL code.</summary>
  ILLibrary,

  /// <summary>Indicates that this image has a strong name signature.</summary>
  StrongNameSigned,

  /// <summary>Reserved, shall be 0.</summary>
  NativeEntryPoint,

  /// <summary>Reserved, shall be 0.</summary>
  TrackDebugData,

  /// <summary>Indicates that this image should be run as a 32-bit process on a 64-bit operating system.</summary>
  Prefers32Bit,
}
