using System.Linq.Expressions;

/// <summary>Represents a strongly typed lambda expression as a data structure in the form of an expression tree. This class cannot be inherited.</summary>
public class Expression<TDelegate> : LambdaExpression {

  /// <summary>Compiles the lambda expression described by the expression tree into executable code and produces a delegate that represents the lambda expression.</summary>
  /// <returns>A delegate of type `TDelegate` that represents the compiled lambda expression described by the `System.Linq.Expressions.Expression`.</returns>
  public TDelegate Compile();

  /// <summary>Compiles the lambda expression described by the expression tree into interpreted or compiled code and produces a delegate that represents the lambda expression.</summary>
  /// <param name="preferInterpretation">`true` to indicate that the expression should be compiled to an interpreted form, if it is available; `false` otherwise.</param>
  /// <returns>A delegate that represents the compiled lambda expression described by the `System.Linq.Expressions.Expression`.</returns>
  public TDelegate Compile(bool preferInterpretation);

  /// <summary>Produces a delegate that represents the lambda expression.</summary>
  /// <param name="debugInfoGenerator">Debugging information generator used by the compiler to mark sequence points and annotate local variables.</param>
  /// <returns>A delegate containing the compiled version of the lambda.</returns>
  public TDelegate Compile(DebugInfoGenerator debugInfoGenerator);

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="body">The `System.Linq.Expressions.LambdaExpression.Body` property of the result.</param>
  /// <param name="parameters">The `System.Linq.Expressions.LambdaExpression.Parameters` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public Expression<TDelegate> Update(Expression body, IEnumerable<ParameterExpression> parameters);
}
