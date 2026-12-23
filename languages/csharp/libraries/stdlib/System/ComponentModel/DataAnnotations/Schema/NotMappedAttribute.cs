using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Denotes that a property or class should be excluded from database mapping.</summary>
public class NotMappedAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.NotMappedAttribute` class.</summary>
  public NotMappedAttribute();
}
