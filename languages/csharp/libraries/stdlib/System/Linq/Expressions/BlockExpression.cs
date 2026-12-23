using System.Linq.Expressions;

/// <summary>Represents a block that contains a sequence of expressions where variables can be defined.</summary>
public class BlockExpression : Expression {

  /// <summary>Gets the expressions in this block.</summary>
  /// <returns>The read-only collection containing all the expressions in this block.</returns>
  public ReadOnlyCollection<Expression> Expressions { get; }

  /// <summary>Returns the node type of this expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the last expression in this block.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the last expression in this block.</returns>
  public Expression Result { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.BlockExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Gets the variables defined in this block.</summary>
  /// <returns>The read-only collection containing all the variables defined in this block.</returns>
  public ReadOnlyCollection<ParameterExpression> Variables { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="variables">The `System.Linq.Expressions.BlockExpression.Variables` property of the result.</param>
  /// <param name="expressions">The `System.Linq.Expressions.BlockExpression.Expressions` property of the result.</param>
  /// <returns>This expression if no children changed, or an expression with the updated children.</returns>
  public BlockExpression Update(IEnumerable<ParameterExpression> variables, IEnumerable<Expression> expressions);
}
