using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines a strategy for acquiring interface details.</summary>
public interface IIUnknownInterfaceDetailsStrategy {

  /// <summary>Gets details about the specified type that are exposed to COM.</summary>
  /// <param name="type">The runtime type handle.</param>
  /// <returns>Details about the specified type, if it's known.</returns>
  public IComExposedDetails GetComExposedTypeDetails(RuntimeTypeHandle type);

  /// <summary>Gets the IUnknown details for the specified type.</summary>
  /// <param name="type">The runtime type handle.</param>
  /// <returns>Details about the specified type, if it's known.</returns>
  public IIUnknownDerivedDetails GetIUnknownDerivedDetails(RuntimeTypeHandle type);
}
