using System.Xml.Serialization;

/// <summary>Specifies whether a mapping is read, write, or both.</summary>
public enum XmlMappingAccess {

  /// <summary>Both read and write methods are generated.</summary>
  None,

  /// <summary>Read methods are generated.</summary>
  Read,

  /// <summary>Write methods are generated.</summary>
  Write,
}
