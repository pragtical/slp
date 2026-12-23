using System.Net;

/// <summary>Provides a container class for Internet host address information.</summary>
public class IPHostEntry {

  /// <summary>Gets or sets a list of IP addresses that are associated with a host.</summary>
  /// <returns>An array of type `System.Net.IPAddress` that contains IP addresses that resolve to the host names that are contained in the `System.Net.IPHostEntry.Aliases` property.</returns>
  public IPAddress[] AddressList { get; set; }

  /// <summary>Gets or sets a list of aliases that are associated with a host.</summary>
  /// <returns>An array of strings that contain DNS names that resolve to the IP addresses in the `System.Net.IPHostEntry.AddressList` property.</returns>
  public string[] Aliases { get; set; }

  /// <summary>Gets or sets the DNS name of the host.</summary>
  /// <returns>A string that contains the primary host name for the server.</returns>
  public string HostName { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.IPHostEntry` class.</summary>
  public IPHostEntry();
}
