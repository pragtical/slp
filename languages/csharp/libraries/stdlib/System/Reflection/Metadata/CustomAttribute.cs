using System.Reflection.Metadata;

/// <summary>Provides information about a custom attribute.</summary>
public struct CustomAttribute {

  /// <summary>Gets the constructor (the `System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`) of the custom attribute type.</summary>
  public EntityHandle Constructor { get; }

  /// <summary>Gets the handle of the metadata entity the attribute is applied to.</summary>
  public EntityHandle Parent { get; }

  /// <summary>Gets the value of the attribute.</summary>
  public BlobHandle Value { get; }

  /// <summary>Decodes the arguments encoded in the value blob.</summary>
  public CustomAttributeValue<TType> DecodeValue<TType>(ICustomAttributeTypeProvider<TType> provider);
}
