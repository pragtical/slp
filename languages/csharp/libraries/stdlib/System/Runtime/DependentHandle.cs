using System.Runtime;

/// <summary>Represents a dependent garbage-collection handle. The handle will conditionally keep a dependent object instance alive as long as a target object instance is alive as well, without representing a strong reference to the target instance.</summary>
public struct DependentHandle {

  /// <summary>Gets or sets the dependent object instance for the current handle.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Runtime.DependentHandle.IsAllocated` is `false`.</exception>
  public object Dependent { get; set; }

  /// <summary>Gets a value indicating whether this instance was constructed with `System.Runtime.DependentHandle.#ctor(System.Object,System.Object)` and has not yet been disposed.</summary>
  /// <returns>`true` if this instance was constructed with `System.Runtime.DependentHandle.#ctor(System.Object,System.Object)` and has not yet been disposed; `false` otherwise.</returns>
  public bool IsAllocated { get; }

  /// <summary>Gets or sets the target object instance for the current handle. The target can only be set to a `null` value once the `System.Runtime.DependentHandle` instance has been created. Doing so will cause `System.Runtime.DependentHandle.Dependent` to start returning `null` as well, and to become eligible for collection even if the previous target is still alive.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Runtime.DependentHandle.IsAllocated` is `false` or the input value is not `null`.</exception>
  /// <returns>The target object instance for the current handle.</returns>
  public object Target { get; set; }

  /// <summary>Gets the values of both `System.Runtime.DependentHandle.Target` and `System.Runtime.DependentHandle.Dependent` (if available) as an atomic operation. That is, even if `System.Runtime.DependentHandle.Target` is concurrently set to `null`, calling this method will either return `null` for both target and dependent, or return both previous values. If `System.Runtime.DependentHandle.Target` and `System.Runtime.DependentHandle.Dependent` were used sequentially in this scenario instead, it would be possible to sometimes successfully retrieve the previous target, but then fail to get the dependent.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Runtime.DependentHandle.IsAllocated` is `false`.</exception>
  /// <returns>The values of `System.Runtime.DependentHandle.Target` and `System.Runtime.DependentHandle.Dependent`.</returns>
  public ValueTuple<object,object> TargetAndDependent { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.DependentHandle` struct with the specified arguments.</summary>
  /// <param name="target">The target object instance to track.</param>
  /// <param name="dependent">The dependent object instance to associate with `target`.</param>
  public DependentHandle(object target, object dependent);

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();
}
