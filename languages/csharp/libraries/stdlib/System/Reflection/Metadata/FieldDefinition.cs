using System.Reflection.Metadata;

/// <summary>Use `FieldDefinition` from `System.Reflection.Metadata.FieldDefinition`.</summary>
public struct FieldDefinition {

  /// <summary>Access the `FieldAttributes` property `FieldDefinition.Attributes`.</summary>
  public FieldAttributes Attributes { get; }

  /// <summary>Access the `StringHandle` property `FieldDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `BlobHandle` property `FieldDefinition.Signature`.</summary>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeSignature(provider, genericContext)` to obtain a `TType` value.</summary>
  public TType DecodeSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Returns a handle to the type that declares this field.</summary>
  public TypeDefinitionHandle GetDeclaringType();

  /// <summary>Call `GetDefaultValue()` to obtain a `ConstantHandle` value.</summary>
  public ConstantHandle GetDefaultValue();

  /// <summary>Call `GetMarshallingDescriptor()` to obtain a `BlobHandle` value.</summary>
  public BlobHandle GetMarshallingDescriptor();

  /// <summary>Returns the field layout offset, or -1 if it is not available.</summary>
  /// <returns>The field definition offset, or -1 if it is not available.</returns>
  public int GetOffset();

  /// <summary>Call `GetRelativeVirtualAddress()` to obtain a `int` value.</summary>
  public int GetRelativeVirtualAddress();
}
