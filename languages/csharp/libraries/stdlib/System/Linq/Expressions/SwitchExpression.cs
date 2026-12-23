using System.Linq.Expressions;

/// <summary>Represents a control expression that handles multiple selections by passing control to `System.Linq.Expressions.SwitchCase`.</summary>
public class SwitchExpression : Expression {

  /// <summary>Gets the collection of `System.Linq.Expressions.SwitchCase` objects for the switch.</summary>
  /// <returns>The collection of `System.Linq.Expressions.SwitchCase` objects.</returns>
  public ReadOnlyCollection<SwitchCase> Cases { get; }

  /// <summary>Gets the equality comparison method, if any.</summary>
  /// <returns>The `System.Reflection.MethodInfo` object representing the equality comparison method.</returns>
  public MethodInfo Comparison { get; }

  /// <summary>Gets the test for the switch.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the test for the switch.</returns>
  public Expression DefaultBody { get; }

  /// <summary>Returns the node type of this Expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the test for the switch.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the test for the switch.</returns>
  public Expression SwitchValue { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.SwitchExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="switchValue">The `System.Linq.Expressions.SwitchExpression.SwitchValue` property of the result.</param>
  /// <param name="cases">The `System.Linq.Expressions.SwitchExpression.Cases` property of the result.</param>
  /// <param name="defaultBody">The `System.Linq.Expressions.SwitchExpression.DefaultBody` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public SwitchExpression Update(Expression switchValue, IEnumerable<SwitchCase> cases, Expression defaultBody);
}
