using System.Data;

/// <summary>Determines the serialization format for a `System.Data.DataSet`.</summary>
public enum SerializationFormat {

  /// <summary>Serialize as XML content. The default.</summary>
  Xml,

  /// <summary>Serialize as binary content. Available in ADO.NET 2.0 and later versions only. This field is obsolete starting in .NET 7.</summary>
  Binary,
}
