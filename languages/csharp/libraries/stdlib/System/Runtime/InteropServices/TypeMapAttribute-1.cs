using System.Runtime.InteropServices;

/// <summary>Represents an attribute that defines type mapping between a string and a type.</summary>
public class TypeMapAttribute<TTypeMapGroup> : Attribute {

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.TypeMapAttribute`.</summary>
  /// <param name="value">The string representation of kthe key.</param>
  /// <param name="target">The type value.</param>
  public TypeMapAttribute(string value, Type target);

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.TypeMapAttribute`.</summary>
  /// <param name="value">The string representation of key.</param>
  /// <param name="target">The type value.</param>
  /// <param name="trimTarget">The type used by the trimmer to determine type map inclusion.</param>
  public TypeMapAttribute(string value, Type target, Type trimTarget);
}
