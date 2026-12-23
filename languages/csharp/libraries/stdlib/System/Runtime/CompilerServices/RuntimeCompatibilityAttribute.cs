using System.Runtime.CompilerServices;

/// <summary>Specifies whether to wrap exceptions that do not derive from the `System.Exception` class with a `System.Runtime.CompilerServices.RuntimeWrappedException` object. This class cannot be inherited.</summary>
public class RuntimeCompatibilityAttribute : Attribute {

  /// <summary>Gets or sets a value that indicates whether to wrap exceptions that do not derive from the `System.Exception` class with a `System.Runtime.CompilerServices.RuntimeWrappedException` object.</summary>
  /// <returns>`true` if exceptions that do not derive from the `System.Exception` class should appear wrapped with a `System.Runtime.CompilerServices.RuntimeWrappedException` object; otherwise, `false`.</returns>
  public bool WrapNonExceptionThrows { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.RuntimeCompatibilityAttribute` class.</summary>
  public RuntimeCompatibilityAttribute();
}
