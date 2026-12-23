using System.Linq.Expressions;

/// <summary>Provides an internal interface for accessing the arguments of multiple tree nodes (DynamicExpression, ElementInit, MethodCallExpression, InvocationExpression, NewExpression, and IndexExpression). This API is for internal use only.</summary>
public interface IArgumentProvider {

  /// <summary>Returns the number of arguments to the expression tree node. This API is for internal use only.</summary>
  /// <returns>The number of arguments to the expression tree node as `System.Int32`.</returns>
  public int ArgumentCount { get; }

  /// <summary>Returns the argument at `index`, throwing if `index` is out of bounds. This API is for internal use only.</summary>
  /// <param name="index">The index of the argument.</param>
  /// <returns>The argument at index.</returns>
  public Expression GetArgument(int index);
}
