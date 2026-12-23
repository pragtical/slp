using System.Reflection.Metadata.Ecma335;

/// <summary>Decodes signature blobs.</summary>
public struct SignatureDecoder<TType,TGenericContext> {

  /// <summary>Creates a new `System.Reflection.Metadata.Ecma335.SignatureDecoder`.</summary>
  /// <param name="provider">The provider used to obtain type symbols as the signature is decoded.</param>
  /// <param name="metadataReader">The metadata reader from which the signature was obtained. It may be `null` if the given provider allows it.</param>
  /// <param name="genericContext">Additional context needed to resolve generic parameters.</param>
  public SignatureDecoder(ISignatureTypeProvider<TType,TGenericContext> provider, MetadataReader metadataReader, TGenericContext genericContext);

  /// <summary>Decodes a field signature blob and advances the reader past the signature.</summary>
  /// <param name="blobReader">The blob reader positioned at a field signature.</param>
  /// <returns>The decoded field type.</returns>
  public TType DecodeFieldSignature(ref BlobReader blobReader);

  /// <summary>Decodes a local variable signature blob and advances the reader past the signature.</summary>
  /// <param name="blobReader">The blob reader positioned at a local variable signature.</param>
  /// <exception cref="T:System.BadImageFormatException">The local variable signature is invalid.</exception>
  /// <returns>The local variable types.</returns>
  public ImmutableArray<TType> DecodeLocalSignature(ref BlobReader blobReader);

  /// <summary>Decodes a method (definition, reference, or standalone) or a property signature blob.</summary>
  /// <param name="blobReader">A blob reader positioned at a method signature.</param>
  /// <exception cref="T:System.BadImageFormatException">The method signature is invalid.</exception>
  /// <returns>The decoded method signature.</returns>
  public MethodSignature<TType> DecodeMethodSignature(ref BlobReader blobReader);

  /// <summary>Decodes a method specification signature blob and advances the reader past the signature.</summary>
  /// <param name="blobReader">A blob reader positioned at a valid method specification signature.</param>
  /// <returns>The types used to instantiate a generic method via the method specification.</returns>
  public ImmutableArray<TType> DecodeMethodSpecificationSignature(ref BlobReader blobReader);

  /// <summary>Decodes a type embedded in a signature and advances the reader past the type.</summary>
  /// <param name="blobReader">The blob reader positioned at the leading `System.Reflection.Metadata.SignatureTypeCode`.</param>
  /// <param name="allowTypeSpecifications">`true` to allow a `System.Reflection.Metadata.TypeSpecificationHandle` to follow a (CLASS | VALUETYPE) in the signature; `false` otherwise.</param>
  /// <exception cref="T:System.BadImageFormatException">The reader was not positioned at a valid signature type.</exception>
  /// <returns>The decoded type.</returns>
  public TType DecodeType(ref BlobReader blobReader, bool allowTypeSpecifications = false);
}
