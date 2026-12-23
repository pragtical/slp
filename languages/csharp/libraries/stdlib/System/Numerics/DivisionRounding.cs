using System.Numerics;

/// <summary>Use `DivisionRounding` from `System.Numerics.DivisionRounding`.</summary>
public enum DivisionRounding {

  /// <summary>Read `DivisionRounding.Truncate` as a `DivisionRounding` value.</summary>
  Truncate,

  /// <summary>Read `DivisionRounding.Floor` as a `DivisionRounding` value.</summary>
  Floor,

  /// <summary>Read `DivisionRounding.Ceiling` as a `DivisionRounding` value.</summary>
  Ceiling,

  /// <summary>Read `DivisionRounding.AwayFromZero` as a `DivisionRounding` value.</summary>
  AwayFromZero,

  /// <summary>Read `DivisionRounding.Euclidean` as a `DivisionRounding` value.</summary>
  Euclidean,
}
