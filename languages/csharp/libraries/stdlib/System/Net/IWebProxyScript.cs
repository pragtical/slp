using System.Net;

/// <summary>Provides the base interface to load and execute scripts for automatic proxy detection.</summary>
public interface IWebProxyScript {

  /// <summary>Closes a script.</summary>
  public void Close();

  /// <summary>Loads a script.</summary>
  /// <param name="scriptLocation">The URI that identifies the location of the proxy auto-configuration script.</param>
  /// <param name="script">The script content to load and prepare for execution.</param>
  /// <param name="helperType">The type that provides helper methods or services available to the script at runtime.</param>
  /// <returns>A `System.Boolean` indicating whether the script was successfully loaded.</returns>
  public bool Load(Uri scriptLocation, string script, Type helperType);

  /// <summary>Runs a script.</summary>
  /// <param name="url">The destination URL for which proxy information is requested.</param>
  /// <param name="host">The host name associated with the destination URL.</param>
  /// <returns>A `System.String` that describes how to connect to the destination, such as a proxy configuration directive (for example, `"DIRECT"` or `"PROXY host:port"`).</returns>
  public string Run(string url, string host);
}
