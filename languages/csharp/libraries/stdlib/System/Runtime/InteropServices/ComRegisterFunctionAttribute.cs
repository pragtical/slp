using System.Runtime.InteropServices;

/// <summary>Specifies the method to call when you register an assembly for use from COM; this enables the execution of user-written code during the registration process.</summary>
public class ComRegisterFunctionAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComRegisterFunctionAttribute` class.</summary>
  public ComRegisterFunctionAttribute();
}
