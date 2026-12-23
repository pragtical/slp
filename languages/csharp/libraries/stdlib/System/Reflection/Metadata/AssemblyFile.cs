using System.Reflection.Metadata;

/// <summary>Use `AssemblyFile` from `System.Reflection.Metadata.AssemblyFile`.</summary>
public struct AssemblyFile {

  /// <summary>Gets a value that indicates whether the file contains metadata.</summary>
  /// <returns>`true` if the file contains metadata, `false` otherwise.</returns>
  public bool ContainsMetadata { get; }

  /// <summary>Gets the hash value of the file content calculated using `System.Reflection.Metadata.AssemblyDefinition.HashAlgorithm`.</summary>
  /// <returns>A `System.Reflection.Metadata.BlobHandle` instance representing the hash value of the file content.</returns>
  public BlobHandle HashValue { get; }

  /// <summary>Gets the file name, including its extension.</summary>
  /// <returns>A `System.Reflection.Metadata.StringHandle` instance representing the file name with its extension.</returns>
  public StringHandle Name { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
