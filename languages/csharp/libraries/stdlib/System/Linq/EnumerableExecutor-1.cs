using System.Linq;

/// <summary>Represents an expression tree and provides functionality to execute the expression tree after rewriting it.</summary>
public class EnumerableExecutor<T> : EnumerableExecutor {

  /// <summary>Initializes a new instance of the `System.Linq.EnumerableExecutor` class.</summary>
  /// <param name="expression">An expression tree to associate with the new instance.</param>
  public EnumerableExecutor(Expression expression);
}
