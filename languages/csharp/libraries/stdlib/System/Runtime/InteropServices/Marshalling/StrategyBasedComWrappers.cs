using System.Runtime.InteropServices.Marshalling;

/// <summary>A `System.Runtime.InteropServices.ComWrappers`-based type that uses customizable strategy objects to implement COM object wrappers and managed object wrappers exposed to COM.</summary>
public class StrategyBasedComWrappers : ComWrappers {

  /// <summary>Gets the default strategy to discover interface details about COM interfaces.</summary>
  public static IIUnknownInterfaceDetailsStrategy DefaultIUnknownInterfaceDetailsStrategy { get; }

  /// <summary>Gets the default strategy to use for calling `IUnknown` methods.</summary>
  public static IIUnknownStrategy DefaultIUnknownStrategy { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComWrappers` class.</summary>
  public StrategyBasedComWrappers();
}
