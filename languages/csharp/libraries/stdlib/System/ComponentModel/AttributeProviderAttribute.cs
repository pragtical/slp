using System.ComponentModel;

/// <summary>Enables attribute redirection. This class cannot be inherited.</summary>
public class AttributeProviderAttribute : Attribute {

  /// <summary>Gets the name of the property for which attributes will be retrieved.</summary>
  /// <returns>The name of the property for which attributes will be retrieved.</returns>
  public string PropertyName { get; }

  /// <summary>Gets the assembly qualified type name passed into the constructor.</summary>
  /// <returns>The assembly qualified name of the type specified in the constructor.</returns>
  public string TypeName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.AttributeProviderAttribute` class with the given type name.</summary>
  /// <param name="typeName">The name of the type to specify.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  public AttributeProviderAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AttributeProviderAttribute` class with the given type name and property name.</summary>
  /// <param name="typeName">The name of the type to specify.</param>
  /// <param name="propertyName">The name of the property for which attributes will be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  public AttributeProviderAttribute(string typeName, string propertyName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AttributeProviderAttribute` class with the given type.</summary>
  /// <param name="type">The type to specify.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  public AttributeProviderAttribute(Type type);
}
