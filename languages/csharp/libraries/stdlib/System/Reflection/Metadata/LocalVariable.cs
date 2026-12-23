using System.Reflection.Metadata;

/// <summary>Provides information about local variables. This information is stored in debug metadata.</summary>
public struct LocalVariable {

  /// <summary>Access the `LocalVariableAttributes` property `LocalVariable.Attributes`.</summary>
  public LocalVariableAttributes Attributes { get; }

  /// <summary>Access the `int` property `LocalVariable.Index`.</summary>
  public int Index { get; }

  /// <summary>Access the `StringHandle` property `LocalVariable.Name`.</summary>
  public StringHandle Name { get; }
}
