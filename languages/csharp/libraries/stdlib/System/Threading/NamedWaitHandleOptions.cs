using System.Threading;

/// <summary>Represents a set of options for named synchronization objects that are wait handles and can be shared between processes, such as `System.Threading.Mutex`, `System.Threading.Semaphore`, and `System.Threading.EventWaitHandle`.</summary>
public struct NamedWaitHandleOptions {

  /// <summary>Gets or sets a value that indicates whether the named synchronization object is limited in access to the current user.</summary>
  /// <returns>`true` if the named synchronization object is limited in access to the current user; otherwise, `false`. The default is `true`.</returns>
  public bool CurrentUserOnly { get; set; }

  /// <summary>Gets or sets a value that indicates whether the named synchronization object is limited in access to the current session.</summary>
  /// <returns>`true` if the named synchronization object is limited in access to the current session; otherwise, `false`. The default is `true`.</returns>
  public bool CurrentSessionOnly { get; set; }
}
