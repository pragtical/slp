using System.Data.Common;

/// <summary>Describes the column metadata of the schema for a database table.</summary>
public class SchemaTableColumn {

  /// <summary>Specifies whether value `DBNull` is allowed.</summary>
  public static string AllowDBNull;

  /// <summary>Specifies the name of the column in the schema table.</summary>
  public static string BaseColumnName;

  /// <summary>Specifies the name of the schema in the schema table.</summary>
  public static string BaseSchemaName;

  /// <summary>Specifies the name of the table in the schema table.</summary>
  public static string BaseTableName;

  /// <summary>Specifies the name of the column in the schema table.</summary>
  public static string ColumnName;

  /// <summary>Specifies the ordinal of the column.</summary>
  public static string ColumnOrdinal;

  /// <summary>Specifies the size of the column.</summary>
  public static string ColumnSize;

  /// <summary>Specifies the type of data in the column.</summary>
  public static string DataType;

  /// <summary>Specifies whether this column is aliased.</summary>
  public static string IsAliased;

  /// <summary>Specifies whether this column is an expression.</summary>
  public static string IsExpression;

  /// <summary>Specifies whether this column is a key for the table.</summary>
  public static string IsKey;

  /// <summary>Specifies whether this column contains long data.</summary>
  public static string IsLong;

  /// <summary>Specifies whether a unique constraint applies to this column.</summary>
  public static string IsUnique;

  /// <summary>Specifies the non-versioned provider-specific data type of the column.</summary>
  public static string NonVersionedProviderType;

  /// <summary>Specifies the precision of the column data, if the data is numeric.</summary>
  public static string NumericPrecision;

  /// <summary>Specifies the scale of the column data, if the data is numeric.</summary>
  public static string NumericScale;

  /// <summary>Specifies the provider-specific data type of the column.</summary>
  public static string ProviderType;
}
