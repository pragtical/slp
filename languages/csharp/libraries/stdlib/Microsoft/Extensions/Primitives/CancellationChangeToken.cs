using Microsoft.Extensions.Primitives;

/// <summary>A `Microsoft.Extensions.Primitives.IChangeToken` implementation using `System.Threading.CancellationToken`.</summary>
public class CancellationChangeToken {

  /// <summary>Access the `bool` property `CancellationChangeToken.ActiveChangeCallbacks`.</summary>
  public bool ActiveChangeCallbacks { get; }

  /// <summary>Access the `bool` property `CancellationChangeToken.HasChanged`.</summary>
  public bool HasChanged { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Primitives.CancellationChangeToken`.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken`.</param>
  public CancellationChangeToken(CancellationToken cancellationToken);

  /// <summary>Call `RegisterChangeCallback(callback, state)` to obtain a `IDisposable` value.</summary>
  public IDisposable RegisterChangeCallback(Action<object> callback, object state);
}
