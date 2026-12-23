using System.Runtime.CompilerServices;

/// <summary>Specifies the details of how a method is implemented. This class cannot be inherited.</summary>
public class MethodImplAttribute : Attribute {

  /// <summary>A `System.Runtime.CompilerServices.MethodCodeType` value indicating what kind of implementation is provided for this method.</summary>
  public MethodCodeType MethodCodeType;

  /// <summary>Gets the `System.Runtime.CompilerServices.MethodImplOptions` value describing the attributed method.</summary>
  /// <returns>The `System.Runtime.CompilerServices.MethodImplOptions` value describing the attributed method.</returns>
  public MethodImplOptions Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.MethodImplAttribute` class.</summary>
  public MethodImplAttribute();

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.MethodImplAttribute` class with the specified `System.Runtime.CompilerServices.MethodImplOptions` value.</summary>
  /// <param name="value">A bitmask representing the desired `System.Runtime.CompilerServices.MethodImplOptions` value, which specifies properties of the attributed method.</param>
  public MethodImplAttribute(short value);

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.MethodImplAttribute` class with the specified `System.Runtime.CompilerServices.MethodImplOptions` value.</summary>
  /// <param name="methodImplOptions">A `System.Runtime.CompilerServices.MethodImplOptions` value specifying properties of the attributed method.</param>
  public MethodImplAttribute(MethodImplOptions methodImplOptions);
}
