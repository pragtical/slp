using System.Linq.Expressions;

/// <summary>Represents an expression that has a constant value.</summary>
public class ConstantExpression : Expression {

  /// <summary>Returns the node type of this Expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.ConstantExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Gets the value of the constant expression.</summary>
  /// <returns>An `System.Object` equal to the value of the represented expression.</returns>
  public object Value { get; }
}
