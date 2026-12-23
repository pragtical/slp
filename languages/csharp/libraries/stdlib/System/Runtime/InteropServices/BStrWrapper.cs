using System.Runtime.InteropServices;

/// <summary>Marshals data of type `VT_BSTR` from managed to unmanaged code. This class cannot be inherited.</summary>
public class BStrWrapper {

  /// <summary>Gets the wrapped `System.String` object to marshal as type `VT_BSTR`.</summary>
  /// <returns>The object that is wrapped by `System.Runtime.InteropServices.BStrWrapper`.</returns>
  public string WrappedObject { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.BStrWrapper` class with the specified `System.Object` object.</summary>
  /// <param name="value">The object to wrap and marshal as `VT_BSTR`.</param>
  public BStrWrapper(object value);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.BStrWrapper` class with the specified `System.String` object.</summary>
  /// <param name="value">The object to wrap and marshal as `VT_BSTR`.</param>
  public BStrWrapper(string value);
}
