using System.Xml.Linq;

/// <summary>Specifies load options when parsing XML.</summary>
public enum LoadOptions {

  /// <summary>Does not preserve insignificant white space or load base URI and line information.</summary>
  None,

  /// <summary>Preserves insignificant white space while parsing.</summary>
  PreserveWhitespace,

  /// <summary>Requests the base URI information from the `System.Xml.XmlReader`, and makes it available via the `System.Xml.Linq.XObject.BaseUri` property.</summary>
  SetBaseUri,

  /// <summary>Requests the line information from the `System.Xml.XmlReader` and makes it available via properties on `System.Xml.Linq.XObject`.</summary>
  SetLineInfo,
}
