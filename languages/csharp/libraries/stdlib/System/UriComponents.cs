using System;

/// <summary>Specifies the parts of a `System.Uri`.</summary>
public enum UriComponents {

  /// <summary>The complete `System.Uri` context that is needed for Uri Serializers. The context includes the IPv6 scope.</summary>
  SerializationInfoString,

  /// <summary>The `System.Uri.Scheme` data.</summary>
  Scheme,

  /// <summary>The `System.Uri.UserInfo` data.</summary>
  UserInfo,

  /// <summary>The `System.Uri.Host` data.</summary>
  Host,

  /// <summary>The `System.Uri.Port` data.</summary>
  Port,

  /// <summary>The `System.Uri.Scheme`, `System.Uri.Host`, and `System.Uri.Port` data.</summary>
  SchemeAndServer,

  /// <summary>The `System.Uri.LocalPath` data.</summary>
  Path,

  /// <summary>The `System.Uri.Query` data.</summary>
  Query,

  /// <summary>The `System.Uri.LocalPath` and `System.Uri.Query` data. Also see `System.Uri.PathAndQuery`.</summary>
  PathAndQuery,

  /// <summary>The `System.Uri.Scheme`, `System.Uri.Host`, `System.Uri.Port`, `System.Uri.LocalPath`, and `System.Uri.Query` data.</summary>
  HttpRequestUrl,

  /// <summary>The `System.Uri.Fragment` data.</summary>
  Fragment,

  /// <summary>The `System.Uri.Scheme`, `System.Uri.UserInfo`, `System.Uri.Host`, `System.Uri.Port`, `System.Uri.LocalPath`, `System.Uri.Query`, and `System.Uri.Fragment` data.</summary>
  AbsoluteUri,

  /// <summary>The `System.Uri.Port` data. If no port data is in the `System.Uri` and a default port has been assigned to the `System.Uri.Scheme`, the default port is returned. If there is no default port, -1 is returned.</summary>
  StrongPort,

  /// <summary>The `System.Uri.Host` and `System.Uri.Port` data. If no port data is in the Uri and a default port has been assigned to the `System.Uri.Scheme`, the default port is returned. If there is no default port, -1 is returned.</summary>
  HostAndPort,

  /// <summary>The `System.Uri.UserInfo`, `System.Uri.Host`, and `System.Uri.Port` data. If no port data is in the `System.Uri` and a default port has been assigned to the `System.Uri.Scheme`, the default port is returned. If there is no default port, -1 is returned.</summary>
  StrongAuthority,

  /// <summary>The normalized form of the `System.Uri.Host`.</summary>
  NormalizedHost,

  /// <summary>Specifies that the delimiter should be included.</summary>
  KeepDelimiter,
}
