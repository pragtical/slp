using System.Reflection.Metadata;

/// <summary>Use `AssemblyReference` from `System.Reflection.Metadata.AssemblyReference`.</summary>
public struct AssemblyReference {

  /// <summary>Access the `StringHandle` property `AssemblyReference.Culture`.</summary>
  public StringHandle Culture { get; }

  /// <summary>Access the `AssemblyFlags` property `AssemblyReference.Flags`.</summary>
  public AssemblyFlags Flags { get; }

  /// <summary>Access the `BlobHandle` property `AssemblyReference.HashValue`.</summary>
  public BlobHandle HashValue { get; }

  /// <summary>Access the `StringHandle` property `AssemblyReference.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `BlobHandle` property `AssemblyReference.PublicKeyOrToken`.</summary>
  public BlobHandle PublicKeyOrToken { get; }

  /// <summary>Access the `Version` property `AssemblyReference.Version`.</summary>
  public Version Version { get; }

  /// <summary>Creates an `System.Reflection.Metadata.AssemblyNameInfo` instance corresponding to this assembly reference.</summary>
  public AssemblyNameInfo GetAssemblyNameInfo();

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Creates an `System.Reflection.AssemblyName` instance corresponding to this assembly reference.</summary>
  public AssemblyName GetAssemblyName();
}
