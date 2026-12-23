using System.Windows.Markup;

/// <summary>Identifies the `System.Windows.Markup.ValueSerializer` class that a type or property should use when it is serialized.</summary>
public class ValueSerializerAttribute : Attribute {

  /// <summary>Gets the type of the `System.Windows.Markup.ValueSerializer` class reported by this attribute.</summary>
  /// <returns>The type of the `System.Windows.Markup.ValueSerializer`.</returns>
  public Type ValueSerializerType { get; }

  /// <summary>Gets the assembly qualified name of the `System.Windows.Markup.ValueSerializer` type for this type or property.</summary>
  /// <returns>The assembly qualified name of the type.</returns>
  public string ValueSerializerTypeName { get; }

  /// <summary>Initializes a new instance of the `System.Windows.Markup.ValueSerializerAttribute` class, using an assembly qualified type name string.</summary>
  /// <param name="valueSerializerTypeName">The assembly qualified type name string for the `System.Windows.Markup.ValueSerializer` class to use.</param>
  public ValueSerializerAttribute(string valueSerializerTypeName);

  /// <summary>Initializes a new instance of the `System.Windows.Markup.ValueSerializerAttribute` class, using the specified type.</summary>
  /// <param name="valueSerializerType">A type that represents the type of the `System.Windows.Markup.ValueSerializer` class.</param>
  public ValueSerializerAttribute(Type valueSerializerType);
}
