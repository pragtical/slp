using System.Reflection;

/// <summary>Identifies the nature of the code in an executable file.</summary>
public enum PortableExecutableKinds {

  /// <summary>The file is not in portable executable (PE) file format.</summary>
  NotAPortableExecutableImage,

  /// <summary>The executable contains only Microsoft intermediate language (MSIL), and is therefore neutral with respect to 32-bit or 64-bit platforms.</summary>
  ILOnly,

  /// <summary>The executable can be run on a 32-bit platform, or in the 32-bit Windows on Windows (WOW) environment on a 64-bit platform.</summary>
  Required32Bit,

  /// <summary>The executable requires a 64-bit platform.</summary>
  PE32Plus,

  /// <summary>The executable contains pure unmanaged code.</summary>
  Unmanaged32Bit,

  /// <summary>The executable is platform-agnostic but should be run on a 32-bit platform whenever possible.</summary>
  Preferred32Bit,
}
