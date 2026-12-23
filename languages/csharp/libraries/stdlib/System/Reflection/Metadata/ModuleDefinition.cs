using System.Reflection.Metadata;

/// <summary>Use `ModuleDefinition` from `System.Reflection.Metadata.ModuleDefinition`.</summary>
public struct ModuleDefinition {

  /// <summary>Access the `GuidHandle` property `ModuleDefinition.BaseGenerationId`.</summary>
  public GuidHandle BaseGenerationId { get; }

  /// <summary>Access the `int` property `ModuleDefinition.Generation`.</summary>
  public int Generation { get; }

  /// <summary>Access the `GuidHandle` property `ModuleDefinition.GenerationId`.</summary>
  public GuidHandle GenerationId { get; }

  /// <summary>Access the `GuidHandle` property `ModuleDefinition.Mvid`.</summary>
  public GuidHandle Mvid { get; }

  /// <summary>Access the `StringHandle` property `ModuleDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
