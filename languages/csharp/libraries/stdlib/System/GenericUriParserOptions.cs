using System;

/// <summary>Specifies options for a `System.UriParser`.</summary>
public enum GenericUriParserOptions {

  /// <summary>The parser: requires an authority; converts backslashes into forward slashes; unescapes path dots, forward slashes, and back slashes; and removes trailing dots, empty segments, and dots-only segments.</summary>
  Default,

  /// <summary>The parser allows a registry-based authority.</summary>
  GenericAuthority,

  /// <summary>The parser allows a URI with no authority.</summary>
  AllowEmptyAuthority,

  /// <summary>The scheme does not define a user information part.</summary>
  NoUserInfo,

  /// <summary>The scheme does not define a port.</summary>
  NoPort,

  /// <summary>The scheme does not define a query part.</summary>
  NoQuery,

  /// <summary>The scheme does not define a fragment part.</summary>
  NoFragment,

  /// <summary>The parser does not convert back slashes into forward slashes.</summary>
  DontConvertPathBackslashes,

  /// <summary>The parser does not canonicalize the URI.</summary>
  DontCompressPath,

  /// <summary>The parser does not unescape path dots, forward slashes, or back slashes.</summary>
  DontUnescapePathDotsAndSlashes,

  /// <summary>The parser supports Internationalized Domain Name (IDN) parsing (IDN) of host names. Whether IDN is used is dictated by configuration values.</summary>
  Idn,

  /// <summary>The parser supports the parsing rules specified in RFC 3987 for International Resource Identifiers (IRI). Whether IRI is used is dictated by configuration values.</summary>
  IriParsing,
}
