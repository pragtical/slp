using System.Data.Common;

/// <summary>Represents a set of methods for creating instances of a provider's implementation of the data source classes.</summary>
public class DbProviderFactory {

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbProviderFactory` instance supports the `System.Data.Common.DbBatch` class.</summary>
  /// <returns>`true` if this instance supports the `System.Data.Common.DbBatch` class; otherwise, `false`. The default is `false`.</returns>
  public bool CanCreateBatch { get; }

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbProviderFactory` instance supports the `System.Data.Common.DbCommandBuilder` class.</summary>
  /// <returns>`true` if this instance supports the `System.Data.Common.DbCommandBuilder` class; otherwise, `false`.</returns>
  public bool CanCreateCommandBuilder { get; }

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbProviderFactory` instance supports the `System.Data.Common.DbDataAdapter` class.</summary>
  /// <returns>`true` if the instance supports the `System.Data.Common.DbDataAdapter` class; otherwise, `false`.</returns>
  public bool CanCreateDataAdapter { get; }

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbProviderFactory` instance supports the `System.Data.Common.DbDataSourceEnumerator` class.</summary>
  /// <returns>`true` if the instance supports the `System.Data.Common.DbDataSourceEnumerator` class; otherwise, `false`.</returns>
  public bool CanCreateDataSourceEnumerator { get; }

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbBatch` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbBatch`.</returns>
  public DbBatch CreateBatch();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbBatchCommand` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbBatchCommand`.</returns>
  public DbBatchCommand CreateBatchCommand();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbCommand` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbCommand`.</returns>
  public DbCommand CreateCommand();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbCommandBuilder` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbCommandBuilder`.</returns>
  public DbCommandBuilder CreateCommandBuilder();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbConnection` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbConnection`.</returns>
  public DbConnection CreateConnection();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbConnectionStringBuilder` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbConnectionStringBuilder`.</returns>
  public DbConnectionStringBuilder CreateConnectionStringBuilder();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbDataAdapter` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbDataAdapter`.</returns>
  public DbDataAdapter CreateDataAdapter();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbDataSourceEnumerator` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbDataSourceEnumerator`.</returns>
  public DbDataSourceEnumerator CreateDataSourceEnumerator();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbParameter` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbParameter`.</returns>
  public DbParameter CreateParameter();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbDataSource` class, representing the database for the given connection string and ready to hand out connections to it.</summary>
  /// <param name="connectionString">The connection string of the database to be represented by this `System.Data.Common.DbDataSource`. The exact contents of the connection string depend on the specific data source for this connection.</param>
  /// <returns>A new instance of `System.Data.Common.DbDataSource`.</returns>
  public DbDataSource CreateDataSource(string connectionString);
}
