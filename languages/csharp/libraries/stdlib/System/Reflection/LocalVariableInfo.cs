using System.Reflection;

/// <summary>Discovers the attributes of a local variable and provides access to local variable metadata.</summary>
public class LocalVariableInfo {

  /// <summary>Gets a `System.Boolean` value that indicates whether the object referred to by the local variable is pinned in memory.</summary>
  /// <returns>`true` if the object referred to by the variable is pinned in memory; otherwise, `false`.</returns>
  public bool IsPinned { get; }

  /// <summary>Gets the index of the local variable within the method body.</summary>
  /// <returns>An integer value that represents the order of declaration of the local variable within the method body.</returns>
  public int LocalIndex { get; }

  /// <summary>Gets the type of the local variable.</summary>
  /// <returns>The type of the local variable.</returns>
  public Type LocalType { get; }

  /// <summary>Returns a user-readable string that describes the local variable.</summary>
  /// <returns>A string that displays information about the local variable, including the type name, index, and pinned status.</returns>
  public string ToString();
}
