using System.Reflection.Metadata;

/// <summary>Represents a handle and a corresponding blob on a metadata heap that was reserved for future content update.</summary>
public struct ReservedBlob<THandle> {

  /// <summary>Access the `Blob` property `ReservedBlob.Content`.</summary>
  public Blob Content { get; }

  /// <summary>Gets the reserved blob handle.</summary>
  /// <returns>The reserved bloc handle.</returns>
  public THandle Handle { get; }

  /// <summary>Returns a `System.Reflection.Metadata.BlobWriter` to be used to update the content.</summary>
  /// <returns>A blob writer to be used to update the content.</returns>
  public BlobWriter CreateWriter();
}
