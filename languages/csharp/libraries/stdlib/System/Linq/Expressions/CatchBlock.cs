using System.Linq.Expressions;

/// <summary>Represents a catch statement in a try block.</summary>
public class CatchBlock {

  /// <summary>Gets the body of the catch block.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the catch body.</returns>
  public Expression Body { get; }

  /// <summary>Gets the body of the `System.Linq.Expressions.CatchBlock` filter.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` object representing the body of the `System.Linq.Expressions.CatchBlock` filter.</returns>
  public Expression Filter { get; }

  /// <summary>Gets the type of `System.Exception` this handler catches.</summary>
  /// <returns>The `System.Type` object representing the type of `System.Exception` this handler catches.</returns>
  public Type Test { get; }

  /// <summary>Gets a reference to the `System.Exception` object caught by this handler.</summary>
  /// <returns>The `System.Linq.Expressions.ParameterExpression` object representing a reference to the `System.Exception` object caught by this handler.</returns>
  public ParameterExpression Variable { get; }

  /// <summary>Returns a `System.String` that represents the current `System.Object`.</summary>
  /// <returns>A `System.String` that represents the current `System.Object`.</returns>
  public string ToString();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="variable">The `System.Linq.Expressions.CatchBlock.Variable` property of the result.</param>
  /// <param name="filter">The `System.Linq.Expressions.CatchBlock.Filter` property of the result.</param>
  /// <param name="body">The `System.Linq.Expressions.CatchBlock.Body` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public CatchBlock Update(ParameterExpression variable, Expression filter, Expression body);
}
