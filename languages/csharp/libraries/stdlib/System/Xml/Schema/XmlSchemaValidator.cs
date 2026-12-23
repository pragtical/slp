using System.Xml.Schema;

/// <summary>Represents an XML Schema Definition Language (XSD) Schema validation engine. The `System.Xml.Schema.XmlSchemaValidator` class cannot be inherited.</summary>
public class XmlSchemaValidator {

  /// <summary>Gets or sets the line number information for the XML node being validated.</summary>
  /// <returns>An `System.Xml.IXmlLineInfo` object.</returns>
  public IXmlLineInfo LineInfoProvider { get; set; }

  /// <summary>Gets or sets the source URI for the XML node being validated.</summary>
  /// <returns>A `System.Uri` object representing the source URI for the XML node being validated; the default is `null`.</returns>
  public Uri SourceUri { get; set; }

  /// <summary>Gets or sets the object sent as the sender object of a validation event.</summary>
  /// <returns>An `System.Object`; the default is this `System.Xml.Schema.XmlSchemaValidator` object.</returns>
  public object ValidationEventSender { get; set; }

  /// <summary>Sets the `System.Xml.XmlResolver` object used to resolve `xs:import` and `xs:include` elements as well as `xsi:schemaLocation` and `xsi:noNamespaceSchemaLocation` attributes.</summary>
  /// <returns>An `System.Xml.XmlResolver` object; the default is an `System.Xml.XmlUrlResolver` object.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>The `System.Xml.Schema.ValidationEventHandler` that receives schema validation warnings and errors encountered during schema validation.</summary>
  public event ValidationEventHandler ValidationEventHandler;

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaValidator` class.</summary>
  /// <param name="nameTable">An `System.Xml.XmlNameTable` object containing element and attribute names as atomized strings.</param>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` object containing the XML Schema Definition Language (XSD) schemas used for validation.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object used for resolving namespaces encountered during validation.</param>
  /// <param name="validationFlags">An `System.Xml.Schema.XmlSchemaValidationFlags` value specifying schema validation options.</param>
  /// <exception cref="T:System.ArgumentNullException">One or more of the parameters specified are `null`.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">An error occurred while compiling schemas in the `System.Xml.Schema.XmlSchemaSet` parameter.</exception>
  public XmlSchemaValidator(XmlNameTable nameTable, XmlSchemaSet schemas, IXmlNamespaceResolver namespaceResolver, XmlSchemaValidationFlags validationFlags);

  /// <summary>Adds an XML Schema Definition Language (XSD) schema to the set of schemas used for validation.</summary>
  /// <param name="schema">An `System.Xml.Schema.XmlSchema` object to add to the set of schemas used for validation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchema` parameter specified is `null`.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The target namespace of the `System.Xml.Schema.XmlSchema` parameter matches that of any element or attribute already encountered by the `System.Xml.Schema.XmlSchemaValidator` object.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The `System.Xml.Schema.XmlSchema` parameter is invalid.</exception>
  public void AddSchema(XmlSchema schema);

  /// <summary>Ends validation and checks identity constraints for the entire XML document.</summary>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">An identity constraint error was found in the XML document.</exception>
  public void EndValidation();

  /// <summary>Returns the expected attributes for the current element context.</summary>
  /// <returns>An array of `System.Xml.Schema.XmlSchemaAttribute` objects or an empty array if there are no expected attributes.</returns>
  public XmlSchemaAttribute[] GetExpectedAttributes();

  /// <summary>Returns the expected particles in the current element context.</summary>
  /// <returns>An array of `System.Xml.Schema.XmlSchemaParticle` objects or an empty array if there are no expected particles.</returns>
  public XmlSchemaParticle[] GetExpectedParticles();

  /// <summary>Validates identity constraints on the default attributes and populates the `System.Collections.ArrayList` specified with `System.Xml.Schema.XmlSchemaAttribute` objects for any attributes with default values that have not been previously validated using the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute` method in the element context.</summary>
  /// <param name="defaultAttributes">An `System.Collections.ArrayList` to populate with `System.Xml.Schema.XmlSchemaAttribute` objects for any attributes not yet encountered during validation in the element context.</param>
  public void GetUnspecifiedDefaultAttributes(ArrayList defaultAttributes);

  /// <summary>Initializes the state of the `System.Xml.Schema.XmlSchemaValidator` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">Calling the `erload:System.Xml.Schema.XmlSchemaValidator.Initialize` method is valid immediately after the construction of an `System.Xml.Schema.XmlSchemaValidator` object or after a call to `System.Xml.Schema.XmlSchemaValidator.EndValidation` only.</exception>
  public void Initialize();

