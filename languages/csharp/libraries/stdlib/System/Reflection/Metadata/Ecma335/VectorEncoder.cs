using System.Reflection.Metadata.Ecma335;

/// <summary>Use `VectorEncoder` from `System.Reflection.Metadata.Ecma335.VectorEncoder`.</summary>
public struct VectorEncoder {

  /// <summary>Access the `BlobBuilder` property `VectorEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new VectorEncoder(builder)`.</summary>
  public VectorEncoder(BlobBuilder builder);

  /// <summary>Call `Count(count)` to obtain a `LiteralsEncoder` value.</summary>
  public LiteralsEncoder Count(int count);
}
