using System.Data.Common;

/// <summary>Provides a mechanism for enumerating all available instances of database servers within the local network.</summary>
public class DbDataSourceEnumerator {

  /// <summary>Retrieves a `System.Data.DataTable` containing information about all visible instances of the server represented by the strongly typed instance of this class.</summary>
  /// <returns>A `System.Data.DataTable` containing information about the visible instances of the associated data source.</returns>
  public DataTable GetDataSources();
}
