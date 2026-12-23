using System.Xml.Schema;

/// <summary>Indicator of how the attribute is used.</summary>
public enum XmlSchemaUse {

  /// <summary>Attribute use not specified.</summary>
  None,

  /// <summary>Attribute is optional.</summary>
  Optional,

  /// <summary>Attribute cannot be used.</summary>
  Prohibited,

  /// <summary>Attribute must appear once.</summary>
  Required,
}
