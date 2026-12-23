using System.Linq.Expressions;

/// <summary>Represents a named parameter expression.</summary>
public class ParameterExpression : Expression {

  /// <summary>Indicates that this `ParameterExpression` is to be treated as a `ByRef` parameter.</summary>
  /// <returns>`true` if this `ParameterExpression` is a `ByRef` parameter; otherwise, `false`.</returns>
  public bool IsByRef { get; }

  /// <summary>Gets the name of the parameter or variable.</summary>
  /// <returns>A `System.String` that contains the name of the parameter.</returns>
  public string Name { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.ParameterExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }
}
