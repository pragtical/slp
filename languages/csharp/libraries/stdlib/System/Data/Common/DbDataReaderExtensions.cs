using System.Data.Common;

/// <summary>This class contains column schema extension methods for `System.Data.Common.DbDataReader`.</summary>
public class DbDataReaderExtensions {

  /// <summary>Gets a value that indicates whether a `System.Data.Common.DbDataReader` can get a column schema.</summary>
  /// <param name="reader">The `System.Data.Common.DbDataReader` to be checked for column schema support.</param>
  /// <returns>`true` if the `System.Data.Common.DbDataReader` can get a column schema; otherwise, `false`.</returns>
  public static bool CanGetColumnSchema(DbDataReader reader);

  /// <summary>Gets the column schema (`System.Data.Common.DbColumn` collection) for a `System.Data.Common.DbDataReader`.</summary>
  /// <param name="reader">The `System.Data.Common.DbDataReader` to return the column schema.</param>
  /// <returns>The column schema (`System.Data.Common.DbColumn` collection) for a `System.Data.Common.DbDataReader`.</returns>
  public static ReadOnlyCollection<DbColumn> GetColumnSchema(DbDataReader reader);
}
