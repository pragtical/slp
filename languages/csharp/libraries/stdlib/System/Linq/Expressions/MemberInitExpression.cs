using System.Linq.Expressions;

/// <summary>Represents calling a constructor and initializing one or more members of the new object.</summary>
public class MemberInitExpression : Expression {

  /// <summary>Gets the bindings that describe how to initialize the members of the newly created object.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.MemberBinding` objects which describe how to initialize the members.</returns>
  public ReadOnlyCollection<MemberBinding> Bindings { get; }

  /// <summary>Gets a value that indicates whether the expression tree node can be reduced.</summary>
  /// <returns>`true` if the node can be reduced; otherwise, `false`.</returns>
  public bool CanReduce { get; }

  /// <summary>Gets the expression that represents the constructor call.</summary>
  /// <returns>A `System.Linq.Expressions.NewExpression` that represents the constructor call.</returns>
  public NewExpression NewExpression { get; }

  /// <summary>Returns the node type of this Expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.MemberInitExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Reduces the `System.Linq.Expressions.MemberInitExpression` to a simpler expression.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression Reduce();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="newExpression">The `System.Linq.Expressions.MemberInitExpression.NewExpression` property of the result.</param>
  /// <param name="bindings">The `System.Linq.Expressions.MemberInitExpression.Bindings` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MemberInitExpression Update(NewExpression newExpression, IEnumerable<MemberBinding> bindings);
}
