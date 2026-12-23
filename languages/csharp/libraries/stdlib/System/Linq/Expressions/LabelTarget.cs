using System.Linq.Expressions;

/// <summary>Used to represent the target of a `System.Linq.Expressions.GotoExpression`.</summary>
public class LabelTarget {

  /// <summary>Gets the name of the label.</summary>
  /// <returns>The name of the label.</returns>
  public string Name { get; }

  /// <summary>The type of value that is passed when jumping to the label (or `System.Void` if no value should be passed).</summary>
  /// <returns>The `System.Type` object representing the type of the value that is passed when jumping to the label or `System.Void` if no value should be passed.</returns>
  public Type Type { get; }

  /// <summary>Returns a `System.String` that represents the current `System.Object`.</summary>
  /// <returns>A `System.String` that represents the current `System.Object`.</returns>
  public string ToString();
}
