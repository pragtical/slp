using System.Runtime.InteropServices;

/// <summary>Wraps objects the marshaler should marshal as a `VT_DISPATCH`.</summary>
public class DispatchWrapper {

  /// <summary>Gets the object wrapped by the `System.Runtime.InteropServices.DispatchWrapper`.</summary>
  /// <returns>The object wrapped by the `System.Runtime.InteropServices.DispatchWrapper`.</returns>
  public object WrappedObject { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.DispatchWrapper` class with the object being wrapped.</summary>
  /// <param name="obj">The object to be wrapped and converted to `System.Runtime.InteropServices.VarEnum.VT_DISPATCH`.</param>
  /// <exception cref="T:System.ArgumentException">`obj` is not a class or an array. -or- `obj` does not support `IDispatch`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `obj` parameter was marked with a `System.Runtime.InteropServices.ComVisibleAttribute` attribute that was passed a value of `false`. -or- The `obj` parameter inherits from a type marked with a `System.Runtime.InteropServices.ComVisibleAttribute` attribute that was passed a value of `false`.</exception>
  public DispatchWrapper(object obj);
}
