using System.Linq.Expressions;

/// <summary>Represents one case of a `System.Linq.Expressions.SwitchExpression`.</summary>
public class SwitchCase {

  /// <summary>Gets the body of this case.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object that represents the body of the case block.</returns>
  public Expression Body { get; }

  /// <summary>Gets the values of this case. This case is selected for execution when the `System.Linq.Expressions.SwitchExpression.SwitchValue` matches any of these values.</summary>
  /// <returns>The read-only collection of the values for this case block.</returns>
  public ReadOnlyCollection<Expression> TestValues { get; }

  /// <summary>Returns a `System.String` that represents the current `System.Object`.</summary>
  /// <returns>A `System.String` that represents the current `System.Object`.</returns>
  public string ToString();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="testValues">The `System.Linq.Expressions.SwitchCase.TestValues` property of the result.</param>
  /// <param name="body">The `System.Linq.Expressions.SwitchCase.Body` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public SwitchCase Update(IEnumerable<Expression> testValues, Expression body);
}
