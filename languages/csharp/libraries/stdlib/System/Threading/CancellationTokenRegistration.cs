using System.Threading;

/// <summary>Represents a callback delegate that has been registered with a `System.Threading.CancellationToken`.</summary>
public struct CancellationTokenRegistration {

  /// <summary>Gets the `System.Threading.CancellationToken` with which this registration is associated.</summary>
  /// <returns>The cancellation token with which this registration is associated, or a default token if the registration isn't associated with a token.</returns>
  public CancellationToken Token { get; }

  /// <summary>Disposes of the registration and unregisters the target callback from the associated `System.Threading.CancellationToken`.</summary>
  public void Dispose();

  /// <summary>Disposes of the registration and unregisters the target callback from the associated `System.Threading.CancellationToken`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Determines whether the current `System.Threading.CancellationTokenRegistration` instance is equal to the specified `System.Threading.CancellationTokenRegistration`.</summary>
  /// <param name="obj">The other object to which to compare this instance.</param>
  /// <returns>`true` if both this and `obj` are equal. False, otherwise. Two `System.Threading.CancellationTokenRegistration` instances are equal if they both refer to the output of a single call to the same Register method of a `System.Threading.CancellationToken`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current `System.Threading.CancellationTokenRegistration` instance is equal to the specified `System.Threading.CancellationTokenRegistration`.</summary>
  /// <param name="other">The other `System.Threading.CancellationTokenRegistration` to which to compare this instance.</param>
  /// <returns>`true` if both this and `other` are equal. False, otherwise. Two `System.Threading.CancellationTokenRegistration` instances are equal if they both refer to the output of a single call to the same Register method of a `System.Threading.CancellationToken`.</returns>
  public bool Equals(CancellationTokenRegistration other);

  /// <summary>Serves as a hash function for a `System.Threading.CancellationTokenRegistration`.</summary>
  /// <returns>A hash code for the current `System.Threading.CancellationTokenRegistration` instance.</returns>
  public int GetHashCode();

  /// <summary>Disposes of the registration and unregisters the target callback from the associated `System.Threading.CancellationToken`.</summary>
  /// <returns>`true` if the method succeeds; otherwise, `false`.</returns>
  public bool Unregister();
}
