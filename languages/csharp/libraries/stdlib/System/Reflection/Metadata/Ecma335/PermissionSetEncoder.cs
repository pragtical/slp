using System.Reflection.Metadata.Ecma335;

/// <summary>Use `PermissionSetEncoder` from `System.Reflection.Metadata.Ecma335.PermissionSetEncoder`.</summary>
public struct PermissionSetEncoder {

  /// <summary>Access the `BlobBuilder` property `PermissionSetEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new PermissionSetEncoder(builder)`.</summary>
  public PermissionSetEncoder(BlobBuilder builder);

  /// <summary>Call `AddPermission(typeName, encodedArguments)` to obtain a `PermissionSetEncoder` value.</summary>
  public PermissionSetEncoder AddPermission(string typeName, ImmutableArray<byte> encodedArguments);

  /// <summary>Call `AddPermission(typeName, encodedArguments)` to obtain a `PermissionSetEncoder` value.</summary>
  public PermissionSetEncoder AddPermission(string typeName, BlobBuilder encodedArguments);
}
