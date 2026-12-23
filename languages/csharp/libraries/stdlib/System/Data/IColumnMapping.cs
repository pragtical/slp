using System.Data;

/// <summary>Associates a data source column with a `System.Data.DataSet` column, and is implemented by the `System.Data.Common.DataColumnMapping` class, which is used in common by .NET data providers.</summary>
public interface IColumnMapping {

  /// <summary>Gets or sets the name of the column within the `System.Data.DataSet` to map to.</summary>
  /// <returns>The name of the column within the `System.Data.DataSet` to map to. The name is not case sensitive.</returns>
  public string DataSetColumn { get; set; }

  /// <summary>Gets or sets the name of the column within the data source to map from. The name is case-sensitive.</summary>
  /// <returns>The case-sensitive name of the column in the data source.</returns>
  public string SourceColumn { get; set; }
}
