using System;

/// <summary>Specifies the kind of a garbage collection.</summary>
public enum GCKind {

  /// <summary>Any kind of collection.</summary>
  Any,

  /// <summary>A gen0 or gen1 collection.</summary>
  Ephemeral,

  /// <summary>A blocking gen2 collection.</summary>
  FullBlocking,

  /// <summary>A background collection. This is always a generation 2 collection.</summary>
  Background,
}
