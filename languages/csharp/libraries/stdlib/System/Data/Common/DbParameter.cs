using System.Data.Common;

/// <summary>Represents a parameter to a `System.Data.Common.DbCommand` and optionally, its mapping to a `System.Data.DataSet` column. For more information on parameters, see Configuring Parameters and Parameter Data Types.</summary>
public class DbParameter : MarshalByRefObject {

  /// <summary>Gets or sets the `System.Data.DbType` of the parameter.</summary>
  /// <exception cref="T:System.ArgumentException">The property is not set to a valid `System.Data.DbType`.</exception>
  /// <returns>One of the `System.Data.DbType` values. The default is `System.Data.DbType.String`.</returns>
  public DbType DbType { get; set; }

  /// <summary>Gets or sets a value that indicates whether the parameter is input-only, output-only, bidirectional, or a stored procedure return value parameter.</summary>
  /// <exception cref="T:System.ArgumentException">The property is not set to one of the valid `System.Data.ParameterDirection` values.</exception>
  /// <returns>One of the `System.Data.ParameterDirection` values. The default is `Input`.</returns>
  public ParameterDirection Direction { get; set; }

  /// <summary>Gets or sets a value that indicates whether the parameter accepts null values.</summary>
  /// <returns>`true` if null values are accepted; otherwise `false`. The default is `false`.</returns>
  public bool IsNullable { get; set; }

  /// <summary>Gets or sets the name of the `System.Data.Common.DbParameter`.</summary>
  /// <returns>The name of the `System.Data.Common.DbParameter`. The default is an empty string ("").</returns>
  public string ParameterName { get; set; }

  /// <summary>Gets or sets the maximum number of digits used to represent the `System.Data.Common.DbParameter.Value` property.</summary>
  /// <returns>The maximum number of digits used to represent the `System.Data.Common.DbParameter.Value` property.</returns>
  public byte Precision { get; set; }

  /// <summary>Gets or sets the number of decimal places to which `System.Data.Common.DbParameter.Value` is resolved.</summary>
  /// <returns>The number of decimal places to which `System.Data.Common.DbParameter.Value` is resolved.</returns>
  public byte Scale { get; set; }

  /// <summary>Gets or sets the maximum size, in bytes, of the data within the column.</summary>
  /// <returns>The maximum size, in bytes, of the data within the column. The default value is inferred from the parameter value.</returns>
  public int Size { get; set; }

  /// <summary>Gets or sets the name of the source column mapped to the `System.Data.DataSet` and used for loading or returning the `System.Data.Common.DbParameter.Value`.</summary>
  /// <returns>The name of the source column mapped to the `System.Data.DataSet`. The default is an empty string.</returns>
  public string SourceColumn { get; set; }

  /// <summary>Gets or sets a value that indicates whether the source column is nullable. This allows `System.Data.Common.DbCommandBuilder` to correctly generate Update statements for nullable columns.</summary>
  /// <returns>`true` if the source column is nullable; `false` if it is not.</returns>
  public bool SourceColumnNullMapping { get; set; }

  /// <summary>Gets or sets the `System.Data.DataRowVersion` to use when you load `System.Data.Common.DbParameter.Value`.</summary>
  /// <exception cref="T:System.ArgumentException">The property is not set to one of the `System.Data.DataRowVersion` values.</exception>
  /// <returns>One of the `System.Data.DataRowVersion` values. The default is `Current`.</returns>
  public DataRowVersion SourceVersion { get; set; }

  /// <summary>Gets or sets the value of the parameter.</summary>
  /// <returns>An `System.Object` that is the value of the parameter. The default value is null.</returns>
  public object Value { get; set; }

  /// <summary>Resets the DbType property to its original settings.</summary>
  public void ResetDbType();
}
