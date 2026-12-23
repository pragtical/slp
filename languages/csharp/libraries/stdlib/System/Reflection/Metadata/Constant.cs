using System.Reflection.Metadata;

/// <summary>Use `Constant` from `System.Reflection.Metadata.Constant`.</summary>
public struct Constant {

  /// <summary>Gets the parent handle (`System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, or `System.Reflection.Metadata.PropertyDefinitionHandle`).</summary>
  public EntityHandle Parent { get; }

  /// <summary>Gets a type code that identifies the type of the constant value.</summary>
  public ConstantTypeCode TypeCode { get; }

  /// <summary>Gets the constant value.</summary>
  public BlobHandle Value { get; }
}
