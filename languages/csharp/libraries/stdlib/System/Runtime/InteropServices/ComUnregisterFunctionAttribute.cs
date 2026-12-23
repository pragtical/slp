using System.Runtime.InteropServices;

/// <summary>Specifies the method to call when you unregister an assembly for use from COM; this allows for the execution of user-written code during the unregistration process.</summary>
public class ComUnregisterFunctionAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComUnregisterFunctionAttribute` class.</summary>
  public ComUnregisterFunctionAttribute();
}
