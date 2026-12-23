using System.Xml.Schema;

/// <summary>This class contains the LINQ to XML extension methods for XSD validation.</summary>
public class Extensions {

  /// <summary>Gets the post-schema-validation infoset (PSVI) of a validated attribute.</summary>
  /// <param name="source">An `System.Xml.Linq.XAttribute` that has been previously validated.</param>
  /// <returns>A `System.Xml.Schema.IXmlSchemaInfo` that contains the post-schema-validation infoset for an `System.Xml.Linq.XAttribute`.</returns>
  public static IXmlSchemaInfo GetSchemaInfo(XAttribute source);

  /// <summary>Gets the post-schema-validation infoset (PSVI) of a validated element.</summary>
  /// <param name="source">An `System.Xml.Linq.XElement` that has been previously validated.</param>
  /// <returns>A `System.Xml.Schema.IXmlSchemaInfo` that contains the post-schema-validation infoset (PSVI) for an `System.Xml.Linq.XElement`.</returns>
  public static IXmlSchemaInfo GetSchemaInfo(XElement source);

  /// <summary>This method validates that an `System.Xml.Linq.XAttribute` conforms to a specified `System.Xml.Schema.XmlSchemaObject` and an `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="source">The `System.Xml.Linq.XAttribute` to validate.</param>
  /// <param name="partialValidationType">An `System.Xml.Schema.XmlSchemaObject` that specifies the sub-tree to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XAttribute source, XmlSchemaObject partialValidationType, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler);

  /// <summary>Validates that an `System.Xml.Linq.XAttribute` conforms to a specified `System.Xml.Schema.XmlSchemaObject` and an `System.Xml.Schema.XmlSchemaSet`, optionally populating the XML tree with the post-schema-validation infoset (PSVI).</summary>
  /// <param name="source">The `System.Xml.Linq.XAttribute` to validate.</param>
  /// <param name="partialValidationType">An `System.Xml.Schema.XmlSchemaObject` that specifies the sub-tree to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <param name="addSchemaInfo">A `System.Boolean` indicating whether to populate the post-schema-validation infoset (PSVI).</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XAttribute source, XmlSchemaObject partialValidationType, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler, bool addSchemaInfo);

  /// <summary>This method validates that an `System.Xml.Linq.XDocument` conforms to an XSD in an `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="source">The `System.Xml.Linq.XDocument` to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XDocument source, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler);

  /// <summary>Validates that an `System.Xml.Linq.XDocument` conforms to an XSD in an `System.Xml.Schema.XmlSchemaSet`, optionally populating the XML tree with the post-schema-validation infoset (PSVI).</summary>
  /// <param name="source">The `System.Xml.Linq.XDocument` to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <param name="addSchemaInfo">A `System.Boolean` indicating whether to populate the post-schema-validation infoset (PSVI).</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XDocument source, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler, bool addSchemaInfo);

  /// <summary>This method validates that an `System.Xml.Linq.XElement` sub-tree conforms to a specified `System.Xml.Schema.XmlSchemaObject` and an `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="source">The `System.Xml.Linq.XElement` to validate.</param>
  /// <param name="partialValidationType">An `System.Xml.Schema.XmlSchemaObject` that specifies the sub-tree to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XElement source, XmlSchemaObject partialValidationType, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler);

  /// <summary>Validates that an `System.Xml.Linq.XElement` sub-tree conforms to a specified `System.Xml.Schema.XmlSchemaObject` and an `System.Xml.Schema.XmlSchemaSet`, optionally populating the XML tree with the post-schema-validation infoset (PSVI).</summary>
  /// <param name="source">The `System.Xml.Linq.XElement` to validate.</param>
  /// <param name="partialValidationType">An `System.Xml.Schema.XmlSchemaObject` that specifies the sub-tree to validate.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to validate against.</param>
  /// <param name="validationEventHandler">A `System.Xml.Schema.ValidationEventHandler` for an event that occurs when the reader encounters validation errors. If `null`, throws an exception upon validation errors.</param>
  /// <param name="addSchemaInfo">A `System.Boolean` indicating whether to populate the post-schema-validation infoset (PSVI).</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">Thrown for XML Schema Definition Language (XSD) validation errors.</exception>
  public static void Validate(XElement source, XmlSchemaObject partialValidationType, XmlSchemaSet schemas, ValidationEventHandler validationEventHandler, bool addSchemaInfo);
}
