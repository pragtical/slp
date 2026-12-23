using System.Reflection.Metadata;

/// <summary>Use `StandaloneSignature` from `System.Reflection.Metadata.StandaloneSignature`.</summary>
public struct StandaloneSignature {

  /// <summary>Gets a handle to the signature blob.</summary>
  /// <returns>A handle to the signature blob.</returns>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeLocalSignature(provider, genericContext)` to obtain a `ImmutableArray&lt;TType&gt;` value.</summary>
  public ImmutableArray<TType> DecodeLocalSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `DecodeMethodSignature(provider, genericContext)` to obtain a `MethodSignature&lt;TType&gt;` value.</summary>
  public MethodSignature<TType> DecodeMethodSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Determines the kind of signature, which can be `System.Reflection.Metadata.SignatureKind.Method` or `System.Reflection.Metadata.SignatureKind.LocalVariables`.</summary>
  /// <exception cref="T:System.BadImageFormatException">The signature is invalid.</exception>
  /// <returns>An enumeration value that indicates the signature kind.</returns>
  public StandaloneSignatureKind GetKind();
}
