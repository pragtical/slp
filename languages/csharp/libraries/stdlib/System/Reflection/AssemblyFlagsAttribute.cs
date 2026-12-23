using System.Reflection;

/// <summary>Specifies a bitwise combination of `System.Reflection.AssemblyNameFlags` flags for an assembly, describing just-in-time (JIT) compiler options, whether the assembly is retargetable, and whether it has a full or tokenized public key. This class cannot be inherited.</summary>
public class AssemblyFlagsAttribute : Attribute {

  /// <summary>Gets an integer value representing the combination of `System.Reflection.AssemblyNameFlags` flags specified when this attribute instance was created.</summary>
  /// <returns>An integer value representing a bitwise combination of `System.Reflection.AssemblyNameFlags` flags.</returns>
  public int AssemblyFlags { get; }

  /// <summary>Gets an unsigned integer value representing the combination of `System.Reflection.AssemblyNameFlags` flags specified when this attribute instance was created.</summary>
  /// <returns>An unsigned integer value representing a bitwise combination of `System.Reflection.AssemblyNameFlags` flags.</returns>
  public uint Flags { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyFlagsAttribute` class with the specified combination of `System.Reflection.AssemblyNameFlags` flags, cast as an integer value.</summary>
  /// <param name="assemblyFlags">A bitwise combination of `System.Reflection.AssemblyNameFlags` flags, cast as an integer value, representing just-in-time (JIT) compiler options, longevity, whether an assembly is retargetable, and whether it has a full or tokenized public key.</param>
  public AssemblyFlagsAttribute(int assemblyFlags);

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyFlagsAttribute` class with the specified combination of `System.Reflection.AssemblyNameFlags` flags.</summary>
  /// <param name="assemblyFlags">A bitwise combination of `System.Reflection.AssemblyNameFlags` flags representing just-in-time (JIT) compiler options, longevity, whether an assembly is retargetable, and whether it has a full or tokenized public key.</param>
  public AssemblyFlagsAttribute(AssemblyNameFlags assemblyFlags);

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyFlagsAttribute` class with the specified combination of `System.Reflection.AssemblyNameFlags` flags, cast as an unsigned integer value.</summary>
  /// <param name="flags">A bitwise combination of `System.Reflection.AssemblyNameFlags` flags, cast as an unsigned integer value, representing just-in-time (JIT) compiler options, longevity, whether an assembly is retargetable, and whether it has a full or tokenized public key.</param>
  public AssemblyFlagsAttribute(uint flags);
}
