using System.Xml.Schema;

/// <summary>Provides information about the validation mode of `any` and `anyAttribute` element replacements.</summary>
public enum XmlSchemaContentProcessing {

  /// <summary>Document items are not validated.</summary>
  None,

  /// <summary>Document items must consist of well-formed XML and are not validated by the schema. The XML processor attempts to notify the client through a validation event handler with `System.Xml.Schema.ValidationEventArgs.Severity` = `XmlSeverityType.Warning` that no validation took place for the given item. If a validation event handler has not been set up, no information is returned when the warning is produced.</summary>
  Skip,

  /// <summary>If the associated schema is found, the document items will be validated. No errors will be thrown otherwise. If the item is not validated, the XML processor attempts to notify the client through a validation event handler with `System.Xml.Schema.ValidationEventArgs.Severity` = `XmlSeverityType.Warning`. If a validation event handler has not been set up, no information is returned when the warning is produced.</summary>
  Lax,

  /// <summary>The schema processor must find a schema associated with the indicated namespace to validate the document items. If the processor cannot find a schema or if the items are not valid, the XML processor attempts to notify the client through a validation event handler with `System.Xml.Schema.ValidationEventArgs.Severity` = `XmlSeverityType.Warning`. If a validation error occurs and a validation event handler is not provided, an exception is thrown.</summary>
  Strict,
}
