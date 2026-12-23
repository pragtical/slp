using System.Runtime.CompilerServices;

/// <summary>Specifies a source `System.Type` in another assembly.</summary>
public class TypeForwardedFromAttribute : Attribute {

  /// <summary>Gets the assembly-qualified name of the source type.</summary>
  /// <returns>The assembly-qualified name of the source type.</returns>
  public string AssemblyFullName { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.TypeForwardedFromAttribute` class.</summary>
  /// <param name="assemblyFullName">The source `System.Type` in another assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFullName` is `null` or empty.</exception>
  public TypeForwardedFromAttribute(string assemblyFullName);
}
