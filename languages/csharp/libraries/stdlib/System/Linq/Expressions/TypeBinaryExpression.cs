using System.Linq.Expressions;

/// <summary>Represents an operation between an expression and a type.</summary>
public class TypeBinaryExpression : Expression {

  /// <summary>Gets the expression operand of a type test operation.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the expression operand of a type test operation.</returns>
  public Expression Expression { get; }

  /// <summary>Returns the node type of this Expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.TypeBinaryExpression.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.TypeBinaryExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Gets the type operand of a type test operation.</summary>
  /// <returns>A `System.Type` that represents the type operand of a type test operation.</returns>
  public Type TypeOperand { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="expression">The `System.Linq.Expressions.TypeBinaryExpression.Expression` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public TypeBinaryExpression Update(Expression expression);
}
