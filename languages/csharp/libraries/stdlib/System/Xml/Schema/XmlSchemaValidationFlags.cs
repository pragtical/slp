using System.Xml.Schema;

/// <summary>Specifies schema validation options used by the `System.Xml.Schema.XmlSchemaValidator` and `System.Xml.XmlReader` classes.</summary>
public enum XmlSchemaValidationFlags {

  /// <summary>Do not process identity constraints, inline schemas, schema location hints, or report schema validation warnings.</summary>
  None,

  /// <summary>Process inline schemas encountered during validation.</summary>
  ProcessInlineSchema,

  /// <summary>Process schema location hints (`xsi:schemaLocation`, `xsi:noNamespaceSchemaLocation`) encountered during validation.</summary>
  ProcessSchemaLocation,

  /// <summary>Report schema validation warnings encountered during validation.</summary>
  ReportValidationWarnings,

  /// <summary>Process identity constraints (`xs:ID`, `xs:IDREF`, `xs:key`, `xs:keyref`, `xs:unique`) encountered during validation.</summary>
  ProcessIdentityConstraints,

  /// <summary>Allow xml:* attributes even if they are not defined in the schema. The attributes will be validated based on their data type.</summary>
  AllowXmlAttributes,
}
