using System.Data;

/// <summary>Indicates the schema serialization mode for a typed `System.Data.DataSet`.</summary>
public enum SchemaSerializationMode {

  /// <summary>Includes schema serialization for a typed `System.Data.DataSet`. The default.</summary>
  IncludeSchema,

  /// <summary>Skips schema serialization for a typed `System.Data.DataSet`.</summary>
  ExcludeSchema,
}
