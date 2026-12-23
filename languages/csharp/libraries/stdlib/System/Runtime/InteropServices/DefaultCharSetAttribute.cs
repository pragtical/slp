using System.Runtime.InteropServices;

/// <summary>Specifies the value of the `System.Runtime.InteropServices.CharSet` enumeration. This class cannot be inherited.</summary>
public class DefaultCharSetAttribute : Attribute {

  /// <summary>Gets the default value of `System.Runtime.InteropServices.CharSet` for any call to `System.Runtime.InteropServices.DllImportAttribute`.</summary>
  /// <returns>The default value of `System.Runtime.InteropServices.CharSet` for any call to `System.Runtime.InteropServices.DllImportAttribute`.</returns>
  public CharSet CharSet { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.DefaultCharSetAttribute` class with the specified `System.Runtime.InteropServices.CharSet` value.</summary>
  /// <param name="charSet">One of the `System.Runtime.InteropServices.CharSet` values.</param>
  public DefaultCharSetAttribute(CharSet charSet);
}
