using System.Reflection.Metadata.Ecma335;

/// <summary>Use `CustomAttributeArrayTypeEncoder` from `System.Reflection.Metadata.Ecma335.CustomAttributeArrayTypeEncoder`.</summary>
public struct CustomAttributeArrayTypeEncoder {

  /// <summary>Access the `BlobBuilder` property `CustomAttributeArrayTypeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new CustomAttributeArrayTypeEncoder(builder)`.</summary>
  public CustomAttributeArrayTypeEncoder(BlobBuilder builder);

  /// <summary>Call `ElementType()` to obtain a `CustomAttributeElementTypeEncoder` value.</summary>
  public CustomAttributeElementTypeEncoder ElementType();

  /// <summary>Call `ObjectArray()`.</summary>
  public void ObjectArray();
}
