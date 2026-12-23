using System.Net;

/// <summary>The `System.Net.TransportContext` class provides additional context about the underlying transport layer.</summary>
public class TransportContext {

  /// <summary>Retrieves the requested channel binding.</summary>
  /// <param name="kind">The type of channel binding to retrieve.</param>
  /// <exception cref="T:System.NotSupportedException">`kind` is must be `System.Security.Authentication.ExtendedProtection.ChannelBindingKind.Endpoint` for use with the `System.Net.TransportContext` retrieved from the `System.Net.HttpListenerRequest.TransportContext` property.</exception>
  /// <returns>The requested `System.Security.Authentication.ExtendedProtection.ChannelBinding`, or `null` if the channel binding is not supported by the current transport or by the operating system.</returns>
  public ChannelBinding GetChannelBinding(ChannelBindingKind kind);
}
