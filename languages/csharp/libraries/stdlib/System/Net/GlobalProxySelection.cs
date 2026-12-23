using System.Net;

/// <summary>Contains a global default proxy instance for all HTTP requests.</summary>
public class GlobalProxySelection {

  /// <summary>Gets or sets the global HTTP proxy.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation was `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have permission for the requested operation.</exception>
  /// <returns>An `System.Net.IWebProxy` that every call to `System.Net.HttpWebRequest.GetResponse` uses.</returns>
  public static IWebProxy Select { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.GlobalProxySelection` class.</summary>
  public GlobalProxySelection();

  /// <summary>Returns an empty proxy instance.</summary>
  /// <returns>An `System.Net.IWebProxy` that contains no information.</returns>
  public static IWebProxy GetEmptyWebProxy();
}
