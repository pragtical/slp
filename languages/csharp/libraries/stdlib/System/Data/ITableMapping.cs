using System.Data;

/// <summary>Associates a source table with a table in a `System.Data.DataSet`, and is implemented by the `System.Data.Common.DataTableMapping` class, which is used in common by .NET data providers.</summary>
public interface ITableMapping {

  /// <summary>Gets the derived `System.Data.Common.DataColumnMappingCollection` for the `System.Data.DataTable`.</summary>
  /// <returns>A collection of data column mappings.</returns>
  public IColumnMappingCollection ColumnMappings { get; }

  /// <summary>Gets or sets the case-insensitive name of the table within the `System.Data.DataSet`.</summary>
  /// <returns>The case-insensitive name of the table within the `System.Data.DataSet`.</returns>
  public string DataSetTable { get; set; }

  /// <summary>Gets or sets the case-sensitive name of the source table.</summary>
  /// <returns>The case-sensitive name of the source table.</returns>
  public string SourceTable { get; set; }
}
