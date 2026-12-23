using System.Reflection.Metadata;

/// <summary>Use `ISignatureTypeProvider` from `System.Reflection.Metadata.ISignatureTypeProvider`2`.</summary>
public interface ISignatureTypeProvider<TType,TGenericContext> {

  /// <summary>Gets the type symbol for the function pointer type of the given method `signature`.</summary>
  /// <returns>The type symbol for the function pointer type.</returns>
  public TType GetFunctionPointerType(MethodSignature<TType> signature);

  /// <summary>Gets the type symbol for the generic method parameter at the given zero-based `index`.</summary>
  /// <returns>The type symbol for the generic method parameter at `index`.</returns>
  public TType GetGenericMethodParameter(TGenericContext genericContext, int index);

  /// <summary>Gets the type symbol for the generic type parameter at the given zero-based `index`.</summary>
  /// <returns>The type symbol for the generic type parameter at the given zero-based `index`.</returns>
  public TType GetGenericTypeParameter(TGenericContext genericContext, int index);

  /// <summary>Gets the type symbol for a type with a custom modifier applied.</summary>
  /// <param name="modifier">The modifier type applied.</param>
  /// <param name="unmodifiedType">The type symbol of the underlying type without modifiers applied.</param>
  /// <param name="isRequired">`true` if the modifier is required, `false` if it's optional.</param>
  /// <returns>The type symbol.</returns>
  public TType GetModifiedType(TType modifier, TType unmodifiedType, bool isRequired);

  /// <summary>Gets the type symbol for a local variable type that is marked as pinned.</summary>
  /// <returns>The type symbol for the local variable type.</returns>
  public TType GetPinnedType(TType elementType);

  /// <summary>Gets the type symbol for a type specification.</summary>
  /// <param name="reader">The metadata reader that was passed to the signature decoder. It may be `null`.</param>
  /// <param name="genericContext">The context that was passed to the signature decoder.</param>
  /// <param name="handle">The type specification handle.</param>
  /// <param name="rawTypeKind">The kind of the type, as specified in the signature. To interpret this value, use `System.Reflection.Metadata.Ecma335.MetadataReaderExtensions.ResolveSignatureTypeKind(System.Reflection.Metadata.MetadataReader,System.Reflection.Metadata.EntityHandle,System.Byte)`.</param>
  /// <returns>The type symbol for the type specification.</returns>
  public TType GetTypeFromSpecification(MetadataReader reader, TGenericContext genericContext, TypeSpecificationHandle handle, byte rawTypeKind);
}
