using System.Reflection.Metadata;

/// <summary>A `System.Reflection.Metadata.BlobHandle` representing a blob on #Blob heap in Portable PDB structured as Document Name.</summary>
public struct DocumentNameBlobHandle {

  /// <summary>Access the `bool` property `DocumentNameBlobHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(DocumentNameBlobHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
