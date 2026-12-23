using System.Linq.Expressions;

/// <summary>Represents an expression that applies a delegate or lambda expression to a list of argument expressions.</summary>
public class InvocationExpression : Expression {

  /// <summary>Gets the arguments that the delegate or lambda expression is applied to.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.Expression` objects which represent the arguments that the delegate is applied to.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Gets the delegate or lambda expression to be applied.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the delegate to be applied.</returns>
  public Expression Expression { get; }

  /// <summary>Returns the node type of this expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.InvocationExpression.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.InvocationExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="expression">The `System.Linq.Expressions.InvocationExpression.Expression` property of the result.</param>
  /// <param name="arguments">The `System.Linq.Expressions.InvocationExpression.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public InvocationExpression Update(Expression expression, IEnumerable<Expression> arguments);
}
