using System.Security.Authentication.ExtendedProtection;

/// <summary>The `System.Security.Authentication.ExtendedProtection.ChannelBinding` class encapsulates a pointer to the opaque data used to bind an authenticated transaction to a secure channel.</summary>
public class ChannelBinding : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>The `System.Security.Authentication.ExtendedProtection.ChannelBinding.Size` property gets the size, in bytes, of the channel binding token associated with the `System.Security.Authentication.ExtendedProtection.ChannelBinding` instance.</summary>
  /// <returns>The size, in bytes, of the channel binding token in the `System.Security.Authentication.ExtendedProtection.ChannelBinding` instance.</returns>
  public int Size { get; }
}
