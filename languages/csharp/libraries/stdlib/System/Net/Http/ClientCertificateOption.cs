using System.Net.Http;

/// <summary>Specifies how client certificates are provided.</summary>
public enum ClientCertificateOption {

  /// <summary>The application manually provides the client certificates to the `System.Net.Http.WebRequestHandler`. This value is the default.</summary>
  Manual,

  /// <summary>The `System.Net.Http.HttpClientHandler` will attempt to provide all available client certificates automatically.</summary>
  Automatic,
}
