using System;

/// <summary>Provides support for lazy initialization.</summary>
public class Lazy<T> {

  /// <summary>Gets a value that indicates whether a value has been created for this `System.Lazy` instance.</summary>
  /// <returns>`true` if a value has been created for this `System.Lazy` instance; otherwise, `false`.</returns>
  public bool IsValueCreated { get; }

  /// <summary>Gets the lazily initialized value of the current `System.Lazy` instance.</summary>
  /// <exception cref="T:System.MemberAccessException">The `System.Lazy` instance is initialized to use the parameterless constructor of the type that is being lazily initialized, and permissions to access the constructor are missing.</exception>
  /// <exception cref="T:System.MissingMemberException">The `System.Lazy` instance is initialized to use the parameterless constructor of the type that is being lazily initialized, and that type does not have a public, parameterless constructor.</exception>
  /// <exception cref="T:System.InvalidOperationException">The initialization function tries to access `System.Lazy.Value` on this instance.</exception>
  /// <returns>The lazily initialized value of the current `System.Lazy` instance.</returns>
  public T Value { get; }

  /// <summary>Initializes a new instance of the `System.Lazy` class. When lazy initialization occurs, the parameterless constructor of the target type is used.</summary>
  public Lazy();

  /// <summary>Initializes a new instance of the `System.Lazy` class. When lazy initialization occurs, the parameterless constructor of the target type and the specified initialization mode are used.</summary>
  /// <param name="isThreadSafe">`true` to make this instance usable concurrently by multiple threads; `false` to make the instance usable by only one thread at a time.</param>
  public Lazy(bool isThreadSafe);

  /// <summary>Initializes a new instance of the `System.Lazy` class. When lazy initialization occurs, the specified initialization function is used.</summary>
  /// <param name="valueFactory">The delegate that is invoked to produce the lazily initialized value when it is needed.</param>
  /// <exception cref="T:System.ArgumentNullException">`valueFactory` is `null`.</exception>
  public Lazy(Func<T> valueFactory);

  /// <summary>Initializes a new instance of the `System.Lazy` class. When lazy initialization occurs, the specified initialization function and initialization mode are used.</summary>
  /// <param name="valueFactory">The delegate that is invoked to produce the lazily initialized value when it is needed.</param>
  /// <param name="isThreadSafe">`true` to make this instance usable concurrently by multiple threads; `false` to make this instance usable by only one thread at a time.</param>
  /// <exception cref="T:System.ArgumentNullException">`valueFactory` is `null`.</exception>
  public Lazy(Func<T> valueFactory, bool isThreadSafe);

  /// <summary>Initializes a new instance of the `System.Lazy` class that uses the specified initialization function and thread-safety mode.</summary>
  /// <param name="valueFactory">The delegate that is invoked to produce the lazily initialized value when it is needed.</param>
  /// <param name="mode">One of the enumeration values that specifies the thread safety mode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` contains an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`valueFactory` is `null`.</exception>
  public Lazy(Func<T> valueFactory, LazyThreadSafetyMode mode);

  /// <summary>Initializes a new instance of the `System.Lazy` class that uses the parameterless constructor of `T` and the specified thread-safety mode.</summary>
  /// <param name="mode">One of the enumeration values that specifies the thread safety mode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` contains an invalid value.</exception>
  public Lazy(LazyThreadSafetyMode mode);

  /// <summary>Initializes a new instance of the `System.Lazy` class that uses a preinitialized specified value.</summary>
  /// <param name="value">The preinitialized value to be used.</param>
  public Lazy(T value);

  /// <summary>Creates and returns a string representation of the `System.Lazy.Value` property for this instance.</summary>
  /// <exception cref="T:System.NullReferenceException">The `System.Lazy.Value` property is `null`.</exception>
  /// <returns>The result of calling the `System.Object.ToString` method on the `System.Lazy.Value` property for this instance, if the value has been created (that is, if the `System.Lazy.IsValueCreated` property returns `true`). Otherwise, a string indicating that the value has not been created.</returns>
  public string ToString();
}
