using System.Net;

/// <summary>Defines the HTTP version numbers that are supported by the `System.Net.HttpWebRequest` and `System.Net.HttpWebResponse` classes.</summary>
public class HttpVersion {

  /// <summary>Defines a `System.Version` instance for an unknown HTTP version.</summary>
  public static Version Unknown;

  /// <summary>Defines a `System.Version` instance for HTTP 1.0.</summary>
  public static Version Version10;

  /// <summary>Defines a `System.Version` instance for HTTP 1.1.</summary>
  public static Version Version11;

  /// <summary>Defines a `System.Version` instance for HTTP 2.0.</summary>
  public static Version Version20;

  /// <summary>Defines a `System.Version` instance for HTTP 3.0.</summary>
  public static Version Version30;
}
