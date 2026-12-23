using System.Threading;

/// <summary>Provides support for spin-based waiting.</summary>
public struct SpinWait {

  /// <summary>Gets the number of times `System.Threading.SpinWait.SpinOnce` has been called on this instance.</summary>
  /// <returns>Returns an integer that represents the number of times `System.Threading.SpinWait.SpinOnce` has been called on this instance.</returns>
  public int Count { get; }

  /// <summary>Gets whether the next call to `System.Threading.SpinWait.SpinOnce` will yield the processor, triggering a forced context switch.</summary>
  /// <returns>Whether the next call to `System.Threading.SpinWait.SpinOnce` will yield the processor, triggering a forced context switch.</returns>
  public bool NextSpinWillYield { get; }

  /// <summary>Resets the spin counter.</summary>
  public void Reset();

  /// <summary>Performs a single spin.</summary>
  public void SpinOnce();

  /// <summary>Performs a single spin and calls `System.Threading.Thread.Sleep(System.Int32)` after a minimum spin count.</summary>
  /// <param name="sleep1Threshold">A minimum spin count after which `Thread.Sleep(1)` may be used. A value of -1 disables the use of `Thread.Sleep(1)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sleep1Threshold` is less than -1.</exception>
  public void SpinOnce(int sleep1Threshold);

  /// <summary>Spins until the specified condition is satisfied.</summary>
  /// <param name="condition">A delegate to be executed over and over until it returns true.</param>
  /// <exception cref="T:System.ArgumentNullException">The `condition` argument is null.</exception>
  public static void SpinUntil(Func<bool> condition);

  /// <summary>Spins until the specified condition is satisfied or until the specified timeout is expired.</summary>
  /// <param name="condition">A delegate to be executed over and over until it returns true.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `condition` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <returns>`true` if the condition is satisfied within the timeout; otherwise, false.</returns>
  public static bool SpinUntil(Func<bool> condition, int millisecondsTimeout);

  /// <summary>Spins until the specified condition is satisfied or until the specified timeout is expired.</summary>
  /// <param name="condition">A delegate to be executed over and over until it returns true.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a TimeSpan that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `condition` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- timeout is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the condition is satisfied within the timeout; otherwise, false.</returns>
  public static bool SpinUntil(Func<bool> condition, TimeSpan timeout);
}
