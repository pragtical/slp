using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines type-level information for managed class types exposed to COM.</summary>
public interface IComExposedClass {

  /// <summary>Gets the COM interface information to provide to a `System.Runtime.InteropServices.ComWrappers` instance to expose this type to COM.</summary>
  /// <param name="count">The number of COM interfaces this type implements.</param>
  /// <returns>The interface entry information for the interfaces the type implements.</returns>
  public static ComInterfaceEntry* GetComInterfaceEntries(out int count);
}
