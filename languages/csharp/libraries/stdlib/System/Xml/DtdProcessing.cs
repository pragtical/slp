using System.Xml;

/// <summary>Specifies the options for processing DTDs. The `System.Xml.DtdProcessing` enumeration is used by the `System.Xml.XmlReaderSettings` class.</summary>
public enum DtdProcessing {

  /// <summary>Specifies that when a DTD is encountered, an `System.Xml.XmlException` is thrown with a message that states that DTDs are prohibited. This is the default behavior.</summary>
  Prohibit,

  /// <summary>Causes the DOCTYPE element to be ignored. No DTD processing occurs, and the DTD/DOCTYPE is lost on output.</summary>
  Ignore,

  /// <summary>Used for parsing DTDs.</summary>
  Parse,
}
