using System.Xml;

/// <summary>Specifies a set of features to support on the `System.Xml.XmlWriter` object created by the `erload:System.Xml.XmlWriter.Create` method.</summary>
public class XmlWriterSettings {

  /// <summary>Gets or sets a value that indicates whether asynchronous `System.Xml.XmlWriter` methods can be used on a particular `System.Xml.XmlWriter` instance.</summary>
  /// <returns>`true` if asynchronous methods can be used; otherwise, `false`.</returns>
  public bool Async { get; set; }

  /// <summary>Gets or sets a value that indicates whether the XML writer should check to ensure that all characters in the document conform to the "2.2 Characters" section of the W3C XML 1.0 Recommendation.</summary>
  /// <returns>`true` to do character checking; otherwise, `false`. The default is `true`.</returns>
  public bool CheckCharacters { get; set; }

  /// <summary>Gets or sets a value indicating whether the `System.Xml.XmlWriter` should also close the underlying stream or `System.IO.TextWriter` when the `System.Xml.XmlWriter.Close` method is called.</summary>
  /// <returns>`true` to also close the underlying stream or `System.IO.TextWriter`; otherwise, `false`. The default is `false`.</returns>
  public bool CloseOutput { get; set; }

  /// <summary>Gets or sets the level of conformance that the XML writer checks the XML output for.</summary>
  /// <returns>One of the enumeration values that specifies the level of conformance (document, fragment, or automatic detection). The default is `System.Xml.ConformanceLevel.Document`.</returns>
  public ConformanceLevel ConformanceLevel { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.XmlWriter` does not escape URI attributes.</summary>
  /// <returns>`true` if the `System.Xml.XmlWriter` does not escape URI attributes; otherwise, `false`. The default is `false`.</returns>
  public bool DoNotEscapeUriAttributes { get; set; }

  /// <summary>Gets or sets the type of text encoding to use.</summary>
  /// <returns>The text encoding to use. The default is `Encoding.UTF8`.</returns>
  public Encoding Encoding { get; set; }

  /// <summary>Gets or sets a value indicating whether to indent elements.</summary>
  /// <returns>`true` to write individual elements on new lines and indent; otherwise, `false`. The default is `false`.</returns>
  public bool Indent { get; set; }

  /// <summary>Gets or sets the character string to use when indenting. This setting is used when the `System.Xml.XmlWriterSettings.Indent` property is set to `true`.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value assigned to the `System.Xml.XmlWriterSettings.IndentChars` is `null`.</exception>
  /// <returns>The character string to use when indenting. This can be set to any string value. However, to ensure valid XML, you should specify only valid white space characters, such as space characters, tabs, carriage returns, or line feeds. The default is two spaces.</returns>
  public string IndentChars { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.XmlWriter` should remove duplicate namespace declarations when writing XML content. The default behavior is for the writer to output all namespace declarations that are present in the writer's namespace resolver.</summary>
  /// <returns>The `System.Xml.NamespaceHandling` enumeration used to specify whether to remove duplicate namespace declarations in the `System.Xml.XmlWriter`.</returns>
  public NamespaceHandling NamespaceHandling { get; set; }

  /// <summary>Gets or sets the character string to use for line breaks.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value assigned to the `System.Xml.XmlWriterSettings.NewLineChars` is `null`.</exception>
  /// <returns>The character string to use for line breaks. This can be set to any string value. However, to ensure valid XML, you should specify only valid white space characters, such as space characters, tabs, carriage returns, or line feeds. The default is `\r\n` (carriage return, new line) for non-Unix platforms, and `\n` (new line) for Unix platforms.</returns>
  public string NewLineChars { get; set; }

  /// <summary>Gets or sets a value indicating whether to normalize line breaks in the output.</summary>
  /// <returns>One of the `System.Xml.NewLineHandling` values. The default is `System.Xml.NewLineHandling.Replace`.</returns>
  public NewLineHandling NewLineHandling { get; set; }

  /// <summary>Gets or sets a value indicating whether to write attributes on a new line.</summary>
  /// <returns>`true` to write attributes on individual lines; otherwise, `false`. The default is `false`.</returns>
  public bool NewLineOnAttributes { get; set; }

  /// <summary>Gets or sets a value indicating whether to omit an XML declaration.</summary>
  /// <returns>`true` to omit the XML declaration; otherwise, `false`. The default is `false`, an XML declaration is written.</returns>
  public bool OmitXmlDeclaration { get; set; }

  /// <summary>Gets the method used to serialize the `System.Xml.XmlWriter` output.</summary>
  /// <returns>One of the `System.Xml.XmlOutputMethod` values. The default is `System.Xml.XmlOutputMethod.Xml`.</returns>
  public XmlOutputMethod OutputMethod { get; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.XmlWriter` will add closing tags to all unclosed element tags when the `System.Xml.XmlWriter.Close` method is called.</summary>
  /// <returns>`true` if all unclosed element tags will be closed out; otherwise, `false`. The default value is `true`.</returns>
  public bool WriteEndDocumentOnClose { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlWriterSettings` class.</summary>
  public XmlWriterSettings();

  /// <summary>Creates a copy of the `System.Xml.XmlWriterSettings` instance.</summary>
  /// <returns>The cloned `System.Xml.XmlWriterSettings` object.</returns>
  public XmlWriterSettings Clone();

  /// <summary>Resets the members of the settings class to their default values.</summary>
  public void Reset();
}
