using System.Threading;

/// <summary>Encapsulates and propagates the host execution context across threads.</summary>
public class HostExecutionContext {

  /// <summary>Initializes a new instance of the `System.Threading.HostExecutionContext` class.</summary>
  public HostExecutionContext();

  /// <summary>Initializes a new instance of the `System.Threading.HostExecutionContext` class using the specified state.</summary>
  /// <param name="state">An object representing the host execution context state.</param>
  public HostExecutionContext(object state);

  /// <summary>Creates a copy of the current host execution context.</summary>
  /// <returns>A `System.Threading.HostExecutionContext` object representing the host context for the current thread.</returns>
  public HostExecutionContext CreateCopy();

  /// <summary>Releases all resources used by the current instance of the `System.Threading.HostExecutionContext` class.</summary>
  public void Dispose();

  /// <summary>When overridden in a derived class, releases the unmanaged resources used by the `System.Threading.WaitHandle`, and optionally releases the managed resources.</summary>
  /// <param name="disposing">`true` to release both managed and unmanaged resources; `false` to release only unmanaged resources.</param>
  public void Dispose(bool disposing);
}
