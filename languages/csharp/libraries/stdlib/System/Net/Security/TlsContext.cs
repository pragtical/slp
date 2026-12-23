using System.Net.Security;

/// <summary>Use `TlsContext` from `System.Net.Security.TlsContext`.</summary>
public class TlsContext {

  /// <summary>Call `TlsContext.CreateServer(options)` to obtain a `TlsContext` value.</summary>
  public static TlsContext CreateServer(SslServerAuthenticationOptions options);

  /// <summary>Call `TlsContext.CreateClient(options)` to obtain a `TlsContext` value.</summary>
  public static TlsContext CreateClient(SslClientAuthenticationOptions options);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}
