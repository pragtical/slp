using System.Data.Common;

/// <summary>Describes optional column metadata of the schema for a database table.</summary>
public class SchemaTableOptionalColumn {

  /// <summary>Specifies the value at which the series for new identity columns is assigned.</summary>
  public static string AutoIncrementSeed;

  /// <summary>Specifies the increment between values in the identity column.</summary>
  public static string AutoIncrementStep;

  /// <summary>The name of the catalog associated with the results of the latest query.</summary>
  public static string BaseCatalogName;

  /// <summary>The namespace of the column.</summary>
  public static string BaseColumnNamespace;

  /// <summary>The server name of the column.</summary>
  public static string BaseServerName;

  /// <summary>The namespace for the table that contains the column.</summary>
  public static string BaseTableNamespace;

  /// <summary>Specifies the mapping for the column.</summary>
  public static string ColumnMapping;

  /// <summary>The default value for the column.</summary>
  public static string DefaultValue;

  /// <summary>The expression used to compute the column.</summary>
  public static string Expression;

  /// <summary>Specifies whether the column values in the column are automatically incremented.</summary>
  public static string IsAutoIncrement;

  /// <summary>Specifies whether this column is hidden.</summary>
  public static string IsHidden;

  /// <summary>Specifies whether this column is read-only.</summary>
  public static string IsReadOnly;

  /// <summary>Specifies whether this column contains row version information.</summary>
  public static string IsRowVersion;

  /// <summary>Specifies the provider-specific data type of the column.</summary>
  public static string ProviderSpecificDataType;
}
