using System.Linq.Expressions;

/// <summary>Represents an expression that has a unary operator.</summary>
public class UnaryExpression : Expression {

  /// <summary>Gets a value that indicates whether the expression tree node can be reduced.</summary>
  /// <returns>`true` if a node can be reduced; otherwise, `false`.</returns>
  public bool CanReduce { get; }

  /// <summary>Gets a value that indicates whether the expression tree node represents a lifted call to an operator.</summary>
  /// <returns>`true` if the node represents a lifted call; otherwise, `false`.</returns>
  public bool IsLifted { get; }

  /// <summary>Gets a value that indicates whether the expression tree node represents a lifted call to an operator whose return type is lifted to a nullable type.</summary>
  /// <returns>`true` if the operator's return type is lifted to a nullable type; otherwise, `false`.</returns>
  public bool IsLiftedToNull { get; }

  /// <summary>Gets the implementing method for the unary operation.</summary>
  /// <returns>The `System.Reflection.MethodInfo` that represents the implementing method.</returns>
  public MethodInfo Method { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the operand of the unary operation.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the operand of the unary operation.</returns>
  public Expression Operand { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.UnaryExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Reduces the expression node to a simpler expression.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression Reduce();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="operand">The `System.Linq.Expressions.UnaryExpression.Operand` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public UnaryExpression Update(Expression operand);
}
