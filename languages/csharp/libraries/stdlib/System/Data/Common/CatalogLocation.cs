using System.Data.Common;

/// <summary>Indicates the position of the catalog name in a qualified table name in a text command.</summary>
public enum CatalogLocation {

  /// <summary>Indicates that the position of the catalog name occurs before the schema portion of a fully qualified table name in a text command. `Start` and `End` are mutually exclusive.</summary>
  Start,

  /// <summary>Indicates that the position of the catalog name occurs after the schema portion of a fully qualified table name in a text command. `End` and `Start` are mutually exclusive.</summary>
  End,
}
