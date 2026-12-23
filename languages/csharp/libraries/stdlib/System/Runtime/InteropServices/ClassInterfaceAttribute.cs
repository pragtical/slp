using System.Runtime.InteropServices;

/// <summary>Indicates the type of class interface to be generated for a class exposed to COM, if an interface is generated at all.</summary>
public class ClassInterfaceAttribute : Attribute {

  /// <summary>Gets the `System.Runtime.InteropServices.ClassInterfaceType` value that describes which type of interface should be generated for the class.</summary>
  /// <returns>The `System.Runtime.InteropServices.ClassInterfaceType` value that describes which type of interface should be generated for the class.</returns>
  public ClassInterfaceType Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ClassInterfaceAttribute` class with the specified `System.Runtime.InteropServices.ClassInterfaceType` enumeration value.</summary>
  /// <param name="classInterfaceType">Describes the type of interface that is generated for a class.</param>
  public ClassInterfaceAttribute(short classInterfaceType);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ClassInterfaceAttribute` class with the specified `System.Runtime.InteropServices.ClassInterfaceType` enumeration member.</summary>
  /// <param name="classInterfaceType">One of the `System.Runtime.InteropServices.ClassInterfaceType` values that describes the type of interface that is generated for a class.</param>
  public ClassInterfaceAttribute(ClassInterfaceType classInterfaceType);
}
