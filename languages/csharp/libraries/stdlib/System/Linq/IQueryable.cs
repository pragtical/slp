using System.Linq;

/// <summary>Provides functionality to evaluate queries against a specific data source wherein the type of the data is not specified.</summary>
public interface IQueryable {

  /// <summary>Gets the type of the element(s) that are returned when the expression tree associated with this instance of `System.Linq.IQueryable` is executed.</summary>
  /// <returns>A `System.Type` that represents the type of the element(s) that are returned when the expression tree associated with this object is executed.</returns>
  public Type ElementType { get; }

  /// <summary>Gets the expression tree that is associated with the instance of `System.Linq.IQueryable`.</summary>
  /// <returns>The `System.Linq.Expressions.Expression` that is associated with this instance of `System.Linq.IQueryable`.</returns>
  public Expression Expression { get; }

  /// <summary>Gets the query provider that is associated with this data source.</summary>
  /// <returns>The `System.Linq.IQueryProvider` that is associated with this data source.</returns>
  public IQueryProvider Provider { get; }
}
