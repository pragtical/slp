using System.Runtime.CompilerServices;

/// <summary>Represents an attribute that, when applied to an attribute class, instructs the compiler to flow applications of that attribute, from source code down to compiler-generated symbols. This flow can help IL-based analysis tools.</summary>
public class CompilerLoweringPreserveAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.CompilerLoweringPreserveAttribute` class.</summary>
  public CompilerLoweringPreserveAttribute();
}
