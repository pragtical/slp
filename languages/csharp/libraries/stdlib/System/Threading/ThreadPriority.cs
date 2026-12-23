using System.Threading;

/// <summary>Specifies the scheduling priority of a `System.Threading.Thread`.</summary>
public enum ThreadPriority {

  /// <summary>The `System.Threading.Thread` can be scheduled after threads with any other priority.</summary>
  Lowest,

  /// <summary>The `System.Threading.Thread` can be scheduled after threads with `Normal` priority and before those with `Lowest` priority.</summary>
  BelowNormal,

  /// <summary>The `System.Threading.Thread` can be scheduled after threads with `AboveNormal` priority and before those with `BelowNormal` priority. Threads have `Normal` priority by default.</summary>
  Normal,

  /// <summary>The `System.Threading.Thread` can be scheduled after threads with `Highest` priority and before those with `Normal` priority.</summary>
  AboveNormal,

  /// <summary>The `System.Threading.Thread` can be scheduled before threads with any other priority.</summary>
  Highest,
}
