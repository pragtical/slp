using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines details about a managed class type exposed to COM.</summary>
public interface IComExposedDetails {

  /// <summary>Gets the COM interface information to provide to a `System.Runtime.InteropServices.ComWrappers` instance to expose this type to COM.</summary>
  /// <param name="count">The number of COM interfaces this type implements.</param>
  /// <returns>The interface entry information for the interfaces the type implements.</returns>
  public ComInterfaceEntry* GetComInterfaceEntries(out int count);
}
