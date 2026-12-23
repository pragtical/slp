using System.Reflection.Metadata;

/// <summary>Use `Blob` from `System.Reflection.Metadata.Blob`.</summary>
public struct Blob {

  /// <summary>Access the `bool` property `Blob.IsDefault`.</summary>
  public bool IsDefault { get; }

  /// <summary>Access the `int` property `Blob.Length`.</summary>
  public int Length { get; }

  /// <summary>Call `GetBytes()` to obtain a `ArraySegment&lt;byte&gt;` value.</summary>
  public ArraySegment<byte> GetBytes();
}
