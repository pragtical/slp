using System.Reflection.Metadata;

/// <summary>Use `MethodSpecification` from `System.Reflection.Metadata.MethodSpecification`.</summary>
public struct MethodSpecification {

  /// <summary>Gets a `MethodDef` or `MemberRef` handle specifying which generic method this instance refers to (that is, which generic method it is an instantiation of).</summary>
  /// <returns>A `MethodDef` or `MemberRef` handle specifying which generic method this instance refers to.</returns>
  public EntityHandle Method { get; }

  /// <summary>Gets a handle to the signature blob.</summary>
  /// <returns>A handle to the signature blob.</returns>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeSignature(provider, genericContext)` to obtain a `ImmutableArray&lt;TType&gt;` value.</summary>
  public ImmutableArray<TType> DecodeSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
