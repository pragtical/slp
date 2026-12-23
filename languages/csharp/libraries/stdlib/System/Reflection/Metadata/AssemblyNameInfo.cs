using System.Reflection.Metadata;

/// <summary>Describes an assembly.</summary>
public class AssemblyNameInfo {

  /// <summary>Gets the name of the culture associated with the assembly.</summary>
  public string CultureName { get; }

  /// <summary>Gets the attributes of the assembly.</summary>
  public AssemblyNameFlags Flags { get; }

  /// <summary>Gets the full name of the assembly, also known as the display name.</summary>
  public string FullName { get; }

  /// <summary>Gets the simple name of the assembly.</summary>
  public string Name { get; }

  /// <summary>Gets the public key or the public key token of the assembly.</summary>
  public ImmutableArray<byte> PublicKeyOrToken { get; }

  /// <summary>Gets the version of the assembly.</summary>
  public Version Version { get; }

  /// <summary>Initializes a new instance of the AssemblyNameInfo class.</summary>
  /// <param name="name">The simple name of the assembly.</param>
  /// <param name="version">The version of the assembly.</param>
  /// <param name="cultureName">The name of the culture associated with the assembly.</param>
  /// <param name="flags">The attributes of the assembly.</param>
  /// <param name="publicKeyOrToken">The public key or its token. Set `flags` to `System.Reflection.AssemblyNameFlags.PublicKey` when it's public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  public AssemblyNameInfo(string name, Version version = default, string cultureName = default, AssemblyNameFlags flags = 0, ImmutableArray<byte> publicKeyOrToken = default);

  /// <summary>Parses a span of characters into a assembly name.</summary>
  /// <param name="assemblyName">A span containing the characters representing the assembly name to parse.</param>
  /// <exception cref="T:System.ArgumentException">The provided assembly name is invalid.</exception>
  /// <returns>Parsed type name.</returns>
  public static AssemblyNameInfo Parse(ReadOnlySpan<char> assemblyName);

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyName` class based on the stored information.</summary>
  public AssemblyName ToAssemblyName();

  /// <summary>Tries to parse a span of characters into an assembly name.</summary>
  /// <param name="assemblyName">A span containing the characters representing the assembly name to parse.</param>
  /// <param name="result">Contains the result when parsing succeeds.</param>
  /// <returns>`true` if assembly name was converted successfully, otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> assemblyName, out AssemblyNameInfo result);
}
