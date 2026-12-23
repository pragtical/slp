using System.Reflection.Metadata;

/// <summary>Use `EventAccessors` from `System.Reflection.Metadata.EventAccessors`.</summary>
public struct EventAccessors {

  /// <summary>Access the `MethodDefinitionHandle` property `EventAccessors.Adder`.</summary>
  public MethodDefinitionHandle Adder { get; }

  /// <summary>Access the `ImmutableArray&lt;MethodDefinitionHandle&gt;` property `EventAccessors.Others`.</summary>
  public ImmutableArray<MethodDefinitionHandle> Others { get; }

  /// <summary>Access the `MethodDefinitionHandle` property `EventAccessors.Raiser`.</summary>
  public MethodDefinitionHandle Raiser { get; }

  /// <summary>Access the `MethodDefinitionHandle` property `EventAccessors.Remover`.</summary>
  public MethodDefinitionHandle Remover { get; }
}
