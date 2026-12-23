using System.Runtime.CompilerServices;

/// <summary>Indicates that the default value for the attributed field or parameter is an instance of `System.Runtime.InteropServices.UnknownWrapper`, where the `System.Runtime.InteropServices.UnknownWrapper.WrappedObject` is `null`. This class cannot be inherited.</summary>
public class IUnknownConstantAttribute : CustomConstantAttribute {

  /// <summary>Gets the `IUnknown` constant stored in this attribute.</summary>
  /// <returns>The `IUnknown` constant stored in this attribute. Only `null` is allowed for an `IUnknown` constant value.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.IUnknownConstantAttribute` class.</summary>
  public IUnknownConstantAttribute();
}
