using System.Linq.Expressions;

/// <summary>Represents a call to either static or an instance method.</summary>
public class MethodCallExpression : Expression {

  /// <summary>Gets a collection of expressions that represent arguments of the called method.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.Expression` objects which represent the arguments to the called method.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Gets the `System.Reflection.MethodInfo` for the method to be called.</summary>
  /// <returns>The `System.Reflection.MethodInfo` that represents the called method.</returns>
  public MethodInfo Method { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the `System.Linq.Expressions.Expression` that represents the instance for instance method calls or null for static method calls.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the receiving object of the method.</returns>
  public Expression Object { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.MethodCallExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="object">The `System.Linq.Expressions.MethodCallExpression.Object` property of the result.</param>
  /// <param name="arguments">The `System.Linq.Expressions.MethodCallExpression.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MethodCallExpression Update(Expression object, IEnumerable<Expression> arguments);
}
