using System.Linq.Expressions;

/// <summary>Represents a constructor call that has a collection initializer.</summary>
public class ListInitExpression : Expression {

  /// <summary>Gets a value that indicates whether the expression tree node can be reduced.</summary>
  /// <returns>`true` if the node can be reduced; otherwise, `false`.</returns>
  public bool CanReduce { get; }

  /// <summary>Gets the element initializers that are used to initialize a collection.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.ElementInit` objects which represent the elements that are used to initialize the collection.</returns>
  public ReadOnlyCollection<ElementInit> Initializers { get; }

  /// <summary>Gets the expression that contains a call to the constructor of a collection type.</summary>
  /// <returns>A `System.Linq.Expressions.NewExpression` that represents the call to the constructor of a collection type.</returns>
  public NewExpression NewExpression { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.ListInitExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Reduces the binary expression node to a simpler expression.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression Reduce();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="newExpression">The `System.Linq.Expressions.ListInitExpression.NewExpression` property of the result.</param>
  /// <param name="initializers">The `System.Linq.Expressions.ListInitExpression.Initializers` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public ListInitExpression Update(NewExpression newExpression, IEnumerable<ElementInit> initializers);
}
