using System.Reflection.Metadata.Ecma335;

/// <summary>Use `LocalVariableTypeEncoder` from `System.Reflection.Metadata.Ecma335.LocalVariableTypeEncoder`.</summary>
public struct LocalVariableTypeEncoder {

  /// <summary>Access the `BlobBuilder` property `LocalVariableTypeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new LocalVariableTypeEncoder(builder)`.</summary>
  public LocalVariableTypeEncoder(BlobBuilder builder);

  /// <summary>Call `CustomModifiers()` to obtain a `CustomModifiersEncoder` value.</summary>
  public CustomModifiersEncoder CustomModifiers();

  /// <summary>Call `Type(isByRef, isPinned)` to obtain a `SignatureTypeEncoder` value.</summary>
  public SignatureTypeEncoder Type(bool isByRef = false, bool isPinned = false);

  /// <summary>Call `TypedReference()`.</summary>
  public void TypedReference();
}
