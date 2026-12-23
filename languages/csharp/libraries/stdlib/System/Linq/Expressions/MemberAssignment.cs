using System.Linq.Expressions;

/// <summary>Represents assignment operation for a field or property of an object.</summary>
public class MemberAssignment : MemberBinding {

  /// <summary>Gets the expression to assign to the field or property.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` that represents the value to assign to the field or property.</returns>
  public Expression Expression { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="expression">The `System.Linq.Expressions.MemberAssignment.Expression` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MemberAssignment Update(Expression expression);
}
