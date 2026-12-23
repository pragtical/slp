using System.Runtime.InteropServices;

/// <summary>Specifies which `System.Type` exclusively uses an interface. This class cannot be inherited.</summary>
public class TypeLibImportClassAttribute : Attribute {

  /// <summary>Gets the name of a `System.Type` object that exclusively uses an interface.</summary>
  /// <returns>The name of a `System.Type` object that exclusively uses an interface.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.TypeLibImportClassAttribute` class specifying the `System.Type` that exclusively uses an interface.</summary>
  /// <param name="importClass">The `System.Type` object that exclusively uses an interface.</param>
  public TypeLibImportClassAttribute(Type importClass);
}
