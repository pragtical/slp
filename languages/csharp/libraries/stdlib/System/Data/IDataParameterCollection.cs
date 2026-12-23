using System.Data;

/// <summary>Collects all parameters relevant to a Command object and their mappings to `System.Data.DataSet` columns, and is implemented by .NET data providers that access data sources.</summary>
public interface IDataParameterCollection {

  /// <summary>Gets or sets the parameter at the specified index.</summary>
  /// <param name="parameterName">The name of the parameter to retrieve.</param>
  /// <returns>An `System.Object` at the specified index.</returns>
  public object Item { get; set; }

  /// <summary>Gets a value indicating whether a parameter in the collection has the specified name.</summary>
  /// <param name="parameterName">The name of the parameter.</param>
  /// <returns>`true` if the collection contains the parameter; otherwise, `false`.</returns>
  public bool Contains(string parameterName);

  /// <summary>Gets the location of the `System.Data.IDataParameter` within the collection.</summary>
  /// <param name="parameterName">The name of the parameter.</param>
  /// <returns>The zero-based location of the `System.Data.IDataParameter` within the collection.</returns>
  public int IndexOf(string parameterName);

  /// <summary>Removes the `System.Data.IDataParameter` from the collection.</summary>
  /// <param name="parameterName">The name of the parameter.</param>
  public void RemoveAt(string parameterName);
}
