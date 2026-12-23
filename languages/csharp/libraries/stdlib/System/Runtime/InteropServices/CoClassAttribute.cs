using System.Runtime.InteropServices;

/// <summary>Specifies the class identifier of a coclass imported from a type library.</summary>
public class CoClassAttribute : Attribute {

  /// <summary>Gets the class identifier of the original coclass.</summary>
  /// <returns>A `System.Type` containing the class identifier of the original coclass.</returns>
  public Type CoClass { get; }

  /// <summary>Initializes new instance of the `System.Runtime.InteropServices.CoClassAttribute` with the class identifier of the original coclass.</summary>
  /// <param name="coClass">A `System.Type` that contains the class identifier of the original coclass.</param>
  public CoClassAttribute(Type coClass);
}