  /// <summary>Initializes the state of the `System.Xml.Schema.XmlSchemaValidator` object using the `System.Xml.Schema.XmlSchemaObject` specified for partial validation.</summary>
  /// <param name="partialValidationType">An `System.Xml.Schema.XmlSchemaElement`, `System.Xml.Schema.XmlSchemaAttribute`, or `System.Xml.Schema.XmlSchemaType` object used to initialize the validation context of the `System.Xml.Schema.XmlSchemaValidator` object for partial validation.</param>
  /// <exception cref="T:System.InvalidOperationException">Calling the `erload:System.Xml.Schema.XmlSchemaValidator.Initialize` method is valid immediately after the construction of an `System.Xml.Schema.XmlSchemaValidator` object or after a call to `System.Xml.Schema.XmlSchemaValidator.EndValidation` only.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.Schema.XmlSchemaObject` parameter is not an `System.Xml.Schema.XmlSchemaElement`, `System.Xml.Schema.XmlSchemaAttribute`, or `System.Xml.Schema.XmlSchemaType` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchemaObject` parameter cannot be `null`.</exception>
  public void Initialize(XmlSchemaObject partialValidationType);

  /// <summary>Skips validation of the current element content and prepares the `System.Xml.Schema.XmlSchemaValidator` object to validate content in the parent element's context.</summary>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set if the current element content is successfully skipped. This parameter can be `null`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)` method was not called in the correct sequence. For example, calling `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)` after calling `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)`.</exception>
  public void SkipToEndElement(XmlSchemaInfo schemaInfo);

  /// <summary>Validates the attribute name, namespace URI, and value in the current element context.</summary>
  /// <param name="localName">The local name of the attribute to validate.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute to validate.</param>
  /// <param name="attributeValue">The value of the attribute to validate.</param>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the attribute. This parameter can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The attribute is not valid in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute` method was not called in the correct sequence. For example, calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute` after calling `System.Xml.Schema.XmlSchemaValidator.ValidateEndOfAttributes(System.Xml.Schema.XmlSchemaInfo)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more of the parameters specified are `null`.</exception>
  /// <returns>The validated attribute's value.</returns>
  public object ValidateAttribute(string localName, string namespaceUri, string attributeValue, XmlSchemaInfo schemaInfo);

  /// <summary>Validates the attribute name, namespace URI, and value in the current element context.</summary>
  /// <param name="localName">The local name of the attribute to validate.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute to validate.</param>
  /// <param name="attributeValue">An `System.Xml.Schema.XmlValueGetter``delegate` used to pass the attribute's value as a Common Language Runtime (CLR) type compatible with the XML Schema Definition Language (XSD) type of the attribute.</param>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the attribute. This parameter and can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The attribute is not valid in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute` method was not called in the correct sequence. For example, calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute` after calling `System.Xml.Schema.XmlSchemaValidator.ValidateEndOfAttributes(System.Xml.Schema.XmlSchemaInfo)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more of the parameters specified are `null`.</exception>
  /// <returns>The validated attribute's value.</returns>
  public object ValidateAttribute(string localName, string namespaceUri, XmlValueGetter attributeValue, XmlSchemaInfo schemaInfo);

  /// <summary>Validates the element in the current context.</summary>
  /// <param name="localName">The local name of the element to validate.</param>
  /// <param name="namespaceUri">The namespace URI of the element to validate.</param>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the element's name. This parameter can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The element's name is not valid in the current context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateElement` method was not called in the correct sequence. For example, the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateElement` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  public void ValidateElement(string localName, string namespaceUri, XmlSchemaInfo schemaInfo);

  /// <summary>Validates the element in the current context with the `xsi:Type`, `xsi:Nil`, `xsi:SchemaLocation`, and `xsi:NoNamespaceSchemaLocation` attribute values specified.</summary>
  /// <param name="localName">The local name of the element to validate.</param>
  /// <param name="namespaceUri">The namespace URI of the element to validate.</param>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the element's name. This parameter can be `null`.</param>
  /// <param name="xsiType">The `xsi:Type` attribute value of the element. This parameter can be `null`.</param>
  /// <param name="xsiNil">The `xsi:Nil` attribute value of the element. This parameter can be `null`.</param>
  /// <param name="xsiSchemaLocation">The `xsi:SchemaLocation` attribute value of the element. This parameter can be `null`.</param>
  /// <param name="xsiNoNamespaceSchemaLocation">The `xsi:NoNamespaceSchemaLocation` attribute value of the element. This parameter can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The element's name is not valid in the current context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateElement` method was not called in the correct sequence. For example, the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateElement` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  public void ValidateElement(string localName, string namespaceUri, XmlSchemaInfo schemaInfo, string xsiType, string xsiNil, string xsiSchemaLocation, string xsiNoNamespaceSchemaLocation);

