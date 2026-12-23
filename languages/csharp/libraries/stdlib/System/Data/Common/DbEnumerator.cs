using System.Data.Common;

/// <summary>Exposes the `System.Collections.IEnumerable.GetEnumerator` method, which supports a simple iteration over a collection by a .NET data provider.</summary>
public class DbEnumerator {

  /// <summary>Gets the current element in the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
  /// <returns>The current element in the collection.</returns>
  public object Current { get; }

  /// <summary>Initializes a new instance of the `System.Data.Common.DbEnumerator` class with the give n data reader.</summary>
  /// <param name="reader">The DataReader through which to iterate.</param>
  public DbEnumerator(DbDataReader reader);

  /// <summary>Initializes a new instance of the `System.Data.Common.DbEnumerator` class using the specified reader and indicates whether to automatically close the reader after iterating through its data.</summary>
  /// <param name="reader">The DataReader through which to iterate.</param>
  /// <param name="closeReader">`true` to automatically close the DataReader after iterating through its data; otherwise, `false`.</param>
  public DbEnumerator(DbDataReader reader, bool closeReader);

  /// <summary>Initializes a new instance of the `System.Data.Common.DbEnumerator` class using the specified `DataReader`.</summary>
  /// <param name="reader">The `DataReader` through which to iterate.</param>
  public DbEnumerator(IDataReader reader);

  /// <summary>Initializes a new instance of the `System.Data.Common.DbEnumerator` class using the specified `DataReader`, and indicates whether to automatically close the `DataReader` after iterating through its data.</summary>
  /// <param name="reader">The `DataReader` through which to iterate.</param>
  /// <param name="closeReader">`true` to automatically close the `DataReader` after iterating through its data; otherwise, `false`.</param>
  public DbEnumerator(IDataReader reader, bool closeReader);

  /// <summary>Advances the enumerator to the next element of the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  public void Reset();
}
