using System.ComponentModel;

/// <summary>Provides functionality to an object to return a list that can be bound to a data source.</summary>
public interface IListSource {

  /// <summary>Gets a value indicating whether the collection is a collection of `System.Collections.IList` objects.</summary>
  /// <returns>`true` if the collection is a collection of `System.Collections.IList` objects; otherwise, `false`.</returns>
  public bool ContainsListCollection { get; }

  /// <summary>Returns an `System.Collections.IList` that can be bound to a data source from an object that does not implement an `System.Collections.IList` itself.</summary>
  /// <returns>An `System.Collections.IList` that can be bound to a data source from the object.</returns>
  public IList GetList();
}
