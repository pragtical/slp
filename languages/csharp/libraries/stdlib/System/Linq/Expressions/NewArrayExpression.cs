using System.Linq.Expressions;

/// <summary>Represents creating a new array and possibly initializing the elements of the new array.</summary>
public class NewArrayExpression : Expression {

  /// <summary>Gets the bounds of the array if the value of the `System.Linq.Expressions.Expression.NodeType` property is `System.Linq.Expressions.ExpressionType.NewArrayBounds`, or the values to initialize the elements of the new array if the value of the `System.Linq.Expressions.Expression.NodeType` property is `System.Linq.Expressions.ExpressionType.NewArrayInit`.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.Expression` objects which represent either the bounds of the array or the initialization values.</returns>
  public ReadOnlyCollection<Expression> Expressions { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.NewArrayExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="expressions">The `System.Linq.Expressions.NewArrayExpression.Expressions` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public NewArrayExpression Update(IEnumerable<Expression> expressions);
}
