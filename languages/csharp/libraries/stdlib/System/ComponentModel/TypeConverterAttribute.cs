using System.ComponentModel;

/// <summary>Specifies what type to use as a converter for the object this attribute is bound to.</summary>
public class TypeConverterAttribute : Attribute {

  /// <summary>Specifies the type to use as a converter for the object this attribute is bound to.</summary>
  public static TypeConverterAttribute Default;

  /// <summary>Gets the fully qualified type name of the `System.Type` to use as a converter for the object this attribute is bound to.</summary>
  /// <returns>The fully qualified type name of the `System.Type` to use as a converter for the object this attribute is bound to, or an empty string ("") if none exists. The default value is an empty string ("").</returns>
  public string ConverterTypeName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeConverterAttribute` class with the default type converter, which is an empty string ("").</summary>
  public TypeConverterAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeConverterAttribute` class, using the specified type name as the data converter for the object this attribute is bound to.</summary>
  /// <param name="typeName">The fully qualified name of the class to use for data conversion for the object this attribute is bound to.</param>
  public TypeConverterAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeConverterAttribute` class, using the specified type as the data converter for the object this attribute is bound to.</summary>
  /// <param name="type">A `System.Type` that represents the type of the converter class to use for data conversion for the object this attribute is bound to.</param>
  public TypeConverterAttribute(Type type);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.TypeConverterAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current `System.ComponentModel.TypeConverterAttribute`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.TypeConverterAttribute`.</returns>
  public int GetHashCode();
}
