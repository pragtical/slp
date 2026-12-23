using System.Reflection.Metadata.Ecma335;

/// <summary>Use `LiteralsEncoder` from `System.Reflection.Metadata.Ecma335.LiteralsEncoder`.</summary>
public struct LiteralsEncoder {

  /// <summary>Access the `BlobBuilder` property `LiteralsEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new LiteralsEncoder(builder)`.</summary>
  public LiteralsEncoder(BlobBuilder builder);

  /// <summary>Call `AddLiteral()` to obtain a `LiteralEncoder` value.</summary>
  public LiteralEncoder AddLiteral();
}
