using System.Reflection.Metadata;

/// <summary>Use `TypeSpecification` from `System.Reflection.Metadata.TypeSpecification`.</summary>
public struct TypeSpecification {

  /// <summary>Access the `BlobHandle` property `TypeSpecification.Signature`.</summary>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeSignature(provider, genericContext)` to obtain a `TType` value.</summary>
  public TType DecodeSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
