using System.Reflection.Metadata.Ecma335;

/// <summary>Use `GenericTypeArgumentsEncoder` from `System.Reflection.Metadata.Ecma335.GenericTypeArgumentsEncoder`.</summary>
public struct GenericTypeArgumentsEncoder {

  /// <summary>Access the `BlobBuilder` property `GenericTypeArgumentsEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new GenericTypeArgumentsEncoder(builder)`.</summary>
  public GenericTypeArgumentsEncoder(BlobBuilder builder);

  /// <summary>Call `AddArgument()` to obtain a `SignatureTypeEncoder` value.</summary>
  public SignatureTypeEncoder AddArgument();
}
