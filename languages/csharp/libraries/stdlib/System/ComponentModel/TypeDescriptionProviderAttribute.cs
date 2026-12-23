using System.ComponentModel;

/// <summary>Specifies the custom type description provider for a class. This class cannot be inherited.</summary>
public class TypeDescriptionProviderAttribute : Attribute {

  /// <summary>Gets the type name for the type description provider.</summary>
  /// <returns>A `System.String` containing the qualified type name for the `System.ComponentModel.TypeDescriptionProvider`.</returns>
  public string TypeName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeDescriptionProviderAttribute` class using the specified type name.</summary>
  /// <param name="typeName">The qualified name of the type.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  public TypeDescriptionProviderAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeDescriptionProviderAttribute` class using the specified type.</summary>
  /// <param name="type">The type to store in the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  public TypeDescriptionProviderAttribute(Type type);
}
