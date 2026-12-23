using System.Threading;

/// <summary>Provides thread-local storage of data.</summary>
public class ThreadLocal<T> {

  /// <summary>Gets whether `System.Threading.ThreadLocal.Value` is initialized on the current thread.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ThreadLocal` instance has been disposed.</exception>
  /// <returns>true if `System.Threading.ThreadLocal.Value` is initialized on the current thread; otherwise false.</returns>
  public bool IsValueCreated { get; }

  /// <summary>Gets or sets the value of this instance for the current thread.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ThreadLocal` instance has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The initialization function attempted to reference `System.Threading.ThreadLocal.Value` recursively.</exception>
  /// <exception cref="T:System.MissingMemberException">No parameterless constructor is provided and no value factory is supplied.</exception>
  /// <returns>Returns an instance of the object that this ThreadLocal is responsible for initializing.</returns>
  public T Value { get; set; }

  /// <summary>Gets a list containing the values stored by all threads that have accessed this instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">Values stored by all threads are not available because this instance was initialized with the `trackAllValues` argument set to `false` in the call to a class constructor.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ThreadLocal` instance has been disposed.</exception>
  /// <returns>A list for all of the values stored by all of the threads that have accessed this instance.</returns>
  public IList<T> Values { get; }

  /// <summary>Initializes the `System.Threading.ThreadLocal` instance.</summary>
  public ThreadLocal();

  /// <summary>Initializes the `System.Threading.ThreadLocal` instance and specifies whether all values are accessible from any thread.</summary>
  /// <param name="trackAllValues">`true` to track all values set on the instance and expose them through the `System.Threading.ThreadLocal.Values` property; `false` otherwise. When set to `true`, a value stored from a given thread will be available through `System.Threading.ThreadLocal.Values` even after that thread has exited.</param>
  public ThreadLocal(bool trackAllValues);

  /// <summary>Initializes the `System.Threading.ThreadLocal` instance with the specified `valueFactory` function.</summary>
  /// <param name="valueFactory">The `System.Func` invoked to produce a lazily-initialized value when an attempt is made to retrieve `System.Threading.ThreadLocal.Value` without it having been previously initialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`valueFactory` is a null reference (Nothing in Visual Basic).</exception>
  public ThreadLocal(Func<T> valueFactory);

  /// <summary>Initializes the `System.Threading.ThreadLocal` instance with the specified `valueFactory` function and a flag that indicates whether all values are accessible from any thread.</summary>
  /// <param name="valueFactory">The `System.Func` invoked to produce a lazily-initialized value when an attempt is made to retrieve `System.Threading.ThreadLocal.Value` without it having been previously initialized.</param>
  /// <param name="trackAllValues">`true` to track all values set on the instance and expose them through the `System.Threading.ThreadLocal.Values` property; `false` otherwise. When set to `true`, a value stored from a given thread will be available through `System.Threading.ThreadLocal.Values` even after that thread has exited.</param>
  /// <exception cref="T:System.ArgumentNullException">`valueFactory` is a `null` reference (`Nothing` in Visual Basic).</exception>
  public ThreadLocal(Func<T> valueFactory, bool trackAllValues);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.ThreadLocal` class.</summary>
  public void Dispose();

  /// <summary>Creates and returns a string representation of this instance for the current thread.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ThreadLocal` instance has been disposed.</exception>
  /// <exception cref="T:System.NullReferenceException">The `System.Threading.ThreadLocal.Value` for the current thread is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidOperationException">The initialization function attempted to reference `System.Threading.ThreadLocal.Value` recursively.</exception>
  /// <exception cref="T:System.MissingMemberException">No parameterless constructor is provided and no value factory is supplied.</exception>
  /// <returns>The result of calling `System.Object.ToString` on the `System.Threading.ThreadLocal.Value`.</returns>
  public string ToString();
}
