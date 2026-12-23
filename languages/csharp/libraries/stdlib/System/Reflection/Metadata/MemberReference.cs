using System.Reflection.Metadata;

/// <summary>Use `MemberReference` from `System.Reflection.Metadata.MemberReference`.</summary>
public struct MemberReference {

  /// <summary>Access the `StringHandle` property `MemberReference.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Gets the parent entity handle.</summary>
  /// <returns>An entity handle instance. If the `System.Reflection.Metadata.EntityHandle.IsNil` property is `true`, the returned handle will have default values.</returns>
  public EntityHandle Parent { get; }

  /// <summary>Gets a handle to the signature blob.</summary>
  /// <returns>A handle to the signature blob.</returns>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeFieldSignature(provider, genericContext)` to obtain a `TType` value.</summary>
  public TType DecodeFieldSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `DecodeMethodSignature(provider, genericContext)` to obtain a `MethodSignature&lt;TType&gt;` value.</summary>
  public MethodSignature<TType> DecodeMethodSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Determines if the member reference is to a method or field.</summary>
  /// <exception cref="T:System.BadImageFormatException">The member reference signature is invalid.</exception>
  /// <returns>One of the enumeration values that indicates the kind of member reference.</returns>
  public MemberReferenceKind GetKind();
}
