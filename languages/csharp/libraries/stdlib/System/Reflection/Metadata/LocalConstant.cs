using System.Reflection.Metadata;

/// <summary>Provides information about local constants. This information is stored in debug metadata.</summary>
public struct LocalConstant {

  /// <summary>Access the `StringHandle` property `LocalConstant.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Gets the constant signature.</summary>
  /// <returns>The constant signature.</returns>
  public BlobHandle Signature { get; }
}
