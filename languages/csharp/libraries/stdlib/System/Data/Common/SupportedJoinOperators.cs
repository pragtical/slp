using System.Data.Common;

/// <summary>Specifies what types of Transact-SQL join statements are supported by the data source.</summary>
public enum SupportedJoinOperators {

  /// <summary>The data source does not support join queries.</summary>
  None,

  /// <summary>The data source supports inner joins.</summary>
  Inner,

  /// <summary>The data source supports left outer joins.</summary>
  LeftOuter,

  /// <summary>The data source supports right outer joins.</summary>
  RightOuter,

  /// <summary>The data source supports full outer joins.</summary>
  FullOuter,
}
