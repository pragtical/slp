using System.Runtime.CompilerServices;

/// <summary>Specifies a destination `System.Type` in another assembly.</summary>
public class TypeForwardedToAttribute : Attribute {

  /// <summary>Gets the destination `System.Type` in another assembly.</summary>
  /// <returns>The destination `System.Type` in another assembly.</returns>
  public Type Destination { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.TypeForwardedToAttribute` class specifying a destination `System.Type`.</summary>
  /// <param name="destination">The destination `System.Type` in another assembly.</param>
  public TypeForwardedToAttribute(Type destination);
}
