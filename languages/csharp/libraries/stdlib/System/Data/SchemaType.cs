using System.Data;

/// <summary>Specifies how to handle existing schema mappings when performing a `System.Data.Common.DataAdapter.FillSchema(System.Data.DataSet,System.Data.SchemaType)` operation.</summary>
public enum SchemaType {

  /// <summary>Ignore any table mappings on the DataAdapter. Configure the `System.Data.DataSet` using the incoming schema without applying any transformations.</summary>
  Source,

  /// <summary>Apply any existing table mappings to the incoming schema. Configure the `System.Data.DataSet` with the transformed schema.</summary>
  Mapped,
}
