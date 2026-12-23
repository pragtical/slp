using System.Reflection.Metadata;

/// <summary>Use `AssemblyDefinition` from `System.Reflection.Metadata.AssemblyDefinition`.</summary>
public struct AssemblyDefinition {

  /// <summary>Access the `StringHandle` property `AssemblyDefinition.Culture`.</summary>
  public StringHandle Culture { get; }

  /// <summary>Access the `AssemblyFlags` property `AssemblyDefinition.Flags`.</summary>
  public AssemblyFlags Flags { get; }

  /// <summary>Access the `AssemblyHashAlgorithm` property `AssemblyDefinition.HashAlgorithm`.</summary>
  public AssemblyHashAlgorithm HashAlgorithm { get; }

  /// <summary>Access the `StringHandle` property `AssemblyDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `BlobHandle` property `AssemblyDefinition.PublicKey`.</summary>
  public BlobHandle PublicKey { get; }

  /// <summary>Access the `Version` property `AssemblyDefinition.Version`.</summary>
  public Version Version { get; }

  /// <summary>Creates an `System.Reflection.Metadata.AssemblyNameInfo` instance corresponding to this assembly definition.</summary>
  public AssemblyNameInfo GetAssemblyNameInfo();

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Call `GetDeclarativeSecurityAttributes()` to obtain a `DeclarativeSecurityAttributeHandleCollection` value.</summary>
  public DeclarativeSecurityAttributeHandleCollection GetDeclarativeSecurityAttributes();

  /// <summary>Creates an `System.Reflection.AssemblyName` instance corresponding to this assembly definition.</summary>
  public AssemblyName GetAssemblyName();
}
