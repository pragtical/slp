using System;

/// <summary>Parses a new URI scheme. This is an abstract class.</summary>
public class UriParser {

  /// <summary>Indicates whether the parser for a scheme is registered.</summary>
  /// <param name="schemeName">The scheme name to check.</param>
  /// <exception cref="T:System.ArgumentNullException">The `schemeName` parameter is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `schemeName` parameter is not valid.</exception>
  /// <returns>`true` if `schemeName` has been registered; otherwise, `false`.</returns>
  public static bool IsKnownScheme(string schemeName);

  /// <summary>Associates a scheme and port number with a `System.UriParser`.</summary>
  /// <param name="uriParser">The URI parser to register.</param>
  /// <param name="schemeName">The name of the scheme that is associated with this parser.</param>
  /// <param name="defaultPort">The default port number for the specified scheme.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriParser` parameter is null -or- `schemeName` parameter is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`schemeName` parameter is not valid -or- `defaultPort` parameter is not valid. The `defaultPort` parameter is less than -1 or greater than 65,534.</exception>
  public static void Register(UriParser uriParser, string schemeName, int defaultPort);
}
