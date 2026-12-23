using System.Linq.Expressions;

/// <summary>Represents a visitor or rewriter for expression trees.</summary>
public class ExpressionVisitor {

  /// <summary>Dispatches the list of expressions to one of the more specialized visit methods in this class.</summary>
  /// <param name="nodes">The expressions to visit.</param>
  /// <returns>The modified expression list, if any one of the elements were modified; otherwise, returns the original expression list.</returns>
  public ReadOnlyCollection<Expression> Visit(ReadOnlyCollection<Expression> nodes);

  /// <summary>Dispatches the expression to one of the more specialized visit methods in this class.</summary>
  /// <param name="node">The expression to visit.</param>
  /// <returns>The modified expression, if it or any subexpression was modified; otherwise, returns the original expression.</returns>
  public Expression Visit(Expression node);

  /// <summary>Visits all expressions in the collection, casting the results back to the original expression type.</summary>
  /// <param name="nodes">The expressions to visit.</param>
  /// <param name="callerName">The name of the calling method; used to report a better error message.</param>
  /// <exception cref="T:System.InvalidOperationException">The visit method for one of the expressions returned a different type.</exception>
  /// <returns>The modified expression collection, if any expression was modified; otherwise, returns the original expression collection.</returns>
  public ReadOnlyCollection<T> VisitAndConvert<T>(ReadOnlyCollection<T> nodes, string callerName);

  /// <summary>Visits an expression, casting the result back to the original expression type.</summary>
  /// <param name="node">The expression to visit.</param>
  /// <param name="callerName">The name of the calling method; used to report to report a better error message.</param>
  /// <exception cref="T:System.InvalidOperationException">The visit method for this node returned a different type.</exception>
  /// <returns>The modified expression, if it or any subexpression was modified; otherwise, returns the original expression.</returns>
  public T VisitAndConvert<T>(T node, string callerName);

  /// <summary>Visits all nodes in the collection using a specified element visitor.</summary>
  /// <param name="nodes">The nodes to visit.</param>
  /// <param name="elementVisitor">A delegate that visits a single element, optionally replacing it with a new element.</param>
  /// <returns>The modified node list, if any of the elements were modified; otherwise, returns the original node list.</returns>
  public static ReadOnlyCollection<T> Visit<T>(ReadOnlyCollection<T> nodes, Func<T,T> elementVisitor);
}
