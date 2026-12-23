using System.Linq.Expressions;

/// <summary>Represents accessing a field or property.</summary>
public class MemberExpression : Expression {

  /// <summary>Gets the containing object of the field or property.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the containing object of the field or property.</returns>
  public Expression Expression { get; }

  /// <summary>Gets the field or property to be accessed.</summary>
  /// <returns>The `System.Reflection.MemberInfo` that represents the field or property to be accessed.</returns>
  public MemberInfo Member { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.MemberExpression.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="expression">The `System.Linq.Expressions.MemberExpression.Expression` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MemberExpression Update(Expression expression);
}
