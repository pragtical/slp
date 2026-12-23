using System.Text.Json.Serialization;

/// <summary>When placed on a type, indicates that the type should be serialized polymorphically.</summary>
public class JsonPolymorphicAttribute : JsonAttribute {

  /// <summary>Gets or sets a value that indicates whether the deserializer should ignore any unrecognized type discriminator IDs and revert to the contract of the base type.</summary>
  /// <returns>`true` to instruct the deserializer to ignore any unrecognized type discriminator IDs and revert to the contract of the base type; `false` to fail the deserialization for unrecognized type discriminator IDs.</returns>
  public bool IgnoreUnrecognizedTypeDiscriminators { get; set; }

  /// <summary>Access the `bool` property `JsonPolymorphicAttribute.InferClosedTypePolymorphism`.</summary>
  public bool InferClosedTypePolymorphism { get; set; }

  /// <summary>Access the `Type` property `JsonPolymorphicAttribute.TypeClassifier`.</summary>
  public Type TypeClassifier { get; set; }

  /// <summary>Gets or sets a custom type discriminator property name for the polymorphic type. Uses the default '$type' property name if left unset.</summary>
  public string TypeDiscriminatorPropertyName { get; set; }

  /// <summary>Gets or sets the behavior when serializing an undeclared derived runtime type.</summary>
  public JsonUnknownDerivedTypeHandling UnknownDerivedTypeHandling { get; set; }

  /// <summary>Creates a new `System.Text.Json.Serialization.JsonPolymorphicAttribute` instance.</summary>
  public JsonPolymorphicAttribute();
}
