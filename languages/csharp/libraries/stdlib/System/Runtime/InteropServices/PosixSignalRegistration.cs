using System.Runtime.InteropServices;

/// <summary>Handles a `System.Runtime.InteropServices.PosixSignal`.</summary>
public class PosixSignalRegistration {

  /// <summary>Registers a `handler` that is invoked when the `signal` occurs.</summary>
  /// <param name="signal">The signal to register for.</param>
  /// <param name="handler">The handler that gets invoked.</param>
  /// <exception cref="T:System.ArgumentNullException">`handler` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`signal` is not supported by the platform.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while setting up the signal handling or while installing the handler for the specified signal.</exception>
  /// <returns>A `System.Runtime.InteropServices.PosixSignalRegistration` instance that can be disposed to unregister the handler.</returns>
  public static PosixSignalRegistration Create(PosixSignal signal, Action<PosixSignalContext> handler);

  /// <summary>Unregisters the handler.</summary>
  public void Dispose();
}
