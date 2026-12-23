using System.Linq;

/// <summary>Represents an `System.Collections.Generic.IEnumerable` collection as an `System.Linq.IQueryable` data source.</summary>
public class EnumerableQuery<T> : EnumerableQuery {

  /// <summary>Initializes a new instance of the `System.Linq.EnumerableQuery` class and associates it with an `System.Collections.Generic.IEnumerable` collection.</summary>
  /// <param name="enumerable">A collection to associate with the new instance.</param>
  public EnumerableQuery(IEnumerable<T> enumerable);

  /// <summary>Initializes a new instance of the `System.Linq.EnumerableQuery` class and associates the instance with an expression tree.</summary>
  /// <param name="expression">An expression tree to associate with the new instance.</param>
  public EnumerableQuery(Expression expression);

  /// <summary>Returns a textual representation of the enumerable collection or, if it is null, of the expression tree that is associated with this instance.</summary>
  /// <returns>A textual representation of the enumerable collection or, if it is null, of the expression tree that is associated with this instance.</returns>
  public string ToString();
}