  /// <summary>Verifies if the text content of the element is valid according to its data type for elements with simple content, and verifies if the content of the current element is complete for elements with complex content.</summary>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the element. This parameter can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The element's content is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateEndElement` method was not called in the correct sequence. For example, if the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateEndElement` method is called after calling `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)`.</exception>
  /// <returns>The parsed, typed text value of the element if the element has simple content.</returns>
  public object ValidateEndElement(XmlSchemaInfo schemaInfo);

  /// <summary>Verifies if the text content of the element specified is valid according to its data type.</summary>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful validation of the text content of the element. This parameter can be `null`.</param>
  /// <param name="typedValue">The typed text content of the element.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The element's text content is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateEndElement` method was not called in the correct sequence (for example, if the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateEndElement` method is called after calling `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)`), calls to the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateText` method have been previously made, or the element has complex content.</exception>
  /// <exception cref="T:System.ArgumentNullException">The typed text content parameter cannot be `null`.</exception>
  /// <returns>The parsed, typed simple content of the element.</returns>
  public object ValidateEndElement(XmlSchemaInfo schemaInfo, object typedValue);

  /// <summary>Verifies whether all the required attributes in the element context are present and prepares the `System.Xml.Schema.XmlSchemaValidator` object to validate the child content of the element.</summary>
  /// <param name="schemaInfo">An `System.Xml.Schema.XmlSchemaInfo` object whose properties are set on successful verification that all the required attributes in the element context are present. This parameter can be `null`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">One or more of the required attributes in the current element context were not found.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.Schema.XmlSchemaValidator.ValidateEndOfAttributes(System.Xml.Schema.XmlSchemaInfo)` method was not called in the correct sequence. For example, calling `System.Xml.Schema.XmlSchemaValidator.ValidateEndOfAttributes(System.Xml.Schema.XmlSchemaInfo)` after calling `System.Xml.Schema.XmlSchemaValidator.SkipToEndElement(System.Xml.Schema.XmlSchemaInfo)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more of the parameters specified are `null`.</exception>
  public void ValidateEndOfAttributes(XmlSchemaInfo schemaInfo);

  /// <summary>Validates whether the text `string` specified is allowed in the current element context, and accumulates the text for validation if the current element has simple content.</summary>
  /// <param name="elementValue">A text `string` to validate in the current element context.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The text `string` specified is not allowed in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateText` method was not called in the correct sequence. For example, the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateText` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The text `string` parameter cannot be `null`.</exception>
  public void ValidateText(string elementValue);

  /// <summary>Validates whether the text returned by the `System.Xml.Schema.XmlValueGetter` object specified is allowed in the current element context, and accumulates the text for validation if the current element has simple content.</summary>
  /// <param name="elementValue">An `System.Xml.Schema.XmlValueGetter``delegate` used to pass the text value as a Common Language Runtime (CLR) type compatible with the XML Schema Definition Language (XSD) type of the attribute.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">The text `string` specified is not allowed in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateText` method was not called in the correct sequence. For example, the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateText` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The text `string` parameter cannot be `null`.</exception>
  public void ValidateText(XmlValueGetter elementValue);

  /// <summary>Validates whether the white space in the `string` specified is allowed in the current element context, and accumulates the white space for validation if the current element has simple content.</summary>
  /// <param name="elementValue">A white space `string` to validate in the current element context.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">White space is not allowed in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateWhitespace` method was not called in the correct sequence. For example, if the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateWhitespace` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  public void ValidateWhitespace(string elementValue);

  /// <summary>Validates whether the white space returned by the `System.Xml.Schema.XmlValueGetter` object specified is allowed in the current element context, and accumulates the white space for validation if the current element has simple content.</summary>
  /// <param name="elementValue">An `System.Xml.Schema.XmlValueGetter``delegate` used to pass the white space value as a Common Language Runtime (CLR) type compatible with the XML Schema Definition Language (XSD) type of the attribute.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">White space is not allowed in the current element context.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Xml.Schema.XmlSchemaValidator.ValidateWhitespace` method was not called in the correct sequence. For example, if the `erload:System.Xml.Schema.XmlSchemaValidator.ValidateWhitespace` method is called after calling `erload:System.Xml.Schema.XmlSchemaValidator.ValidateAttribute`.</exception>
  public void ValidateWhitespace(XmlValueGetter elementValue);
}
