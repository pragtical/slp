using System.Diagnostics;

/// <summary>Describes the relationship between the activity, its parents and its children in a trace.</summary>
public enum ActivityKind {

  /// <summary>Internal operation within an application, as opposed to operations with remote parents or children. This is the default value.</summary>
  Internal,

  /// <summary>Requests incoming from external component.</summary>
  Server,

  /// <summary>Outgoing request to the external component.</summary>
  Client,

  /// <summary>Output provided to external components.</summary>
  Producer,

  /// <summary>Output received from an external component.</summary>
  Consumer,
}
