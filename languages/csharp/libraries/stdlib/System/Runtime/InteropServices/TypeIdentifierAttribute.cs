using System.Runtime.InteropServices;

/// <summary>Provides support for type equivalence.</summary>
public class TypeIdentifierAttribute : Attribute {

  /// <summary>Gets the value of the `identifier` parameter that was passed to the `System.Runtime.InteropServices.TypeIdentifierAttribute.#ctor(System.String,System.String)` constructor.</summary>
  /// <returns>The value of the constructor's `identifier` parameter.</returns>
  public string Identifier { get; }

  /// <summary>Gets the value of the `scope` parameter that was passed to the `System.Runtime.InteropServices.TypeIdentifierAttribute.#ctor(System.String,System.String)` constructor.</summary>
  /// <returns>The value of the constructor's `scope` parameter.</returns>
  public string Scope { get; }

  /// <summary>Creates a new instance of the `System.Runtime.InteropServices.TypeIdentifierAttribute` class.</summary>
  public TypeIdentifierAttribute();

  /// <summary>Creates a new instance of the `System.Runtime.InteropServices.TypeIdentifierAttribute` class with the specified scope and identifier.</summary>
  /// <param name="scope">The first type equivalence string.</param>
  /// <param name="identifier">The second type equivalence string.</param>
  public TypeIdentifierAttribute(string scope, string identifier);
}
