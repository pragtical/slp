using System.ComponentModel.DataAnnotations.Schema;

/// <summary>Specifies the inverse of a navigation property that represents the other end of the same relationship.</summary>
public class InversePropertyAttribute : Attribute {

  /// <summary>Gets the navigation property representing the other end of the same relationship.</summary>
  /// <returns>The property of the attribute.</returns>
  public string Property { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Schema.InversePropertyAttribute` class using the specified property.</summary>
  /// <param name="property">The navigation property representing the other end of the same relationship.</param>
  public InversePropertyAttribute(string property);
}
