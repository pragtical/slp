using System.Text.Json.Serialization.Metadata;

/// <summary>Represents a supported derived type defined in the metadata of a polymorphic type.</summary>
public struct JsonDerivedType {

  /// <summary>Gets a derived type that should be supported in polymorphic serialization of the declared base type.</summary>
  public Type DerivedType { get; }

  /// <summary>Gets the type discriminator identifier to be used for the serialization of the subtype.</summary>
  public object TypeDiscriminator { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.Serialization.Metadata.JsonDerivedType` class that represents a supported derived type without a type discriminator.</summary>
  /// <param name="derivedType">The derived type to be supported by the polymorphic type metadata.</param>
  public JsonDerivedType(Type derivedType);

  /// <summary>Initializes a new instance of the `System.Text.Json.Serialization.Metadata.JsonDerivedType` class that represents a supported derived type with an integer type discriminator.</summary>
  /// <param name="derivedType">The derived type to be supported by the polymorphic type metadata.</param>
  /// <param name="typeDiscriminator">The type discriminator to be associated with the derived type.</param>
  public JsonDerivedType(Type derivedType, int typeDiscriminator);

  /// <summary>Initializes a new instance of the `System.Text.Json.Serialization.Metadata.JsonDerivedType` class that represents a supported derived type with a string type discriminator.</summary>
  /// <param name="derivedType">The derived type to be supported by the polymorphic type metadata.</param>
  /// <param name="typeDiscriminator">The type discriminator to be associated with the derived type.</param>
  public JsonDerivedType(Type derivedType, string typeDiscriminator);
}
