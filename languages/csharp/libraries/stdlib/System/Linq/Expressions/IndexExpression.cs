using System.Linq.Expressions;

/// <summary>Represents indexing a property or array.</summary>
public class IndexExpression : Expression {

  /// <summary>Gets the arguments that will be used to index the property or array.</summary>
  /// <returns>The read-only collection containing the arguments that will be used to index the property or array.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Gets the `System.Reflection.PropertyInfo` for the property if the expression represents an indexed property, returns null otherwise.</summary>
  /// <returns>The `System.Reflection.PropertyInfo` for the property if the expression represents an indexed property, otherwise null.</returns>
  public PropertyInfo Indexer { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>An object to index.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` representing the object to index.</returns>
  public Expression Object { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.IndexExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="object">The `System.Linq.Expressions.IndexExpression.Object` property of the result.</param>
  /// <param name="arguments">The `System.Linq.Expressions.IndexExpression.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public IndexExpression Update(Expression object, IEnumerable<Expression> arguments);
}
