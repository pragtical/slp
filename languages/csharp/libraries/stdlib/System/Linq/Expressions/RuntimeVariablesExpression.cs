using System.Linq.Expressions;

/// <summary>An expression that provides runtime read/write permission for variables.</summary>
public class RuntimeVariablesExpression : Expression {

  /// <summary>Returns the node type of this Expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.RuntimeVariablesExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>The variables or parameters to which to provide runtime access.</summary>
  /// <returns>The read-only collection containing parameters that will be provided the runtime access.</returns>
  public ReadOnlyCollection<ParameterExpression> Variables { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="variables">The `System.Linq.Expressions.RuntimeVariablesExpression.Variables` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public RuntimeVariablesExpression Update(IEnumerable<ParameterExpression> variables);
}
