using System.Reflection.Metadata;

/// <summary>Provides string comparison helpers to query strings in metadata while avoiding allocation if possible.</summary>
public struct MetadataStringComparer {

  /// <summary>Call `Equals(handle, value)` to obtain a `bool` value.</summary>
  public bool Equals(DocumentNameBlobHandle handle, string value);

  /// <summary>Call `Equals(handle, value, ignoreCase)` to obtain a `bool` value.</summary>
  public bool Equals(DocumentNameBlobHandle handle, string value, bool ignoreCase);

  /// <summary>Call `Equals(handle, value)` to obtain a `bool` value.</summary>
  public bool Equals(NamespaceDefinitionHandle handle, string value);

  /// <summary>Call `Equals(handle, value, ignoreCase)` to obtain a `bool` value.</summary>
  public bool Equals(NamespaceDefinitionHandle handle, string value, bool ignoreCase);

  /// <summary>Call `Equals(handle, value)` to obtain a `bool` value.</summary>
  public bool Equals(StringHandle handle, string value);

  /// <summary>Call `Equals(handle, value, ignoreCase)` to obtain a `bool` value.</summary>
  public bool Equals(StringHandle handle, string value, bool ignoreCase);

  /// <summary>Call `StartsWith(handle, value)` to obtain a `bool` value.</summary>
  public bool StartsWith(StringHandle handle, string value);

  /// <summary>Call `StartsWith(handle, value, ignoreCase)` to obtain a `bool` value.</summary>
  public bool StartsWith(StringHandle handle, string value, bool ignoreCase);
}
