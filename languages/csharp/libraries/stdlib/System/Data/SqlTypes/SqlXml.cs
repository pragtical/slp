using System.Data.SqlTypes;

/// <summary>Represents XML data stored in or retrieved from a server.</summary>
public class SqlXml {

  /// <summary>Indicates whether this instance represents a null `System.Data.SqlTypes.SqlXml` value.</summary>
  /// <returns>`true` if `Value` is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Represents a null instance of the `System.Data.SqlTypes.SqlXml` type.</summary>
  /// <returns>A null instance of the `System.Data.SqlTypes.SqlXml` type.</returns>
  public static SqlXml Null { get; }

  /// <summary>Gets the string representation of the XML content of this `System.Data.SqlTypes.SqlXml` instance.</summary>
  /// <returns>The string representation of the XML content.</returns>
  public string Value { get; }

  /// <summary>Creates a new `System.Data.SqlTypes.SqlXml` instance.</summary>
  public SqlXml();

  /// <summary>Creates a new `System.Data.SqlTypes.SqlXml` instance, supplying the XML value from the supplied `System.IO.Stream`-derived instance.</summary>
  /// <param name="value">A `System.IO.Stream`-derived instance (such as `System.IO.FileStream`) from which to load the `System.Data.SqlTypes.SqlXml` instance's Xml content.</param>
  public SqlXml(Stream value);

  /// <summary>Creates a new `System.Data.SqlTypes.SqlXml` instance and associates it with the content of the supplied `System.Xml.XmlReader`.</summary>
  /// <param name="value">An `System.Xml.XmlReader`-derived class instance to be used as the value of the new `System.Data.SqlTypes.SqlXml` instance.</param>
  public SqlXml(XmlReader value);

  /// <summary>Gets the value of the XML content of this `System.Data.SqlTypes.SqlXml` as a `System.Xml.XmlReader`.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">Attempt was made to access this property on a null instance of `System.Data.SqlTypes.SqlXml`.</exception>
  /// <returns>A `System.Xml.XmlReader`-derived instance that contains the XML content. The actual type may vary (for example, the return value might be `System.Xml.XmlTextReader`) depending on how the information is represented internally, on the server.</returns>
  public XmlReader CreateReader();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A string that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);
}
