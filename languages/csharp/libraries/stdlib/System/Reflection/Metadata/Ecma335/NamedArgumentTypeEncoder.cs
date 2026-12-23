using System.Reflection.Metadata.Ecma335;

/// <summary>Use `NamedArgumentTypeEncoder` from `System.Reflection.Metadata.Ecma335.NamedArgumentTypeEncoder`.</summary>
public struct NamedArgumentTypeEncoder {

  /// <summary>Access the `BlobBuilder` property `NamedArgumentTypeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new NamedArgumentTypeEncoder(builder)`.</summary>
  public NamedArgumentTypeEncoder(BlobBuilder builder);

  /// <summary>Call `Object()`.</summary>
  public void Object();

  /// <summary>Call `ScalarType()` to obtain a `CustomAttributeElementTypeEncoder` value.</summary>
  public CustomAttributeElementTypeEncoder ScalarType();

  /// <summary>Call `SZArray()` to obtain a `CustomAttributeArrayTypeEncoder` value.</summary>
  public CustomAttributeArrayTypeEncoder SZArray();
}
