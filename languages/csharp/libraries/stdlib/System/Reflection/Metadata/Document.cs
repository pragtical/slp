using System.Reflection.Metadata;

/// <summary>The source document in the debug metadata.</summary>
public struct Document {

  /// <summary>Gets the document content hash.</summary>
  public BlobHandle Hash { get; }

  /// <summary>Gets the hash algorithm used to calculate the `System.Reflection.Metadata.Document.Hash` (for example, SHA-1 or SHA-256).</summary>
  public GuidHandle HashAlgorithm { get; }

  /// <summary>Gets the source code language (C#, VB, F#, etc.).</summary>
  public GuidHandle Language { get; }

  /// <summary>Gets the document name blob.</summary>
  public DocumentNameBlobHandle Name { get; }
}
