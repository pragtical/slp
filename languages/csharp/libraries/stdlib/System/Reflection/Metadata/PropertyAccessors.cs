using System.Reflection.Metadata;

/// <summary>Use `PropertyAccessors` from `System.Reflection.Metadata.PropertyAccessors`.</summary>
public struct PropertyAccessors {

  /// <summary>Access the `MethodDefinitionHandle` property `PropertyAccessors.Getter`.</summary>
  public MethodDefinitionHandle Getter { get; }

  /// <summary>Access the `ImmutableArray&lt;MethodDefinitionHandle&gt;` property `PropertyAccessors.Others`.</summary>
  public ImmutableArray<MethodDefinitionHandle> Others { get; }

  /// <summary>Access the `MethodDefinitionHandle` property `PropertyAccessors.Setter`.</summary>
  public MethodDefinitionHandle Setter { get; }
}
