using System.Runtime.InteropServices;

/// <summary>Marshals data of type `VT_VARIANT | VT_BYREF` from managed to unmanaged code. This class cannot be inherited.</summary>
public class VariantWrapper {

  /// <summary>Gets the object wrapped by the `System.Runtime.InteropServices.VariantWrapper` object.</summary>
  /// <returns>The object wrapped by the `System.Runtime.InteropServices.VariantWrapper` object.</returns>
  public object WrappedObject { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.VariantWrapper` class for the specified `System.Object` parameter.</summary>
  /// <param name="obj">The object to marshal.</param>
  public VariantWrapper(object obj);
}
