using System.Runtime.InteropServices;

/// <summary>Provides data for a `System.Runtime.InteropServices.PosixSignalRegistration` event.</summary>
public class PosixSignalContext {

  /// <summary>Gets or sets a value that indicates whether to cancel the default handling of the signal. The default is `false`.</summary>
  public bool Cancel { get; set; }

  /// <summary>Gets the signal that occurred.</summary>
  public PosixSignal Signal { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.PosixSignalContext` class.</summary>
  /// <param name="signal">The signal that occurred.</param>
  public PosixSignalContext(PosixSignal signal);
}
