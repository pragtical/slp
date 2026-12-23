using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ParameterTypeEncoder` from `System.Reflection.Metadata.Ecma335.ParameterTypeEncoder`.</summary>
public struct ParameterTypeEncoder {

  /// <summary>Access the `BlobBuilder` property `ParameterTypeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new ParameterTypeEncoder(builder)`.</summary>
  public ParameterTypeEncoder(BlobBuilder builder);

  /// <summary>Call `CustomModifiers()` to obtain a `CustomModifiersEncoder` value.</summary>
  public CustomModifiersEncoder CustomModifiers();

  /// <summary>Call `Type(isByRef)` to obtain a `SignatureTypeEncoder` value.</summary>
  public SignatureTypeEncoder Type(bool isByRef = false);

  /// <summary>Call `TypedReference()`.</summary>
  public void TypedReference();
}
