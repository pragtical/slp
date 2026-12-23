using System.Runtime.InteropServices.Marshalling;

/// <summary>A type that represents an OLE VARIANT in managed code.</summary>
public struct ComVariant {

  /// <summary>A `System.Runtime.InteropServices.Marshalling.ComVariant` instance that represents a `null` value with `System.Runtime.InteropServices.VarEnum.VT_NULL` type.</summary>
  public static ComVariant Null { get; }

  /// <summary>The type of the data stored in this `System.Runtime.InteropServices.Marshalling.ComVariant`.</summary>
  public VarEnum VarType { get; }

  /// <summary>Release resources owned by this `System.Runtime.InteropServices.Marshalling.ComVariant` instance.</summary>
  public void Dispose();

  /// <summary>Create an `System.Runtime.InteropServices.Marshalling.ComVariant` instance from the specified value.</summary>
  /// <param name="value">The value to wrap in an `System.Runtime.InteropServices.Marshalling.ComVariant`.</param>
  /// <exception cref="T:System.ArgumentException">When `T` does not directly correspond to a `System.Runtime.InteropServices.VarEnum` variant type.</exception>
  /// <returns>An `System.Runtime.InteropServices.Marshalling.ComVariant` that contains the provided value.</returns>
  public static ComVariant Create<T>(T value);

  /// <summary>Create a `System.Runtime.InteropServices.Marshalling.ComVariant` with the given type and provided value.</summary>
  /// <param name="vt">The type of the variant</param>
  /// <param name="rawValue">The raw value to store in the variant without any processing</param>
  /// <exception cref="T:System.ArgumentException">When the provided `vt` corresponds to a variant type that is not supported in VARIANTs or is `System.Runtime.InteropServices.VarEnum.VT_DECIMAL`</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">When the provided `vt` specifies the `System.Runtime.InteropServices.VarEnum.VT_ARRAY` flag for SAFEARRAYs.</exception>
  /// <returns>A variant that contains the provided value.</returns>
  public static ComVariant CreateRaw<T>(VarEnum vt, T rawValue);

  /// <summary>Create a managed value based on the value in the `System.Runtime.InteropServices.Marshalling.ComVariant` instance.</summary>
  /// <exception cref="T:System.ArgumentException">When `T` does not match the `System.Runtime.InteropServices.Marshalling.ComVariant.VarType` of the `System.Runtime.InteropServices.Marshalling.ComVariant`.</exception>
  /// <returns>The managed value contained in this variant.</returns>
  public T As<T>();

  /// <summary>Get a reference to the storage location within this `System.Runtime.InteropServices.Marshalling.ComVariant` instance.</summary>
  /// <exception cref="T:System.ArgumentException">`T` is `System.Decimal` or larger than the storage space in an `System.Runtime.InteropServices.Marshalling.ComVariant`.</exception>
  /// <returns>A reference to the storage location within this `System.Runtime.InteropServices.Marshalling.ComVariant`.</returns>
  public T GetRawDataRef<T>();
}
