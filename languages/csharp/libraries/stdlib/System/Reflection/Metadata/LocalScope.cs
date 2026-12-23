using System.Reflection.Metadata;

/// <summary>Provides information about the scope of local variables and constants. This information is stored in debug metadata.</summary>
public struct LocalScope {

  /// <summary>Access the `int` property `LocalScope.EndOffset`.</summary>
  public int EndOffset { get; }

  /// <summary>Access the `ImportScopeHandle` property `LocalScope.ImportScope`.</summary>
  public ImportScopeHandle ImportScope { get; }

  /// <summary>Access the `int` property `LocalScope.Length`.</summary>
  public int Length { get; }

  /// <summary>Access the `MethodDefinitionHandle` property `LocalScope.Method`.</summary>
  public MethodDefinitionHandle Method { get; }

  /// <summary>Access the `int` property `LocalScope.StartOffset`.</summary>
  public int StartOffset { get; }

  /// <summary>Call `GetChildren()` to obtain a `ChildrenEnumerator` value.</summary>
  public ChildrenEnumerator GetChildren();

  /// <summary>Call `GetLocalConstants()` to obtain a `LocalConstantHandleCollection` value.</summary>
  public LocalConstantHandleCollection GetLocalConstants();

  /// <summary>Call `GetLocalVariables()` to obtain a `LocalVariableHandleCollection` value.</summary>
  public LocalVariableHandleCollection GetLocalVariables();
}
