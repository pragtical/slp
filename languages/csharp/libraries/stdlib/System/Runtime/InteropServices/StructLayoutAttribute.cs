using System.Runtime.InteropServices;

/// <summary>Lets you control the physical layout of the data fields of a class or structure in memory.</summary>
public class StructLayoutAttribute : Attribute {

  /// <summary>Indicates whether string data fields within the class should be marshaled as `LPWSTR` or `LPSTR` by default.</summary>
  public CharSet CharSet;

  /// <summary>Controls the alignment of data fields of a class or structure in memory.</summary>
  public int Pack;

  /// <summary>Indicates the absolute size of the class or structure.</summary>
  public int Size;

  /// <summary>Gets the `System.Runtime.InteropServices.LayoutKind` value that specifies how the class or structure is arranged.</summary>
  /// <returns>One of the enumeration values that specifies how the class or structure is arranged.</returns>
  public LayoutKind Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.StructLayoutAttribute` class with the specified `System.Runtime.InteropServices.LayoutKind` enumeration member.</summary>
  /// <param name="layoutKind">A 16-bit integer that represents one of the `System.Runtime.InteropServices.LayoutKind` values that specifies how the class or structure should be arranged.</param>
  public StructLayoutAttribute(short layoutKind);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.StructLayoutAttribute` class with the specified `System.Runtime.InteropServices.LayoutKind` enumeration member.</summary>
  /// <param name="layoutKind">One of the enumeration values that specifies how the class or structure should be arranged.</param>
  public StructLayoutAttribute(LayoutKind layoutKind);
}
