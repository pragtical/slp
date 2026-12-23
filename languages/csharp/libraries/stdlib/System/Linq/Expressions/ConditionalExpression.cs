using System.Linq.Expressions;

/// <summary>Represents an expression that has a conditional operator.</summary>
public class ConditionalExpression : Expression {

  /// <summary>Gets the expression to execute if the test evaluates to `false`.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the expression to execute if the test is `false`.</returns>
  public Expression IfFalse { get; }

  /// <summary>Gets the expression to execute if the test evaluates to `true`.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the expression to execute if the test is `true`.</returns>
  public Expression IfTrue { get; }

  /// <summary>Returns the node type of this expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the test of the conditional operation.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the test of the conditional operation.</returns>
  public Expression Test { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.ConditionalExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="test">The `System.Linq.Expressions.ConditionalExpression.Test` property of the result.</param>
  /// <param name="ifTrue">The `System.Linq.Expressions.ConditionalExpression.IfTrue` property of the result.</param>
  /// <param name="ifFalse">The `System.Linq.Expressions.ConditionalExpression.IfFalse` property of the result.</param>
  /// <returns>This expression if no children changed, or an expression with the updated children.</returns>
  public ConditionalExpression Update(Expression test, Expression ifTrue, Expression ifFalse);
}
