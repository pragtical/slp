using System.Reflection.Metadata;

/// <summary>Use `PropertyDefinition` from `System.Reflection.Metadata.PropertyDefinition`.</summary>
public struct PropertyDefinition {

  /// <summary>Access the `PropertyAttributes` property `PropertyDefinition.Attributes`.</summary>
  public PropertyAttributes Attributes { get; }

  /// <summary>Access the `StringHandle` property `PropertyDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `BlobHandle` property `PropertyDefinition.Signature`.</summary>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeSignature(provider, genericContext)` to obtain a `MethodSignature&lt;TType&gt;` value.</summary>
  public MethodSignature<TType> DecodeSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetAccessors()` to obtain a `PropertyAccessors` value.</summary>
  public PropertyAccessors GetAccessors();

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Returns a handle to the type that declares this property.</summary>
  public TypeDefinitionHandle GetDeclaringType();

  /// <summary>Call `GetDefaultValue()` to obtain a `ConstantHandle` value.</summary>
  public ConstantHandle GetDefaultValue();
}
