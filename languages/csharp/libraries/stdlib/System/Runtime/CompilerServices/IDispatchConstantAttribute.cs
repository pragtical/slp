using System.Runtime.CompilerServices;

/// <summary>Indicates that the default value for the attributed field or parameter is an instance of `System.Runtime.InteropServices.DispatchWrapper`, where the `System.Runtime.InteropServices.DispatchWrapper.WrappedObject` is `null`.</summary>
public class IDispatchConstantAttribute : CustomConstantAttribute {

  /// <summary>Gets the `IDispatch` constant stored in this attribute.</summary>
  /// <returns>The `IDispatch` constant stored in this attribute. Only `null` is allowed for an `IDispatch` constant value.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.IDispatchConstantAttribute` class.</summary>
  public IDispatchConstantAttribute();
}
