using System.Runtime.InteropServices;

/// <summary>Wraps objects the marshaler should marshal as a `VT_CY`.</summary>
public class CurrencyWrapper {

  /// <summary>Gets the wrapped object to be marshaled as type `VT_CY`.</summary>
  /// <returns>The wrapped object to be marshaled as type `VT_CY`.</returns>
  public decimal WrappedObject { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.CurrencyWrapper` class with the `Decimal` to be wrapped and marshaled as type `VT_CY`.</summary>
  /// <param name="obj">The `Decimal` to be wrapped and marshaled as `VT_CY`.</param>
  public CurrencyWrapper(decimal obj);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.CurrencyWrapper` class with the object containing the `Decimal` to be wrapped and marshaled as type `VT_CY`.</summary>
  /// <param name="obj">The object containing the `Decimal` to be wrapped and marshaled as `VT_CY`.</param>
  /// <exception cref="T:System.ArgumentException">The `obj` parameter is not a `System.Decimal` type.</exception>
  public CurrencyWrapper(object obj);
}
