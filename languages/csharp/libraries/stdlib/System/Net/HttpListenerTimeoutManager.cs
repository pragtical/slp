using System.Net;

/// <summary>The timeout manager to use for an `System.Net.HttpListener` object.</summary>
public class HttpListenerTimeoutManager {

  /// <summary>Gets or sets the time allowed for the `System.Net.HttpListener` to drain the entity body on a Keep-Alive connection.</summary>
  /// <returns>The time allowed for the `System.Net.HttpListener` to drain the entity body on a Keep-Alive connection.</returns>
  public TimeSpan DrainEntityBody { get; set; }

  /// <summary>Gets or sets the time allowed for the request entity body to arrive.</summary>
  /// <returns>The time allowed for the request entity body to arrive.</returns>
  public TimeSpan EntityBody { get; set; }

  /// <summary>Gets or sets the time allowed for the `System.Net.HttpListener` to parse the request header.</summary>
  /// <returns>The time allowed for the `System.Net.HttpListener` to parse the request header.</returns>
  public TimeSpan HeaderWait { get; set; }

  /// <summary>Gets or sets the time allowed for an idle connection.</summary>
  /// <returns>The time allowed for an idle connection.</returns>
  public TimeSpan IdleConnection { get; set; }

  /// <summary>Gets or sets the minimum send rate, in bytes-per-second, for the response.</summary>
  /// <returns>The minimum send rate, in bytes-per-second, for the response.</returns>
  public long MinSendBytesPerSecond { get; set; }

  /// <summary>Gets or sets the time allowed for the request to remain in the request queue before the `System.Net.HttpListener` picks it up.</summary>
  /// <returns>The time allowed for the request to remain in the request queue before the `System.Net.HttpListener` picks it up.</returns>
  public TimeSpan RequestQueue { get; set; }
}
