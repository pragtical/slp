using System.Xml;

/// <summary>Specifies a set of features to support on the `System.Xml.XmlReader` object created by the `erload:System.Xml.XmlReader.Create` method.</summary>
public class XmlReaderSettings {

  /// <summary>Gets or sets whether asynchronous `System.Xml.XmlReader` methods can be used on a particular `System.Xml.XmlReader` instance.</summary>
  /// <returns>`true` if asynchronous methods can be used; otherwise, `false`.</returns>
  public bool Async { get; set; }

  /// <summary>Gets or sets a value indicating whether to do character checking.</summary>
  /// <returns>`true` to do character checking; otherwise `false`. The default is `true`.</returns>
  public bool CheckCharacters { get; set; }

  /// <summary>Gets or sets a value indicating whether the underlying stream or `System.IO.TextReader` should be closed when the reader is closed.</summary>
  /// <returns>`true` to close the underlying stream or `System.IO.TextReader` when the reader is closed; otherwise `false`. The default is `false`.</returns>
  public bool CloseInput { get; set; }

  /// <summary>Gets or sets the level of conformance with which the `System.Xml.XmlReader` will comply.</summary>
  /// <returns>One of the enumeration values that specifies the level of conformance that the XML reader will enforce. The default is `System.Xml.ConformanceLevel.Document`.</returns>
  public ConformanceLevel ConformanceLevel { get; set; }

  /// <summary>Gets or sets a value that determines the processing of DTDs.</summary>
  /// <returns>One of the enumeration values that determines the processing of DTDs. The default is `System.Xml.DtdProcessing.Prohibit`.</returns>
  public DtdProcessing DtdProcessing { get; set; }

  /// <summary>Gets or sets a value indicating whether to ignore comments.</summary>
  /// <returns>`true` to ignore comments; otherwise `false`. The default is `false`.</returns>
  public bool IgnoreComments { get; set; }

  /// <summary>Gets or sets a value indicating whether to ignore processing instructions.</summary>
  /// <returns>`true` to ignore processing instructions; otherwise `false`. The default is `false`.</returns>
  public bool IgnoreProcessingInstructions { get; set; }

  /// <summary>Gets or sets a value indicating whether to ignore insignificant white space.</summary>
  /// <returns>`true` to ignore white space; otherwise `false`. The default is `false`.</returns>
  public bool IgnoreWhitespace { get; set; }

  /// <summary>Gets or sets line number offset of the `System.Xml.XmlReader` object.</summary>
  /// <returns>The line number offset. The default is 0.</returns>
  public int LineNumberOffset { get; set; }

  /// <summary>Gets or sets line position offset of the `System.Xml.XmlReader` object.</summary>
  /// <returns>The line position offset. The default is 0.</returns>
  public int LinePositionOffset { get; set; }

  /// <summary>Gets or sets a value indicating the maximum allowable number of characters in a document that result from expanding entities.</summary>
  /// <returns>The maximum allowable number of characters from expanded entities. The default is 0.</returns>
  public long MaxCharactersFromEntities { get; set; }

  /// <summary>Gets or sets a value indicating the maximum allowable number of characters in an XML document. A zero (0) value means no limits on the size of the XML document. A non-zero value specifies the maximum size, in characters.</summary>
  /// <returns>The maximum allowable number of characters in an XML document. The default is 0.</returns>
  public long MaxCharactersInDocument { get; set; }

  /// <summary>Gets or sets the `System.Xml.XmlNameTable` used for atomized string comparisons.</summary>
  /// <returns>The `System.Xml.XmlNameTable` that stores all the atomized strings used by all `System.Xml.XmlReader` instances created using this `System.Xml.XmlReaderSettings` object. The default is `null`. The created `System.Xml.XmlReader` instance will use a new empty `System.Xml.NameTable` if this value is `null`.</returns>
  public XmlNameTable NameTable { get; set; }

  /// <summary>Gets or sets a value indicating whether to prohibit document type definition (DTD) processing. This property is obsolete. Use `System.Xml.XmlTextReader.DtdProcessing` instead.</summary>
  /// <returns>`true` to prohibit DTD processing; otherwise `false`. The default is `true`.</returns>
  public bool ProhibitDtd { get; set; }

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaSet` to use when performing schema validation.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaSet` to use when performing schema validation. The default is an empty `System.Xml.Schema.XmlSchemaSet` object.</returns>
  public XmlSchemaSet Schemas { get; set; }

  /// <summary>Gets or sets a value indicating the schema validation settings. This setting applies to `System.Xml.XmlReader` objects that validate schemas (`System.Xml.XmlReaderSettings.ValidationType` property set to `ValidationType.Schema`).</summary>
  /// <returns>A bitwise combination of enumeration values that specify validation options. `System.Xml.Schema.XmlSchemaValidationFlags.ProcessIdentityConstraints` and `System.Xml.Schema.XmlSchemaValidationFlags.AllowXmlAttributes` are enabled by default. `System.Xml.Schema.XmlSchemaValidationFlags.ProcessInlineSchema`, `System.Xml.Schema.XmlSchemaValidationFlags.ProcessSchemaLocation`, and `System.Xml.Schema.XmlSchemaValidationFlags.ReportValidationWarnings` are disabled by default.</returns>
  public XmlSchemaValidationFlags ValidationFlags { get; set; }

  /// <summary>Gets or sets a value indicating whether the `System.Xml.XmlReader` will perform validation or type assignment when reading.</summary>
  /// <returns>One of the `System.Xml.ValidationType` values that indicates whether XmlReader will perform validation or type assignment when reading. The default is `ValidationType.None`.</returns>
  public ValidationType ValidationType { get; set; }

  /// <summary>Sets the `System.Xml.XmlResolver` used to access external documents.</summary>
  /// <returns>An `System.Xml.XmlResolver` used to access external documents. If set to `null`, an `System.Xml.XmlException` is thrown when the `System.Xml.XmlReader` tries to access an external resource. The default is a new `System.Xml.XmlUrlResolver` with no credentials. Starting with the .NET Framework 4.5.2, this setting has a default value of `null`.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Occurs when the reader encounters validation errors.</summary>
  public event ValidationEventHandler ValidationEventHandler;

  /// <summary>Initializes a new instance of the `System.Xml.XmlReaderSettings` class.</summary>
  public XmlReaderSettings();

  /// <summary>Creates a copy of the `System.Xml.XmlReaderSettings` instance.</summary>
  /// <returns>The cloned `System.Xml.XmlReaderSettings` object.</returns>
  public XmlReaderSettings Clone();

  /// <summary>Resets the members of the settings class to their default values.</summary>
  public void Reset();
}
