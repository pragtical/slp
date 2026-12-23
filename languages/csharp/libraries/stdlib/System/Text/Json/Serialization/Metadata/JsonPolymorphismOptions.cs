using System.Text.Json.Serialization.Metadata;

/// <summary>Defines polymorphic configuration for a specified base type.</summary>
public class JsonPolymorphismOptions {

  /// <summary>Gets the list of derived types supported in the current polymorphic type configuration.</summary>
  public IList<JsonDerivedType> DerivedTypes { get; }

  /// <summary>Gets or sets a value that indicates whether the serializer should ignore any unrecognized type discriminator IDs and revert to the contract of the base type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parent `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  /// <returns>`true` if the serializer should ignore any unrecognized type discriminator IDs and revert to the contract of the base type; `false` if the deserialization should fail when an unrecognized type discriminator ID is encountered.</returns>
  public bool IgnoreUnrecognizedTypeDiscriminators { get; set; }

  /// <summary>Gets or sets a custom type discriminator property name for the polymorphic type. Uses the default '$type' property name if left unset.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parent `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  public string TypeDiscriminatorPropertyName { get; set; }

  /// <summary>Gets or sets the behavior when serializing an undeclared derived runtime type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parent `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  public JsonUnknownDerivedTypeHandling UnknownDerivedTypeHandling { get; set; }

  /// <summary>Creates an empty `System.Text.Json.Serialization.Metadata.JsonPolymorphismOptions` instance.</summary>
  public JsonPolymorphismOptions();
}
