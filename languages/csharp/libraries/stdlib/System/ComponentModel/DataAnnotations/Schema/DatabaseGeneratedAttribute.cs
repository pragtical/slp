using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Specifies how the database generates values for a property.</summary>
public class DatabaseGeneratedAttribute : Attribute {

  /// <summary>Gets or sets the pattern used to generate values for the property in the database.</summary>
  /// <returns>The database generated option.</returns>
  public DatabaseGeneratedOption DatabaseGeneratedOption { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.DatabaseGeneratedAttribute` class.</summary>
  /// <param name="databaseGeneratedOption">The database generated option.</param>
  public DatabaseGeneratedAttribute(DatabaseGeneratedOption databaseGeneratedOption);
}
