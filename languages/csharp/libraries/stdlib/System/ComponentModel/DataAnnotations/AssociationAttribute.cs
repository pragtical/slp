using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that an entity member represents a data relationship, such as a foreign key relationship.</summary>
public class AssociationAttribute : Attribute {

  /// <summary>Gets or sets a value that indicates whether the association member represents a foreign key.</summary>
  /// <returns>`true` if the association represents a foreign key; otherwise, `false`.</returns>
  public bool IsForeignKey { get; set; }

  /// <summary>Gets the name of the association.</summary>
  /// <returns>The name of the association.</returns>
  public string Name { get; }

  /// <summary>Gets the property names of the key values on the OtherKey side of the association.</summary>
  /// <returns>A comma-separated list of the property names that represent the key values on the OtherKey side of the association.</returns>
  public string OtherKey { get; }

  /// <summary>Gets a collection of individual key members that are specified in the `System.ComponentModel.DataAnnotations.AssociationAttribute.OtherKey` property.</summary>
  /// <returns>A collection of individual key members that are specified in the `System.ComponentModel.DataAnnotations.AssociationAttribute.OtherKey` property.</returns>
  public IEnumerable<string> OtherKeyMembers { get; }

  /// <summary>Gets the property names of the key values on the ThisKey side of the association.</summary>
  /// <returns>A comma-separated list of the property names that represent the key values on the ThisKey side of the association.</returns>
  public string ThisKey { get; }

  /// <summary>Gets a collection of individual key members that are specified in the `System.ComponentModel.DataAnnotations.AssociationAttribute.ThisKey` property.</summary>
  /// <returns>A collection of individual key members that are specified in the `System.ComponentModel.DataAnnotations.AssociationAttribute.ThisKey` property.</returns>
  public IEnumerable<string> ThisKeyMembers { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.AssociationAttribute` class.</summary>
  /// <param name="name">The name of the association.</param>
  /// <param name="thisKey">A comma-separated list of the property names of the key values on the `thisKey` side of the association.</param>
  /// <param name="otherKey">A comma-separated list of the property names of the key values on the `otherKey` side of the association.</param>
  public AssociationAttribute(string name, string thisKey, string otherKey);
}
