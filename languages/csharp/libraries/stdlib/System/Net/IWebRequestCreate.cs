using System.Net;

/// <summary>Provides the base interface for creating `System.Net.WebRequest` instances.</summary>
public interface IWebRequestCreate {

  /// <summary>Creates a `System.Net.WebRequest` instance.</summary>
  /// <param name="uri">The uniform resource identifier (URI) of the Web resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `uri` is not supported by this `System.Net.IWebRequestCreate` instance.</exception>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">The URI specified in `uri` is not a valid URI. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>A `System.Net.WebRequest` instance.</returns>
  public WebRequest Create(Uri uri);
}
