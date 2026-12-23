using System.Linq;

/// <summary>Defines methods to create and execute queries that are described by an `System.Linq.IQueryable` object.</summary>
public interface IQueryProvider {

  /// <summary>Constructs an `System.Linq.IQueryable` object that can evaluate the query represented by a specified expression tree.</summary>
  /// <param name="expression">An expression tree that represents a LINQ query.</param>
  /// <returns>An `System.Linq.IQueryable` that can evaluate the query represented by the specified expression tree.</returns>
  public IQueryable CreateQuery(Expression expression);

  /// <summary>Constructs an `System.Linq.IQueryable` object that can evaluate the query represented by a specified expression tree.</summary>
  /// <param name="expression">An expression tree that represents a LINQ query.</param>
  /// <returns>An `System.Linq.IQueryable` that can evaluate the query represented by the specified expression tree.</returns>
  public IQueryable<TElement> CreateQuery<TElement>(Expression expression);

  /// <summary>Executes the query represented by a specified expression tree.</summary>
  /// <param name="expression">An expression tree that represents a LINQ query.</param>
  /// <returns>The value that results from executing the specified query.</returns>
  public object Execute(Expression expression);

  /// <summary>Executes the strongly-typed query represented by a specified expression tree.</summary>
  /// <param name="expression">An expression tree that represents a LINQ query.</param>
  /// <returns>The value that results from executing the specified query.</returns>
  public TResult Execute<TResult>(Expression expression);
}
