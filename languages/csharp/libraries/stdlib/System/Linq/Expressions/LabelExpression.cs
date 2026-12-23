using System.Linq.Expressions;

/// <summary>Represents a label, which can be put in any `System.Linq.Expressions.Expression` context. If it is jumped to, it will get the value provided by the corresponding `System.Linq.Expressions.GotoExpression`. Otherwise, it receives the value in `System.Linq.Expressions.LabelExpression.DefaultValue`. If the `System.Type` equals System.Void, no value should be provided.</summary>
public class LabelExpression : Expression {

  /// <summary>The value of the `System.Linq.Expressions.LabelExpression` when the label is reached through regular control flow (for example, is not jumped to).</summary>
  /// <returns>The Expression object representing the value of the `System.Linq.Expressions.LabelExpression`.</returns>
  public Expression DefaultValue { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>The `System.Linq.Expressions.LabelTarget` that this label is associated with.</summary>
  /// <returns>The `System.Linq.Expressions.LabelTarget` that this label is associated with.</returns>
  public LabelTarget Target { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.LabelExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelExpression.Target` property of the result.</param>
  /// <param name="defaultValue">The `System.Linq.Expressions.LabelExpression.DefaultValue` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public LabelExpression Update(LabelTarget target, Expression defaultValue);
}
