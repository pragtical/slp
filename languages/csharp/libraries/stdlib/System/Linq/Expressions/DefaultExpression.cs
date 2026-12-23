using System.Linq.Expressions;

/// <summary>Represents the default value of a type or an empty expression.</summary>
public class DefaultExpression : Expression {

  /// <summary>Returns the node type of this expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.DefaultExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }
}
