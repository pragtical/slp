using System.Reflection.Metadata.Ecma335;

/// <summary>Use `NameEncoder` from `System.Reflection.Metadata.Ecma335.NameEncoder`.</summary>
public struct NameEncoder {

  /// <summary>Access the `BlobBuilder` property `NameEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new NameEncoder(builder)`.</summary>
  public NameEncoder(BlobBuilder builder);

  /// <summary>Call `Name(name)`.</summary>
  public void Name(string name);
}
