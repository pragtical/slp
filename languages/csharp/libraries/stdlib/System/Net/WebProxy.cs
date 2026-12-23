using System.Net;

/// <summary>Contains HTTP proxy settings for the `System.Net.Http.HttpClient` class.</summary>
public class WebProxy {

  /// <summary>Gets or sets the address of the proxy server.</summary>
  public Uri Address { get; set; }

  /// <summary>Gets or sets an `System.Collections.ArrayList` of addresses that do not use the proxy server.</summary>
  public ArrayList BypassArrayList { get; }

  /// <summary>Gets or sets an array of addresses that do not use the proxy server.</summary>
  public string[] BypassList { get; set; }

  /// <summary>Gets or sets a value that indicates whether to bypass the proxy server for local addresses.</summary>
  public bool BypassProxyOnLocal { get; set; }

  /// <summary>Gets or sets the credentials to submit to the proxy server for authentication.</summary>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets or sets a value that controls whether the `System.Net.CredentialCache.DefaultCredentials` are sent with requests.</summary>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Initializes an empty instance of the `System.Net.WebProxy` class.</summary>
  public WebProxy();

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified URI.</summary>
  /// <param name="Address">The URI of the proxy server.</param>
  /// <exception cref="T:System.UriFormatException">`Address` is an invalid URI.</exception>
  public WebProxy(string Address);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified URI and bypass setting.</summary>
  /// <param name="Address">The URI of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  /// <exception cref="T:System.UriFormatException">`Address` is an invalid URI.</exception>
  public WebProxy(string Address, bool BypassOnLocal);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified URI, bypass setting, and list of URIs to bypass.</summary>
  /// <param name="Address">The URI of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  /// <param name="BypassList">An array of regular expression strings that contain the URIs of the servers to bypass.</param>
  /// <exception cref="T:System.UriFormatException">`Address` is an invalid URI.</exception>
  public WebProxy(string Address, bool BypassOnLocal, string[] BypassList);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified URI, bypass setting, list of URIs to bypass, and credentials.</summary>
  /// <param name="Address">The URI of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  /// <param name="BypassList">An array of regular expression strings that contains the URIs of the servers to bypass.</param>
  /// <param name="Credentials">An `System.Net.ICredentials` instance to submit to the proxy server for authentication.</param>
  /// <exception cref="T:System.UriFormatException">`Address` is an invalid URI.</exception>
  public WebProxy(string Address, bool BypassOnLocal, string[] BypassList, ICredentials Credentials);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified host and port number.</summary>
  /// <param name="Host">The name of the proxy host.</param>
  /// <param name="Port">The port number on `Host` to use.</param>
  /// <exception cref="T:System.UriFormatException">The URI formed by combining `Host` and `Port` is not a valid URI.</exception>
  public WebProxy(string Host, int Port);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class from the specified `System.Uri` instance.</summary>
  /// <param name="Address">The address of the proxy server.</param>
  public WebProxy(Uri Address);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the `System.Uri` instance and bypass setting.</summary>
  /// <param name="Address">A `System.Uri` instance that contains the address of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  public WebProxy(Uri Address, bool BypassOnLocal);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified `System.Uri` instance, bypass setting, and list of URIs to bypass.</summary>
  /// <param name="Address">A `System.Uri` instance that contains the address of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  /// <param name="BypassList">An array of regular expression strings that contains the URIs of the servers to bypass.</param>
  public WebProxy(Uri Address, bool BypassOnLocal, string[] BypassList);

  /// <summary>Initializes a new instance of the `System.Net.WebProxy` class with the specified `System.Uri` instance, bypass setting, list of URIs to bypass, and credentials.</summary>
  /// <param name="Address">A `System.Uri` instance that contains the address of the proxy server.</param>
  /// <param name="BypassOnLocal">`true` to bypass the proxy for local addresses; otherwise, `false`.</param>
  /// <param name="BypassList">An array of regular expression strings that contains the URIs of the servers to bypass.</param>
  /// <param name="Credentials">An `System.Net.ICredentials` instance to submit to the proxy server for authentication.</param>
  public WebProxy(Uri Address, bool BypassOnLocal, string[] BypassList, ICredentials Credentials);

  /// <summary>Returns the proxy information configured by the system.</summary>
  /// <returns>A `System.Net.WebProxy` instance that contains the nondynamic proxy settings from Internet options.</returns>
  /// <exception cref="T:System.PlatformNotSupportedException">This method is not supported on .NET Core and will always throw `System.PlatformNotSupportedException`.</exception>
  public static WebProxy GetDefaultProxy();

  /// <summary>Returns the URI of a proxy.</summary>
  /// <param name="destination">The `System.Uri` instance of the requested Internet resource.</param>
  /// <returns>The `System.Uri` instance of the Internet resource, if the resource is on the bypass list; otherwise, the `System.Uri` instance of the proxy.</returns>
  /// <exception cref="T:System.ArgumentNullException">The `destination` parameter is `null`.</exception>
  public Uri GetProxy(Uri destination);

  /// <summary>Indicates whether to use the proxy server for the specified host.</summary>
  /// <param name="host">The `System.Uri` instance of the host to check for proxy use.</param>
  /// <returns>`true` if the proxy server should not be used for `host`; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is `null`.</exception>
  public bool IsBypassed(Uri host);
}
