using System.Xml.Schema;

/// <summary>Represents the typed value of a validated XML element or attribute. The `System.Xml.Schema.XmlAtomicValue` class cannot be inherited.</summary>
public class XmlAtomicValue : XPathItem {

  /// <summary>Gets a value indicating whether the validated XML element or attribute is an XPath node or an atomic value.</summary>
  /// <returns>`true` if the validated XML element or attribute is an XPath node; `false` if the validated XML element or attribute is an atomic value.</returns>
  public bool IsNode { get; }

  /// <summary>Gets the current validated XML element or attribute as a boxed object of the most appropriate .NET type according to its schema type.</summary>
  /// <returns>The current validated XML element or attribute as a boxed object of the most appropriate .NET type.</returns>
  public object TypedValue { get; }

  /// <summary>Gets the `string` value of the validated XML element or attribute.</summary>
  /// <returns>The `string` value of the validated XML element or attribute.</returns>
  public string Value { get; }

  /// <summary>Gets the validated XML element or attribute's value as a `System.Boolean`.</summary>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the `System.Boolean` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Boolean` is not valid.</exception>
  /// <returns>The validated XML element or attribute's value as a `System.Boolean`.</returns>
  public bool ValueAsBoolean { get; }

  /// <summary>Gets the validated XML element or attribute's value as a `System.DateTime`.</summary>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the `System.DateTime` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.DateTime` is not valid.</exception>
  /// <returns>The validated XML element or attribute's value as a `System.DateTime`.</returns>
  public DateTime ValueAsDateTime { get; }

  /// <summary>Gets the validated XML element or attribute's value as a `System.Double`.</summary>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the `System.Double` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Double` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The validated XML element or attribute's value as a `System.Double`.</returns>
  public double ValueAsDouble { get; }

  /// <summary>Gets the validated XML element or attribute's value as an `System.Int32`.</summary>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the `System.Int32` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int32` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The validated XML element or attribute's value as an `System.Int32`.</returns>
  public int ValueAsInt { get; }

  /// <summary>Gets the validated XML element or attribute's value as an `System.Int64`.</summary>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the `System.Int64` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int64` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The validated XML element or attribute's value as an `System.Int64`.</returns>
  public long ValueAsLong { get; }

  /// <summary>Gets the .NET type of the validated XML element or attribute.</summary>
  /// <returns>The .NET type of the validated XML element or attribute. The default value is `System.String`.</returns>
  public Type ValueType { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaType` for the validated XML element or attribute.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaType` for the validated XML element or attribute.</returns>
  public XmlSchemaType XmlType { get; }

  /// <summary>Returns a copy of this `System.Xml.Schema.XmlAtomicValue` object.</summary>
  /// <returns>An `System.Xml.Schema.XmlAtomicValue` object copy of this `System.Xml.Schema.XmlAtomicValue` object.</returns>
  public XmlAtomicValue Clone();

  /// <summary>Gets the `string` value of the validated XML element or attribute.</summary>
  /// <returns>The `string` value of the validated XML element or attribute.</returns>
  public string ToString();

  /// <summary>Returns the validated XML element or attribute's value as the type specified using the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes.</summary>
  /// <param name="type">The type to return the validated XML element or attribute's value as.</param>
  /// <param name="nsResolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes.</param>
  /// <exception cref="T:System.FormatException">The validated XML element or attribute's value is not in the correct format for the target type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The value of the validated XML element or attribute as the type requested.</returns>
  public object ValueAs(Type type, IXmlNamespaceResolver nsResolver);
}
