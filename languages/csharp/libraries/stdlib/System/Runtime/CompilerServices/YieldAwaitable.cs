using System.Runtime.CompilerServices;

/// <summary>Provides the context for waiting when asynchronously switching into a target environment.</summary>
public struct YieldAwaitable {

  /// <summary>Retrieves a `System.Runtime.CompilerServices.YieldAwaitable.YieldAwaiter` object for this instance of the class.</summary>
  /// <returns>The object that is used to monitor the completion of an asynchronous operation.</returns>
  public YieldAwaiter GetAwaiter();

  /// <summary>Provides an awaiter for switching into a target environment.</summary>
  public struct YieldAwaiter {

    /// <summary>Gets a value that indicates whether a yield is not required.</summary>
    /// <returns>Always `false`, which indicates that a yield is always required for `System.Runtime.CompilerServices.YieldAwaitable.YieldAwaiter`.</returns>
    public bool IsCompleted { get; }

    /// <summary>Ends the await operation.</summary>
    public void GetResult();

    /// <summary>Sets the continuation to invoke.</summary>
    /// <param name="continuation">The action to invoke asynchronously.</param>
    /// <exception cref="T:System.ArgumentNullException">`continuation` is `null`.</exception>
    public void OnCompleted(Action continuation);

    /// <summary>Posts the `continuation` back to the current context.</summary>
    /// <param name="continuation">The action to invoke asynchronously.</param>
    /// <exception cref="T:System.ArgumentNullException">The `continuation` argument is `null`.</exception>
    public void UnsafeOnCompleted(Action continuation);
  }
}
