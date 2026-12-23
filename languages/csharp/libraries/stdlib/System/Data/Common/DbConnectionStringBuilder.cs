using System.Data.Common;

/// <summary>Provides a base class for strongly typed connection string builders.</summary>
public class DbConnectionStringBuilder {

  /// <summary>Gets or sets a value that indicates whether the `System.Data.Common.DbConnectionStringBuilder.ConnectionString` property is visible in Visual Studio designers.</summary>
  /// <returns>`true` if the connection string is visible within designers; `false` otherwise. The default is `true`.</returns>
  public bool BrowsableConnectionString { get; set; }

  /// <summary>Gets or sets the connection string associated with the `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <exception cref="T:System.ArgumentException">An invalid connection string argument has been supplied.</exception>
  /// <returns>The current connection string, created from the key/value pairs that are contained within the `System.Data.Common.DbConnectionStringBuilder`. The default value is an empty string.</returns>
  public string ConnectionString { get; set; }

  /// <summary>Gets the current number of keys that are contained within the `System.Data.Common.DbConnectionStringBuilder.ConnectionString` property.</summary>
  /// <returns>The number of keys that are contained within the connection string maintained by the `System.Data.Common.DbConnectionStringBuilder` instance.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.Common.DbConnectionStringBuilder` has a fixed size.</summary>
  /// <returns>`true` if the `System.Data.Common.DbConnectionStringBuilder` has a fixed size; otherwise `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.Common.DbConnectionStringBuilder` is read-only.</summary>
  /// <returns>`true` if the `System.Data.Common.DbConnectionStringBuilder` is read-only; otherwise `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="keyword">The key of the item to get or set.</param>
  /// <exception cref="T:System.ArgumentException">The value for `keyword` has not been set in the collection.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keyword` is a null reference (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set, and the `System.Data.Common.DbConnectionStringBuilder` is read-only. -or- The property is set, `keyword` does not exist in the collection, and the `System.Data.Common.DbConnectionStringBuilder` has a fixed size.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, trying to get it throws an `System.ArgumentException`, and trying to set it creates a new element using the specified key. Passing a null (`Nothing` in Visual Basic) key throws an `System.ArgumentNullException`. Assigning a null value removes the key/value pair.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` that contains the keys in the `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <returns>An `System.Collections.ICollection` that contains the keys in the `System.Data.Common.DbConnectionStringBuilder`.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an `System.Collections.ICollection` that contains the values in the `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <returns>An `System.Collections.ICollection` that contains the values in the `System.Data.Common.DbConnectionStringBuilder`.</returns>
  public ICollection Values { get; }

  /// <summary>Initializes a new instance of the `System.Data.Common.DbConnectionStringBuilder` class.</summary>
  public DbConnectionStringBuilder();

  /// <summary>Initializes a new instance of the `System.Data.Common.DbConnectionStringBuilder` class, optionally using ODBC rules for quoting values.</summary>
  /// <param name="useOdbcRules">`true` to use {} to delimit fields; `false` to use quotation marks.</param>
  public DbConnectionStringBuilder(bool useOdbcRules);

  /// <summary>Adds an entry with the specified key and value into the `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <param name="keyword">The key to add to the `System.Data.Common.DbConnectionStringBuilder`.</param>
  /// <param name="value">The value for the specified key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyword` is a null reference (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Data.Common.DbConnectionStringBuilder` is read-only. -or- The `System.Data.Common.DbConnectionStringBuilder` has a fixed size.</exception>
  public void Add(string keyword, object value);

  /// <summary>Provides an efficient and safe way to append a key and value to an existing `System.Text.StringBuilder` object.</summary>
  /// <param name="builder">The `System.Text.StringBuilder` to which to add the key/value pair.</param>
  /// <param name="keyword">The key to be added.</param>
  /// <param name="value">The value for the supplied key.</param>
  public static void AppendKeyValuePair(StringBuilder builder, string keyword, string value);

  /// <summary>Provides an efficient and safe way to append a key and value to an existing `System.Text.StringBuilder` object.</summary>
  /// <param name="builder">The `System.Text.StringBuilder` to which to add the key/value pair.</param>
  /// <param name="keyword">The key to be added.</param>
  /// <param name="value">The value for the supplied key.</param>
  /// <param name="useOdbcRules">`true` to use {} to delimit fields, `false` to use quotation marks.</param>
  public static void AppendKeyValuePair(StringBuilder builder, string keyword, string value, bool useOdbcRules);

  /// <summary>Clears the contents of the `System.Data.Common.DbConnectionStringBuilder` instance.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Data.Common.DbConnectionStringBuilder` is read-only.</exception>
  public void Clear();

  /// <summary>Determines whether the `System.Data.Common.DbConnectionStringBuilder` contains a specific key.</summary>
  /// <param name="keyword">The key to locate in the `System.Data.Common.DbConnectionStringBuilder`.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyword` is a null reference (`Nothing` in Visual Basic).</exception>
  /// <returns>`true` if the `System.Data.Common.DbConnectionStringBuilder` contains an entry with the specified key; otherwise `false`.</returns>
  public bool ContainsKey(string keyword);

  /// <summary>Compares the connection information in this `System.Data.Common.DbConnectionStringBuilder` object with the connection information in the supplied object.</summary>
  /// <param name="connectionStringBuilder">The `System.Data.Common.DbConnectionStringBuilder` to be compared with this `System.Data.Common.DbConnectionStringBuilder` object.</param>
  /// <returns>`true` if the connection information in both of the `System.Data.Common.DbConnectionStringBuilder` objects causes an equivalent connection string; otherwise `false`.</returns>
  public bool EquivalentTo(DbConnectionStringBuilder connectionStringBuilder);

  /// <summary>Removes the entry with the specified key from the `System.Data.Common.DbConnectionStringBuilder` instance.</summary>
  /// <param name="keyword">The key of the key/value pair to be removed from the connection string in this `System.Data.Common.DbConnectionStringBuilder`.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyword` is null (`Nothing` in Visual Basic)</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Data.Common.DbConnectionStringBuilder` is read-only, or the `System.Data.Common.DbConnectionStringBuilder` has a fixed size.</exception>
  /// <returns>`true` if the key existed within the connection string and was removed; `false` if the key did not exist.</returns>
  public bool Remove(string keyword);

  /// <summary>Indicates whether the specified key exists in this `System.Data.Common.DbConnectionStringBuilder` instance.</summary>
  /// <param name="keyword">The key to locate in the `System.Data.Common.DbConnectionStringBuilder`.</param>
  /// <returns>`true` if the `System.Data.Common.DbConnectionStringBuilder` contains an entry with the specified key; otherwise `false`.</returns>
  public bool ShouldSerialize(string keyword);

  /// <summary>Returns the connection string associated with this `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <returns>The current `System.Data.Common.DbConnectionStringBuilder.ConnectionString` property.</returns>
  public string ToString();

  /// <summary>Retrieves a value corresponding to the supplied key from this `System.Data.Common.DbConnectionStringBuilder`.</summary>
  /// <param name="keyword">The key of the item to retrieve.</param>
  /// <param name="value">The value corresponding to the `keyword`.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyword` contains a null value (`Nothing` in Visual Basic).</exception>
  /// <returns>`true` if `keyword` was found within the connection string, `false` otherwise.</returns>
  public bool TryGetValue(string keyword, out object value);
}
