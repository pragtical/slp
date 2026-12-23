using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Denotes a property used as a foreign key in a relationship.</summary>
public class ForeignKeyAttribute : Attribute {

  /// <summary>Gets the name of the associated navigation property or of the associated foreign keys.</summary>
  /// <returns>The name of the associated navigation property or of the associated foreign keys.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.ForeignKeyAttribute` class.</summary>
  /// <param name="name">The name of the associated navigation property, or the name of one or more associated foreign keys.</param>
  public ForeignKeyAttribute(string name);
}
