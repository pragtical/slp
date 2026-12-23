using System.ComponentModel.Design.Serialization;

/// <summary>The `System.ComponentModel.Design.Serialization.DefaultSerializationProviderAttribute` attribute is placed on a serializer to indicate the class to use as a default provider of that type of serializer.</summary>
public class DefaultSerializationProviderAttribute : Attribute {

  /// <summary>Gets the type name of the serialization provider.</summary>
  /// <returns>A string containing the name of the provider.</returns>
  public string ProviderTypeName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.DefaultSerializationProviderAttribute` class with the named provider type.</summary>
  /// <param name="providerTypeName">The name of the serialization provider type.</param>
  /// <exception cref="T:System.ArgumentNullException">`providerTypeName` is `null`.</exception>
  public DefaultSerializationProviderAttribute(string providerTypeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.DefaultSerializationProviderAttribute` class with the given provider type.</summary>
  /// <param name="providerType">The `System.Type` of the serialization provider.</param>
  /// <exception cref="T:System.ArgumentNullException">`providerType` is `null`.</exception>
  public DefaultSerializationProviderAttribute(Type providerType);
}
