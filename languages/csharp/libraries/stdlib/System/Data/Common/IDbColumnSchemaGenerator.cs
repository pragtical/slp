using System.Data.Common;

/// <summary>Generates a column schema.</summary>
public interface IDbColumnSchemaGenerator {

  /// <summary>Gets the column schema (`System.Data.Common.DbColumn` collection).</summary>
  /// <returns>The column schema (`System.Data.Common.DbColumn` collection).</returns>
  public ReadOnlyCollection<DbColumn> GetColumnSchema();
}
