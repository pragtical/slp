using System.Xml.Schema;

/// <summary>Infers an XML Schema Definition Language (XSD) schema from an XML document. The `System.Xml.Schema.XmlSchemaInference` class cannot be inherited.</summary>
public class XmlSchemaInference {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaInference.InferenceOption` value that affects schema occurrence declarations inferred from the XML document.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaInference.InferenceOption` object.</returns>
  public InferenceOption Occurrence { get; set; }

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaInference.InferenceOption` value that affects types inferred from the XML document.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaInference.InferenceOption` object.</returns>
  public InferenceOption TypeInference { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInference` class.</summary>
  public XmlSchemaInference();

  /// <summary>Infers an XML Schema Definition Language (XSD) schema from the XML document contained in the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="instanceDocument">An `System.Xml.XmlReader` object containing the XML document to infer a schema from.</param>
  /// <exception cref="T:System.Xml.XmlException">The XML document is not well-formed.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaInferenceException">The `System.Xml.XmlReader` object is not positioned on the root node or on an element. An error occurs during the schema inference process.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchemaSet` object containing the inferred schemas.</returns>
  public XmlSchemaSet InferSchema(XmlReader instanceDocument);

  /// <summary>Infers an XML Schema Definition Language (XSD) schema from the XML document contained in the `System.Xml.XmlReader` object specified, and refines the inferred schema using an existing schema in the `System.Xml.Schema.XmlSchemaSet` object specified with the same target namespace.</summary>
  /// <param name="instanceDocument">An `System.Xml.XmlReader` object containing the XML document to infer a schema from.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` object containing an existing schema used to refine the inferred schema.</param>
  /// <exception cref="T:System.Xml.XmlException">The XML document is not well-formed.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaInferenceException">The `System.Xml.XmlReader` object is not positioned on the root node or on an element. An error occurs during the schema inference process.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchemaSet` object containing the inferred schemas.</returns>
  public XmlSchemaSet InferSchema(XmlReader instanceDocument, XmlSchemaSet schemas);

  /// <summary>Affects occurrence and type information inferred by the `System.Xml.Schema.XmlSchemaInference` class for elements and attributes in an XML document.</summary>
  public enum InferenceOption {

    /// <summary>Indicates that a more restrictive schema declaration should be inferred for a particular element or attribute.</summary>
    Restricted,

    /// <summary>Indicates that a less restrictive schema declaration should be inferred for a particular element or attribute.</summary>
    Relaxed,
  }
}
