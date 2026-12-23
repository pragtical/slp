using System.Net.Sockets;

/// <summary>Represents a wrapper class for a socket handle.</summary>
public class SafeSocketHandle : SafeHandleMinusOneIsInvalid {

  /// <summary>Gets a value indicating whether the handle value is invalid.</summary>
  /// <returns>`true` if the handle value is invalid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Creates a `System.Net.Sockets.SafeSocketHandle`.</summary>
  public SafeSocketHandle();

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SafeSocketHandle` class.</summary>
  /// <param name="preexistingHandle">The pre-existing handle to use.</param>
  /// <param name="ownsHandle">`true` to reliably release the handle during the finalization phase; `false` to prevent reliable release (not recommended).</param>
  public SafeSocketHandle(IntPtr preexistingHandle, bool ownsHandle);
}
