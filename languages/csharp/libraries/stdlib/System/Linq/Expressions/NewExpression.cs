using System.Linq.Expressions;

/// <summary>Represents a constructor call.</summary>
public class NewExpression : Expression {

  /// <summary>Gets the arguments to the constructor.</summary>
  /// <returns>A collection of `System.Linq.Expressions.Expression` objects that represent the arguments to the constructor.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Gets the called constructor.</summary>
  /// <returns>The `System.Reflection.ConstructorInfo` that represents the called constructor.</returns>
  public ConstructorInfo Constructor { get; }

  /// <summary>Gets the members that can retrieve the values of the fields that were initialized with constructor arguments.</summary>
  /// <returns>A collection of `System.Reflection.MemberInfo` objects that represent the members that can retrieve the values of the fields that were initialized with constructor arguments.</returns>
  public ReadOnlyCollection<MemberInfo> Members { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.NewExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="arguments">The `System.Linq.Expressions.NewExpression.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public NewExpression Update(IEnumerable<Expression> arguments);
}
