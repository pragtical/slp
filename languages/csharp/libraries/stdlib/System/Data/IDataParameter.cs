using System.Data;

/// <summary>Represents a parameter to a Command object, and optionally, its mapping to `System.Data.DataSet` columns; and is implemented by .NET data providers that access data sources.</summary>
public interface IDataParameter {

  /// <summary>Gets or sets the `System.Data.DbType` of the parameter.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property was not set to a valid `System.Data.DbType`.</exception>
  /// <returns>One of the `System.Data.DbType` values. The default is `System.Data.DbType.String`.</returns>
  public DbType DbType { get; set; }

  /// <summary>Gets or sets a value indicating whether the parameter is input-only, output-only, bidirectional, or a stored procedure return value parameter.</summary>
  /// <exception cref="T:System.ArgumentException">The property was not set to one of the valid `System.Data.ParameterDirection` values.</exception>
  /// <returns>One of the `System.Data.ParameterDirection` values. The default is `Input`.</returns>
  public ParameterDirection Direction { get; set; }

  /// <summary>Gets a value indicating whether the parameter accepts null values.</summary>
  /// <returns>`true` if null values are accepted; otherwise, `false`. The default is `false`.</returns>
  public bool IsNullable { get; }

  /// <summary>Gets or sets the name of the `System.Data.IDataParameter`.</summary>
  /// <returns>The name of the `System.Data.IDataParameter`. The default is an empty string.</returns>
  public string ParameterName { get; set; }

  /// <summary>Gets or sets the name of the source column that is mapped to the `System.Data.DataSet` and used for loading or returning the `System.Data.IDataParameter.Value`.</summary>
  /// <returns>The name of the source column that is mapped to the `System.Data.DataSet`. The default is an empty string.</returns>
  public string SourceColumn { get; set; }

  /// <summary>Gets or sets the `System.Data.DataRowVersion` to use when loading `System.Data.IDataParameter.Value`.</summary>
  /// <exception cref="T:System.ArgumentException">The property was not set one of the `System.Data.DataRowVersion` values.</exception>
  /// <returns>One of the `System.Data.DataRowVersion` values. The default is `Current`.</returns>
  public DataRowVersion SourceVersion { get; set; }

  /// <summary>Gets or sets the value of the parameter.</summary>
  /// <returns>An `System.Object` that is the value of the parameter. The default value is null.</returns>
  public object Value { get; set; }
}
