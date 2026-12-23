using System.Xml.Schema;

/// <summary>The `System.Xml.Schema.XmlSchemaDatatype` class is an abstract class for mapping XML Schema definition language (XSD) types to Common Language Runtime (CLR) types.</summary>
public class XmlSchemaDatatype {

  /// <summary>When overridden in a derived class, gets the type for the `string` as specified in the World Wide Web Consortium (W3C) XML 1.0 specification.</summary>
  /// <returns>An `System.Xml.XmlTokenizedType` value for the `string`.</returns>
  public XmlTokenizedType TokenizedType { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlTypeCode` value for the simple type.</summary>
  /// <returns>The `System.Xml.Schema.XmlTypeCode` value for the simple type.</returns>
  public XmlTypeCode TypeCode { get; }

  /// <summary>When overridden in a derived class, gets the Common Language Runtime (CLR) type of the item.</summary>
  /// <returns>The Common Language Runtime (CLR) type of the item.</returns>
  public Type ValueType { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaDatatypeVariety` value for the simple type.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaDatatypeVariety` value for the simple type.</returns>
  public XmlSchemaDatatypeVariety Variety { get; }

  /// <summary>Converts the value specified, whose type is one of the valid Common Language Runtime (CLR) representations of the XML schema type represented by the `System.Xml.Schema.XmlSchemaDatatype`, to the CLR type specified.</summary>
  /// <param name="value">The input value to convert to the specified type.</param>
  /// <param name="targetType">The target type to convert the input value to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Object` or `System.Type` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type represented by the `System.Xml.Schema.XmlSchemaDatatype` does not support a conversion from type of the value specified to the type specified.</exception>
  /// <returns>The converted input value.</returns>
  public object ChangeType(object value, Type targetType);

  /// <summary>Converts the value specified, whose type is one of the valid Common Language Runtime (CLR) representations of the XML schema type represented by the `System.Xml.Schema.XmlSchemaDatatype`, to the CLR type specified using the `System.Xml.IXmlNamespaceResolver` if the `System.Xml.Schema.XmlSchemaDatatype` represents the xs:QName type or a type derived from it.</summary>
  /// <param name="value">The input value to convert to the specified type.</param>
  /// <param name="targetType">The target type to convert the input value to.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` used for resolving namespace prefixes. This is only of use if the `System.Xml.Schema.XmlSchemaDatatype` represents the xs:QName type or a type derived from it.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Object` or `System.Type` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type represented by the `System.Xml.Schema.XmlSchemaDatatype` does not support a conversion from type of the value specified to the type specified.</exception>
  /// <returns>The converted input value.</returns>
  public object ChangeType(object value, Type targetType, IXmlNamespaceResolver namespaceResolver);

  /// <summary>The `System.Xml.Schema.XmlSchemaDatatype.IsDerivedFrom(System.Xml.Schema.XmlSchemaDatatype)` method always returns `false`.</summary>
  /// <param name="datatype">The `System.Xml.Schema.XmlSchemaDatatype`.</param>
  /// <returns>Always returns `false`.</returns>
  public bool IsDerivedFrom(XmlSchemaDatatype datatype);

  /// <summary>When overridden in a derived class, validates the `string` specified against a built-in or user-defined simple type.</summary>
  /// <param name="s">The `string` to validate against the simple type.</param>
  /// <param name="nameTable">The `System.Xml.XmlNameTable` to use for atomization while parsing the `string` if this `System.Xml.Schema.XmlSchemaDatatype` object represents the xs:NCName type.</param>
  /// <param name="nsmgr">The `System.Xml.IXmlNamespaceResolver` object to use while parsing the `string` if this `System.Xml.Schema.XmlSchemaDatatype` object represents the xs:QName type.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The input value is not a valid instance of this W3C XML Schema type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value to parse cannot be `null`.</exception>
  /// <returns>An `System.Object` that can be cast safely to the type returned by the `System.Xml.Schema.XmlSchemaDatatype.ValueType` property.</returns>
  public object ParseValue(string s, XmlNameTable nameTable, IXmlNamespaceResolver nsmgr);
}
