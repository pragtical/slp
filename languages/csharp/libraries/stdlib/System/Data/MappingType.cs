using System.Data;

/// <summary>Specifies how a `System.Data.DataColumn` is mapped.</summary>
public enum MappingType {

  /// <summary>The column is mapped to an XML element.</summary>
  Element,

  /// <summary>The column is mapped to an XML attribute.</summary>
  Attribute,

  /// <summary>The column is mapped to an `System.Xml.XmlText` node.</summary>
  SimpleContent,

  /// <summary>The column is mapped to an internal structure.</summary>
  Hidden,
}
