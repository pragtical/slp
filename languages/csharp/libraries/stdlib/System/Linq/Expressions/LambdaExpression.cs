using System.Linq.Expressions;

/// <summary>Describes a lambda expression. This captures a block of code that is similar to a .NET method body.</summary>
public class LambdaExpression : Expression {

  /// <summary>Gets the body of the lambda expression.</summary>
  /// <returns>An `System.Linq.Expressions.Expression` that represents the body of the lambda expression.</returns>
  public Expression Body { get; }

  /// <summary>Gets the name of the lambda expression.</summary>
  /// <returns>The name of the lambda expression.</returns>
  public string Name { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the parameters of the lambda expression.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.ParameterExpression` objects that represent the parameters of the lambda expression.</returns>
  public ReadOnlyCollection<ParameterExpression> Parameters { get; }

  /// <summary>Gets the return type of the lambda expression.</summary>
  /// <returns>The `System.Type` object representing the type of the lambda expression.</returns>
  public Type ReturnType { get; }

  /// <summary>Gets the value that indicates if the lambda expression will be compiled with the tail call optimization.</summary>
  /// <returns>`true` if the lambda expression will be compiled with the tail call optimization; otherwise, `false`.</returns>
  public bool TailCall { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.LambdaExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Produces a delegate that represents the lambda expression.</summary>
  /// <returns>A `System.Delegate` that contains the compiled version of the lambda expression.</returns>
  public Delegate Compile();

  /// <summary>Produces an interpreted or compiled delegate that represents the lambda expression.</summary>
  /// <param name="preferInterpretation">`true` to indicate that the expression should be compiled to an interpreted form, if it's available; otherwise, `false`.</param>
  /// <returns>A delegate that represents the compiled lambda expression described by the `System.Linq.Expressions.LambdaExpression` object.</returns>
  public Delegate Compile(bool preferInterpretation);

  /// <summary>Produces a delegate that represents the lambda expression.</summary>
  /// <param name="debugInfoGenerator">Debugging information generator used by the compiler to mark sequence points and annotate local variables.</param>
  /// <returns>A delegate containing the compiled version of the lambda.</returns>
  public Delegate Compile(DebugInfoGenerator debugInfoGenerator);
}
