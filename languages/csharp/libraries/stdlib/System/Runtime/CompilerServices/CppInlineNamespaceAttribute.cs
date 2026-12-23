using System.Runtime.CompilerServices;

/// <summary>Defines the inline namespace in C++/CLI.</summary>
public class CppInlineNamespaceAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.CppInlineNamespaceAttribute` class with the specified dotted namespace name.</summary>
  /// <param name="dottedName">The dotted name of the defined namespace.</param>
  public CppInlineNamespaceAttribute(string dottedName);
}
