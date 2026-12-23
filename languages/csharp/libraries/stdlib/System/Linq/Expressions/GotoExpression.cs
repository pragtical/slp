using System.Linq.Expressions;

/// <summary>Represents an unconditional jump. This includes return statements, break and continue statements, and other jumps.</summary>
public class GotoExpression : Expression {

  /// <summary>The kind of the "go to" expression. Serves information purposes only.</summary>
  /// <returns>The `System.Linq.Expressions.GotoExpressionKind` object representing the kind of the "go to" expression.</returns>
  public GotoExpressionKind Kind { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>The target label where this node jumps to.</summary>
  /// <returns>The `System.Linq.Expressions.LabelTarget` object representing the target label for this node.</returns>
  public LabelTarget Target { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.GotoExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>The value passed to the target, or null if the target is of type System.Void.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the value passed to the target or null.</returns>
  public Expression Value { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="target">The `System.Linq.Expressions.GotoExpression.Target` property of the result.</param>
  /// <param name="value">The `System.Linq.Expressions.GotoExpression.Value` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public GotoExpression Update(LabelTarget target, Expression value);
}
