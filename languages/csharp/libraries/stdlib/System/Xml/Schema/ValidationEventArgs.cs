using System.Xml.Schema;

/// <summary>Returns detailed information related to the `ValidationEventHandler`.</summary>
public class ValidationEventArgs : EventArgs {

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaException` associated with the validation event.</summary>
  /// <returns>The `XmlSchemaException` associated with the validation event.</returns>
  public XmlSchemaException Exception { get; }

  /// <summary>Gets the text description corresponding to the validation event.</summary>
  /// <returns>The text description.</returns>
  public string Message { get; }

  /// <summary>Gets the severity of the validation event.</summary>
  /// <returns>An `System.Xml.Schema.XmlSeverityType` value representing the severity of the validation event.</returns>
  public XmlSeverityType Severity { get; }
}
