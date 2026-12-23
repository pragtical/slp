using System.Diagnostics;

/// <summary>Specifies flags defined by the W3C standard that are associated with an activity.</summary>
public enum ActivityTraceFlags {

  /// <summary>The activity has not been marked.</summary>
  None,

  /// <summary>The activity (or more likely its parents) has been marked as useful to record.</summary>
  Recorded,

  /// <summary>Read `ActivityTraceFlags.RandomTraceId` as a `ActivityTraceFlags` value.</summary>
  RandomTraceId,
}
