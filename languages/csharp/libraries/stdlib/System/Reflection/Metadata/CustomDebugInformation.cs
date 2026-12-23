using System.Reflection.Metadata;

/// <summary>Use `CustomDebugInformation` from `System.Reflection.Metadata.CustomDebugInformation`.</summary>
public struct CustomDebugInformation {

  /// <summary>Access the `GuidHandle` property `CustomDebugInformation.Kind`.</summary>
  public GuidHandle Kind { get; }

  /// <summary>Access the `EntityHandle` property `CustomDebugInformation.Parent`.</summary>
  public EntityHandle Parent { get; }

  /// <summary>Access the `BlobHandle` property `CustomDebugInformation.Value`.</summary>
  public BlobHandle Value { get; }
}
