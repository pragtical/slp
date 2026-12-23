using System.Threading;

/// <summary>Propagates notification that operations should be canceled.</summary>
public struct CancellationToken {

  /// <summary>Gets whether this token is capable of being in the canceled state.</summary>
  /// <returns>`true` if this token is capable of being in the canceled state; otherwise, `false`.</returns>
  public bool CanBeCanceled { get; }

  /// <summary>Gets whether cancellation has been requested for this token.</summary>
  /// <returns>`true` if cancellation has been requested for this token; otherwise, `false`.</returns>
  public bool IsCancellationRequested { get; }

  /// <summary>Returns an empty `System.Threading.CancellationToken` value.</summary>
  /// <returns>An empty cancellation token.</returns>
  public static CancellationToken None { get; }

  /// <summary>Gets a `System.Threading.WaitHandle` that is signaled when the token is canceled.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <returns>A `System.Threading.WaitHandle` that is signaled when the token is canceled.</returns>
  public WaitHandle WaitHandle { get; }

  /// <summary>Initializes the `System.Threading.CancellationToken`.</summary>
  /// <param name="canceled">The canceled state for the token.</param>
  public CancellationToken(bool canceled);

  /// <summary>Determines whether the current `System.Threading.CancellationToken` instance is equal to the specified `System.Object`.</summary>
  /// <param name="other">The other object to compare with this instance.</param>
  /// <exception cref="T:System.ObjectDisposedException">An associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <returns>`true` if `other` is a `System.Threading.CancellationToken` and if the two instances are equal; otherwise, `false`. See the Remarks section for more information.</returns>
  public bool Equals(object other);

  /// <summary>Determines whether the current `System.Threading.CancellationToken` instance is equal to the specified token.</summary>
  /// <param name="other">The other `System.Threading.CancellationToken` to compare with this instance.</param>
  /// <returns>`true` if the instances are equal; otherwise, `false`. See the Remarks section for more information.</returns>
  public bool Equals(CancellationToken other);

  /// <summary>Serves as a hash function for a `System.Threading.CancellationToken`.</summary>
  /// <returns>A hash code for the current `System.Threading.CancellationToken` instance.</returns>
  public int GetHashCode();

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <exception cref="T:System.ObjectDisposedException">The associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration Register(Action callback);

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="useSynchronizationContext">A value that indicates whether to capture the current `System.Threading.SynchronizationContext` and use it when invoking the `callback`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration Register(Action callback, bool useSynchronizationContext);

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="state">The state to pass to the `callback` when the delegate is invoked. This may be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration Register(Action<object,CancellationToken> callback, object state);

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="state">The state to pass to the `callback` when the delegate is invoked. This may be null.</param>
  /// <exception cref="T:System.ObjectDisposedException">The associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration Register(Action<object> callback, object state);

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="state">The state to pass to the `callback` when the delegate is invoked. This may be null.</param>
  /// <param name="useSynchronizationContext">A Boolean value that indicates whether to capture the current `System.Threading.SynchronizationContext` and use it when invoking the `callback`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The associated `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration Register(Action<object> callback, object state, bool useSynchronizationContext);

  /// <summary>Throws a `System.OperationCanceledException` if this token has had cancellation requested.</summary>
  /// <exception cref="T:System.OperationCanceledException">The token has had cancellation requested.</exception>
  public void ThrowIfCancellationRequested();

  /// <summary>Registers a delegate that will be called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to be executed when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="state">The state to pass to the `callback` when the delegate is invoked. This may be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <returns>The `System.Threading.CancellationTokenRegistration` instance that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration UnsafeRegister(Action<object,CancellationToken> callback, object state);

  /// <summary>Registers a delegate that is called when this `System.Threading.CancellationToken` is canceled.</summary>
  /// <param name="callback">The delegate to execute when the `System.Threading.CancellationToken` is canceled.</param>
  /// <param name="state">The state to pass to the `callback` when the delegate is invoked. This may be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <returns>An object that can be used to unregister the callback.</returns>
  public CancellationTokenRegistration UnsafeRegister(Action<object> callback, object state);
}
