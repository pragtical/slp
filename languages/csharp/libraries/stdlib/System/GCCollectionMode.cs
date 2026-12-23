using System;

/// <summary>Specifies the behavior for a forced garbage collection.</summary>
public enum GCCollectionMode {

  /// <summary>The default setting for this enumeration, which is currently `System.GCCollectionMode.Forced`.</summary>
  Default,

  /// <summary>Forces the garbage collection to occur immediately.</summary>
  Forced,

  /// <summary>Allows the garbage collector to determine whether the current time is optimal to reclaim objects.</summary>
  Optimized,

  /// <summary>Requests that the garbage collector decommit as much memory as possible.</summary>
  Aggressive,
}
