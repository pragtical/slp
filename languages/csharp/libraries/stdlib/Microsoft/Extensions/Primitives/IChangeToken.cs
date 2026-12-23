using Microsoft.Extensions.Primitives;

/// <summary>Propagates notifications that a change has occurred.</summary>
public interface IChangeToken {

  /// <summary>Gets a value that indicates whether this token will proactively raise callbacks. If `false`, the token consumer must poll `Microsoft.Extensions.Primitives.IChangeToken.HasChanged` to detect changes.</summary>
  public bool ActiveChangeCallbacks { get; }

  /// <summary>Gets a value that indicates if a change has occurred.</summary>
  public bool HasChanged { get; }

  /// <summary>Registers for a callback that will be invoked when the entry has changed. `Microsoft.Extensions.Primitives.IChangeToken.HasChanged` MUST be set before the callback is invoked.</summary>
  /// <param name="callback">The `System.Action` to invoke.</param>
  /// <param name="state">State to be passed into the callback.</param>
  /// <returns>An `System.IDisposable` that is used to unregister the callback.</returns>
  public IDisposable RegisterChangeCallback(Action<object> callback, object state);
}
