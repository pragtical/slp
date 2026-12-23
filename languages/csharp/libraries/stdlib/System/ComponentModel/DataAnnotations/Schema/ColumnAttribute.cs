using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Represents the database column that a property is mapped to.</summary>
public class ColumnAttribute : Attribute {

  /// <summary>Gets the name of the column the property is mapped to.</summary>
  /// <returns>The name of the column the property is mapped to.</returns>
  public string Name { get; }

  /// <summary>Gets or sets the zero-based order of the column the property is mapped to.</summary>
  /// <returns>The order of the column.</returns>
  public int Order { get; set; }

  /// <summary>Gets or sets the database provider specific data type of the column the property is mapped to.</summary>
  /// <returns>The database provider specific data type of the column the property is mapped to.</returns>
  public string TypeName { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.ColumnAttribute` class.</summary>
  public ColumnAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.ColumnAttribute` class.</summary>
  /// <param name="name">The name of the column the property is mapped to.</param>
  public ColumnAttribute(string name);
}
