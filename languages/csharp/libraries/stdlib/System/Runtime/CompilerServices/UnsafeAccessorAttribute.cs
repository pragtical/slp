using System.Runtime.CompilerServices;

/// <summary>Provides access to an inaccessible member of a specific type.</summary>
public class UnsafeAccessorAttribute : Attribute {

  /// <summary>Gets the kind of member to which access is provided.</summary>
  public UnsafeAccessorKind Kind { get; }

  /// <summary>Gets or sets the name of the member to which access is provided.</summary>
  public string Name { get; set; }

  /// <summary>Instantiates an `System.Runtime.CompilerServices.UnsafeAccessorAttribute` providing access to a member of kind `System.Runtime.CompilerServices.UnsafeAccessorKind`.</summary>
  /// <param name="kind">The kind of the target to which access is provided.</param>
  public UnsafeAccessorAttribute(UnsafeAccessorKind kind);
}
