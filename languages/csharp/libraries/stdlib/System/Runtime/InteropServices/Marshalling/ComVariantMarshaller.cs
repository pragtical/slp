using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshals an `System.Object` to an `System.Runtime.InteropServices.Marshalling.ComVariant`.</summary>
public class ComVariantMarshaller {

  /// <summary>Converts a managed object to an unmanaged `System.Runtime.InteropServices.Marshalling.ComVariant`.</summary>
  /// <param name="managed">The managed object.</param>
  /// <exception cref="T:System.ArgumentException">The type of `managed` is not supported.</exception>
  /// <returns>A `System.Runtime.InteropServices.Marshalling.ComVariant` that represents the provided managed object.</returns>
  public static ComVariant ConvertToUnmanaged(object managed);

  /// <summary>Converts an unmanaged `System.Runtime.InteropServices.Marshalling.ComVariant` to a managed object.</summary>
  /// <param name="unmanaged">The unmanaged variant.</param>
  /// <exception cref="T:System.ArgumentException">The type of data stored in `unmanaged` is not supported.</exception>
  /// <returns>A managed object that represents the same value as `unmanaged`.</returns>
  public static object ConvertToManaged(ComVariant unmanaged);

  /// <summary>Disposes the unmanaged `System.Runtime.InteropServices.Marshalling.ComVariant`.</summary>
  /// <param name="unmanaged">The object to dispose.</param>
  public static void Free(ComVariant unmanaged);

  /// <summary>Marshals a `System.Object` to an `System.Runtime.InteropServices.Marshalling.ComVariant`, propagating the value of the `System.Object` back to the variant's existing data storage if the variant has `System.Runtime.InteropServices.VarEnum.VT_BYREF` type.</summary>
  public struct RefPropagate {

    /// <summary>Initializes the marshaller with an unmanaged variant.</summary>
    /// <param name="unmanaged">The unmanaged value</param>
    public void FromUnmanaged(ComVariant unmanaged);

    /// <summary>Initializes the marshaller with a managed object.</summary>
    /// <param name="managed">The managed object.</param>
    public void FromManaged(object managed);

    /// <summary>Create an unmanaged `System.Runtime.InteropServices.Marshalling.ComVariant` based on the provided managed and unmanaged values.</summary>
    /// <exception cref="T:System.ArgumentException">When the managed value must be propagated back to the unmanaged variant, but the managed value type cannot be converted to the variant's type.</exception>
    /// <returns>An `System.Runtime.InteropServices.Marshalling.ComVariant` instance representing the marshaller's current state.</returns>
    public ComVariant ToUnmanaged();

    /// <summary>Create the managed value based on the provided unmanaged value.</summary>
    /// <returns>The managed value corresponding to the VARIANT.</returns>
    public object ToManaged();

    /// <summary>Free all resources owned by the marshaller.</summary>
    public void Free();
  }
}
