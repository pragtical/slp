using System.Runtime.InteropServices;

/// <summary>Specifies a default interface to expose to COM. This class cannot be inherited.</summary>
public class ComDefaultInterfaceAttribute : Attribute {

  /// <summary>Gets the `System.Type` object that specifies the default interface to expose to COM.</summary>
  /// <returns>The `System.Type` object that specifies the default interface to expose to COM.</returns>
  public Type Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComDefaultInterfaceAttribute` class with the specified `System.Type` object as the default interface exposed to COM.</summary>
  /// <param name="defaultInterface">A `System.Type` value indicating the default interface to expose to COM.</param>
  public ComDefaultInterfaceAttribute(Type defaultInterface);
}
