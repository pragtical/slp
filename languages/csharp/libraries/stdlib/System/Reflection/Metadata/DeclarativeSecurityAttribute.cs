using System.Reflection.Metadata;

/// <summary>Use `DeclarativeSecurityAttribute` from `System.Reflection.Metadata.DeclarativeSecurityAttribute`.</summary>
public struct DeclarativeSecurityAttribute {

  /// <summary>Access the `DeclarativeSecurityAction` property `DeclarativeSecurityAttribute.Action`.</summary>
  public DeclarativeSecurityAction Action { get; }

  /// <summary>Access the `EntityHandle` property `DeclarativeSecurityAttribute.Parent`.</summary>
  public EntityHandle Parent { get; }

  /// <summary>Access the `BlobHandle` property `DeclarativeSecurityAttribute.PermissionSet`.</summary>
  public BlobHandle PermissionSet { get; }
}
