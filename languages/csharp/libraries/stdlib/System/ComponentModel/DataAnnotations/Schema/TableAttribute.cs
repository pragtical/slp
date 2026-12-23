using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Specifies the database table that a class is mapped to.</summary>
public class TableAttribute : Attribute {

  /// <summary>Gets the name of the table the class is mapped to.</summary>
  /// <returns>The name of the table the class is mapped to.</returns>
  public string Name { get; }

  /// <summary>Gets or sets the schema of the table the class is mapped to.</summary>
  /// <returns>The schema of the table the class is mapped to.</returns>
  public string Schema { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.TableAttribute` class using the specified name of the table.</summary>
  /// <param name="name">The name of the table the class is mapped to.</param>
  public TableAttribute(string name);
}
