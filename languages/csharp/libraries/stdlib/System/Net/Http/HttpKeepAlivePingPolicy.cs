using System.Net.Http;

/// <summary>Specifies when the HTTP/2 ping frame is sent on an idle connection.</summary>
public enum HttpKeepAlivePingPolicy {

  /// <summary>Sends a keep alive ping only when there are active streams on the connection.</summary>
  WithActiveRequests,

  /// <summary>Sends a keep alive ping for the whole lifetime of the connection.</summary>
  Always,
}
