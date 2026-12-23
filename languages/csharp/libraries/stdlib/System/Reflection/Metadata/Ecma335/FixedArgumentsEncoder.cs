using System.Reflection.Metadata.Ecma335;

/// <summary>Use `FixedArgumentsEncoder` from `System.Reflection.Metadata.Ecma335.FixedArgumentsEncoder`.</summary>
public struct FixedArgumentsEncoder {

  /// <summary>Access the `BlobBuilder` property `FixedArgumentsEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new FixedArgumentsEncoder(builder)`.</summary>
  public FixedArgumentsEncoder(BlobBuilder builder);

  /// <summary>Call `AddArgument()` to obtain a `LiteralEncoder` value.</summary>
  public LiteralEncoder AddArgument();
}
