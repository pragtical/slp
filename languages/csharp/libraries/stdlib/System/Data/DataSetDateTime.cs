using System.Data;

/// <summary>Describes the serialization format for `System.DateTime` columns in a `System.Data.DataSet`.</summary>
public enum DataSetDateTime {

  /// <summary>`DateTime` is always stored in Local. If `System.Data.DataSetDateTime.Utc` or `System.Data.DataSetDateTime.Unspecified` is assigned to a column in this mode, it is first converted into Local. Serialization in this mode is always performed in Local. There is an offset during serialization.</summary>
  Local,

  /// <summary>`DateTime` is always stored in Unspecified. If `System.Data.DataSetDateTime.Local` or `System.Data.DataSetDateTime.Utc` is assigned to a column in this mode, it is first converted into `System.Data.DataSetDateTime.Unspecified`. Serialization in this mode does not cause an offset.</summary>
  Unspecified,

  /// <summary>`DateTime` is stored in Unspecified. If `System.Data.DataSetDateTime.Local` or `System.Data.DataSetDateTime.Utc` is assigned to a column in this mode, it is first converted into `System.Data.DataSetDateTime.Unspecified`. Serialization in this mode causes offset. This is the default behavior and is backward compatible. This option should be thought of as being Unspecified in storage but applying an offset that is similar to `System.Data.DataSetDateTime.Local` during serialization.</summary>
  UnspecifiedLocal,

  /// <summary>`DateTime` is stored in Universal Coordinated Time (UTC). If `System.Data.DataSetDateTime.Local` or `System.Data.DataSetDateTime.Unspecified` is assigned to a column in this mode, it is first converted into `Utc` format. Serialization in this mode is always performed in `Utc`. There is no offset during serialization.</summary>
  Utc,
}
