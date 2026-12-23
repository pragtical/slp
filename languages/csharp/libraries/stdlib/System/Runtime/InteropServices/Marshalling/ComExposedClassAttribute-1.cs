using System.Runtime.InteropServices.Marshalling;

/// <summary>Indicates that a type's instances should be exposed to COM.</summary>
public class ComExposedClassAttribute<T> : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.Marshalling.ComExposedClassAttribute` class.</summary>
  public ComExposedClassAttribute();

  /// <summary>Gets the COM interface information to provide to a `System.Runtime.InteropServices.ComWrappers` instance to expose this type to COM.</summary>
  /// <param name="count">The number of COM interfaces this type implements.</param>
  /// <returns>The interface entry information for the interfaces the type implements.</returns>
  public ComInterfaceEntry* GetComInterfaceEntries(out int count);
}
