using System.Linq.Expressions;

/// <summary>Represents an expression that has a binary operator.</summary>
public class BinaryExpression : Expression {

  /// <summary>Gets a value that indicates whether the expression tree node can be reduced.</summary>
  /// <returns>`true` if the expression tree node can be reduced; otherwise, `false`.</returns>
  public bool CanReduce { get; }

  /// <summary>Gets the type conversion function that is used by a coalescing or compound assignment operation.</summary>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that represents a type conversion function.</returns>
  public LambdaExpression Conversion { get; }

  /// <summary>Gets a value that indicates whether the expression tree node represents a lifted call to an operator.</summary>
  /// <returns>`true` if the node represents a lifted call; otherwise, `false`.</returns>
  public bool IsLifted { get; }

  /// <summary>Gets a value that indicates whether the expression tree node represents a lifted call to an operator whose return type is lifted to a nullable type.</summary>
  /// <returns>`true` if the operator's return type is lifted to a nullable type; otherwise, `false`.</returns>
  public bool IsLiftedToNull { get; }

  /// <summary>Gets the left operand of the binary operation.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the left operand of the binary operation.</returns>
  public Expression Left { get; }

  /// <summary>Gets the implementing method for the binary operation.</summary>
  /// <returns>The `System.Reflection.MethodInfo` that represents the implementing method.</returns>
  public MethodInfo Method { get; }

  /// <summary>Gets the right operand of the binary operation.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the right operand of the binary operation.</returns>
  public Expression Right { get; }

  /// <summary>Reduces the binary expression node to a simpler expression.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression Reduce();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="left">The `System.Linq.Expressions.BinaryExpression.Left` property of the result.</param>
  /// <param name="conversion">The `System.Linq.Expressions.BinaryExpression.Conversion` property of the result.</param>
  /// <param name="right">The `System.Linq.Expressions.BinaryExpression.Right` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public BinaryExpression Update(Expression left, LambdaExpression conversion, Expression right);
}
