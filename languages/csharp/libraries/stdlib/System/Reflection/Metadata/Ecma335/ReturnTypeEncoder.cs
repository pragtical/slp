using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ReturnTypeEncoder` from `System.Reflection.Metadata.Ecma335.ReturnTypeEncoder`.</summary>
public struct ReturnTypeEncoder {

  /// <summary>Access the `BlobBuilder` property `ReturnTypeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new ReturnTypeEncoder(builder)`.</summary>
  public ReturnTypeEncoder(BlobBuilder builder);

  /// <summary>Call `CustomModifiers()` to obtain a `CustomModifiersEncoder` value.</summary>
  public CustomModifiersEncoder CustomModifiers();

  /// <summary>Call `Type(isByRef)` to obtain a `SignatureTypeEncoder` value.</summary>
  public SignatureTypeEncoder Type(bool isByRef = false);

  /// <summary>Call `TypedReference()`.</summary>
  public void TypedReference();

  /// <summary>Call `Void()`.</summary>
  public void Void();
}
