using System.Reflection.Metadata.Ecma335;

/// <summary>Provides encoder for field signature blob, with additional support for encoding ref fields, custom modifiers and typed references.</summary>
public struct FieldTypeEncoder {

  /// <summary>Underlying builder where encoded field signature is written to.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.Ecma335.FieldTypeEncoder` struct.</summary>
  /// <param name="builder">Builder to write encoded field signature to.</param>
  public FieldTypeEncoder(BlobBuilder builder);

  /// <summary>Gets the custom modifiers encoder to the field signature.</summary>
  /// <returns>The encoder that specifies the custom modifiers to the field signature.</returns>
  public CustomModifiersEncoder CustomModifiers();

  /// <summary>Encodes the field type signature.</summary>
  /// <param name="isByRef">Determines if the field is ByRef</param>
  /// <returns>Encoder of the field type.</returns>
  public SignatureTypeEncoder Type(bool isByRef = false);

  /// <summary>Write `System.Reflection.Metadata.SignatureTypeCode.TypedReference`.</summary>
  public void TypedReference();
}
