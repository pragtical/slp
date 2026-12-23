using System.Runtime.CompilerServices;

/// <summary>Indicates that the use of `System.Object` on a member is meant to be treated as a dynamically dispatched type.</summary>
public class DynamicAttribute : Attribute {

  /// <summary>Specifies, in a prefix traversal of a type's construction, which `System.Object` occurrences are meant to be treated as a dynamically dispatched type.</summary>
  /// <returns>The list of `System.Object` occurrences that are meant to be treated as a dynamically dispatched type.</returns>
  public IList<bool> TransformFlags { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.DynamicAttribute` class.</summary>
  public DynamicAttribute();

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.DynamicAttribute` class.</summary>
  /// <param name="transformFlags">Specifies, in a prefix traversal of a type's construction, which `System.Object` occurrences are meant to be treated as a dynamically dispatched type.</param>
  public DynamicAttribute(bool[] transformFlags);
}
