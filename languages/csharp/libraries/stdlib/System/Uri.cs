using System;

/// <summary>Provides an object representation of a uniform resource identifier (URI) and easy access to the parts of the URI.</summary>
public class Uri {

  /// <summary>Specifies the characters that separate the communication protocol scheme from the address portion of the URI. This field is read-only.</summary>
  public static string SchemeDelimiter;

  /// <summary>Read `Uri.UriSchemeData` as a `string` value.</summary>
  public static string UriSchemeData;

  /// <summary>Specifies that the URI is a pointer to a file. This field is read-only.</summary>
  public static string UriSchemeFile;

  /// <summary>Specifies that the URI is accessed through the File Transfer Protocol (FTP). This field is read-only.</summary>
  public static string UriSchemeFtp;

  /// <summary>Specifies that the URI is accessed through the File Transfer Protocol Secure (FTPS). This field is read-only.</summary>
  public static string UriSchemeFtps;

  /// <summary>Specifies that the URI is accessed through the Gopher protocol. This field is read-only.</summary>
  public static string UriSchemeGopher;

  /// <summary>Specifies that the URI is accessed through the Hypertext Transfer Protocol (HTTP). This field is read-only.</summary>
  public static string UriSchemeHttp;

  /// <summary>Specifies that the URI is accessed through the Secure Hypertext Transfer Protocol (HTTPS). This field is read-only.</summary>
  public static string UriSchemeHttps;

  /// <summary>Specifies that the URI is an email address and is accessed through the Simple Mail Transport Protocol (SMTP). This field is read-only.</summary>
  public static string UriSchemeMailto;

  /// <summary>Specifies that the URI is accessed through the NetPipe scheme used by Windows Communication Foundation (WCF). This field is read-only.</summary>
  public static string UriSchemeNetPipe;

  /// <summary>Specifies that the URI is accessed through the NetTcp scheme used by Windows Communication Foundation (WCF). This field is read-only.</summary>
  public static string UriSchemeNetTcp;

  /// <summary>Specifies that the URI is an Internet news group and is accessed through the Network News Transport Protocol (NNTP). This field is read-only.</summary>
  public static string UriSchemeNews;

  /// <summary>Specifies that the URI is an Internet news group and is accessed through the Network News Transport Protocol (NNTP). This field is read-only.</summary>
  public static string UriSchemeNntp;

  /// <summary>Specifies that the URI is accessed through the SSH File Transfer Protocol (SFTP). This field is read-only.</summary>
  public static string UriSchemeSftp;

  /// <summary>Specifies that the URI is accessed through the Secure Socket Shell protocol (SSH). This field is read-only.</summary>
  public static string UriSchemeSsh;

  /// <summary>Specifies that the URI is accessed through the Telnet protocol. This field is read-only.</summary>
  public static string UriSchemeTelnet;

  /// <summary>Specifies that the URI is accessed through the WebSocket protocol (WS). This field is read-only.</summary>
  public static string UriSchemeWs;

  /// <summary>Specifies that the URI is accessed through the WebSocket Secure protocol (WSS). This field is read-only.</summary>
  public static string UriSchemeWss;

  /// <summary>Gets the absolute path of the URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The absolute path to the resource.</returns>
  public string AbsolutePath { get; }

  /// <summary>Gets the absolute URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The entire URI.</returns>
  public string AbsoluteUri { get; }

  /// <summary>Gets the Domain Name System (DNS) host name or IP address and the port number for a server.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The authority component of the URI represented by this instance.</returns>
  public string Authority { get; }

  /// <summary>Gets a host name that, after being unescaped if necessary, is safe to use for DNS resolution.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The host part of the URI in a format suitable for DNS resolution; or the original host string, if it is already suitable for resolution.</returns>
  public string DnsSafeHost { get; }

  /// <summary>Gets the escaped URI fragment, including the leading '#' character if not empty.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>URI fragment information.</returns>
  public string Fragment { get; }

  /// <summary>Gets the host component of this instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The host name. This is usually the DNS host name or IP address of the server.</returns>
  public string Host { get; }

  /// <summary>Gets the type of the host name specified in the URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>A member of the `System.UriHostNameType` enumeration.</returns>
  public UriHostNameType HostNameType { get; }

  /// <summary>Gets the RFC 3490 compliant International Domain Name of the host, using Punycode as appropriate. This string, after being unescaped if necessary, is safe to use for DNS resolution.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The hostname, formatted with Punycode according to the IDN standard.</returns>
  public string IdnHost { get; }

  /// <summary>Gets a value that indicates whether the `System.Uri` instance is absolute.</summary>
  /// <returns>`true` if the `System.Uri` instance is absolute; otherwise, `false`.</returns>
  public bool IsAbsoluteUri { get; }

  /// <summary>Gets a value that indicates whether the port value of the URI is the default for this scheme.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>`true` if the value in the `System.Uri.Port` property is the default port for this scheme; otherwise, `false`.</returns>
  public bool IsDefaultPort { get; }

  /// <summary>Gets a value that indicates whether the specified `System.Uri` is a file URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>`true` if the `System.Uri` is a file URI; otherwise, `false`.</returns>
  public bool IsFile { get; }

  /// <summary>Gets a value that indicates whether the specified `System.Uri` references the local host.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>`true` if this `System.Uri` references the local host; otherwise, `false`.</returns>
  public bool IsLoopback { get; }

  /// <summary>Gets a value that indicates whether the specified `System.Uri` is a universal naming convention (UNC) path.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>`true` if the `System.Uri` is a UNC path; otherwise, `false`.</returns>
  public bool IsUnc { get; }

  /// <summary>Gets a local operating-system representation of a file name.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The local operating-system representation of a file name.</returns>
  public string LocalPath { get; }

  /// <summary>Gets the original URI string that was passed to the `System.Uri` constructor.</summary>
  /// <returns>The exact URI specified when this instance was constructed; otherwise, `System.String.Empty`.</returns>
  public string OriginalString { get; }

  /// <summary>Gets the `System.Uri.AbsolutePath` and `System.Uri.Query` properties separated by a question mark (?).</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The `System.Uri.AbsolutePath` and `System.Uri.Query` properties separated by a question mark (?).</returns>
  public string PathAndQuery { get; }

  /// <summary>Gets the port number of this URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The port number for this URI.</returns>
  public int Port { get; }

  /// <summary>Gets any query information included in the specified URI, including the leading '?' character if not empty.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>Any query information included in the specified URI.</returns>
  public string Query { get; }

  /// <summary>Gets the scheme name for this URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The scheme for this URI, converted to lowercase.</returns>
  public string Scheme { get; }

  /// <summary>Gets an array containing the path segments that make up the specified URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The path segments that make up the specified URI.</returns>
  public string[] Segments { get; }

  /// <summary>Gets a value that indicates whether the URI string was completely escaped before the `System.Uri` instance was created.</summary>
  /// <returns>`true` if the `dontEscape` parameter was set to `true` when the `System.Uri` instance was created; otherwise, `false`.</returns>
  public bool UserEscaped { get; }

  /// <summary>Gets the user name, password, or other user-specific information associated with the specified URI.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>The user information associated with the URI. The returned value does not include the '@' character reserved for delimiting the user information part of the URI.</returns>
  public string UserInfo { get; }

  /// <summary>Initializes a new instance of the `System.Uri` class with the specified URI.</summary>
  /// <param name="uriString">A string that identifies the resource to be represented by the `System.Uri` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriString` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead. `uriString` is empty. -or- The scheme specified in `uriString` is not correctly formed. See `System.Uri.CheckSchemeName(System.String)`. -or- `uriString` contains too many slashes. -or- The password, host name, file name, or user name specified in `uriString` is not valid. -or- The host or authority name specified in `uriString` is terminated by backslashes. -or- The port number specified in `uriString` is not valid or can't be parsed. -or- The length of `uriString` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in `uriString` exceeds 1023 characters. -or- There's an invalid character sequence in `uriString`. -or- The MS-DOS path specified in `uriString` doesn't start with c:\\.</exception>
  public Uri(string uriString);

  /// <summary>Initializes a new instance of the `System.Uri` class with the specified URI, with explicit control of character escaping.</summary>
  /// <param name="uriString">A string that identifies the resource to be represented by the `System.Uri` instance. Note that an IPv6 address in string form must be enclosed within brackets. For example, "http://[2607:f8b0:400d:c06::69]".</param>
  /// <param name="dontEscape">`true` if `uriString` is completely escaped; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriString` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">`uriString` is empty or contains only spaces. -or- The scheme specified in `uriString` is not valid. -or- `uriString` contains too many slashes. -or- The password, host name, file name, or user name specified in `uriString` is not valid. -or- The host or authority name specified in `uriString` is terminated by backslashes. -or- The port number specified in `uriString` is not valid or can't be parsed. -or- The length of `uriString` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in `uriString` exceeds 1023 characters. -or- There is an invalid character sequence in `uriString`. -or- The MS-DOS path specified in `uriString` doesn't start with c:\\.</exception>
  public Uri(string uriString, bool dontEscape);

  /// <summary>Initializes a new instance of the `System.Uri` class with the specified URI and additional `System.UriCreationOptions`.</summary>
  /// <param name="uriString">A string that identifies the resource to be represented by the `System.Uri` instance.</param>
  /// <param name="creationOptions">Options that control how the `System.Uri` is created and behaves.</param>
  public Uri(string uriString, in UriCreationOptions creationOptions);

  /// <summary>Initializes a new instance of the `System.Uri` class with the specified URI. This constructor allows you to specify if the URI string is a relative URI, absolute URI, or is indeterminate.</summary>
  /// <param name="uriString">A string that identifies the resource to be represented by the `System.Uri` instance.</param>
  /// <param name="uriKind">Specifies whether the URI string is a relative URI, absolute URI, or is indeterminate.</param>
  /// <exception cref="T:System.ArgumentException">`uriKind` is invalid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`uriString` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead. `uriString` contains a relative URI and `uriKind` is `System.UriKind.Absolute`. or `uriString` contains an absolute URI and `uriKind` is `System.UriKind.Relative`. or `uriString` is empty. -or- The scheme specified in `uriString` is not correctly formed. See `System.Uri.CheckSchemeName(System.String)`. -or- `uriString` contains too many slashes. -or- The password, host name, file name, or user name specified in `uriString` is not valid. -or- The host or authority name specified in `uriString` is terminated by backslashes. -or- The port number specified in `uriString` is not valid or cannot be parsed. -or- The length of `uriString` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in `uriString` exceeds 1023 characters. -or- There is an invalid character sequence in `uriString`. -or- The MS-DOS path specified in `uriString` doesn't start with c:\\.</exception>
  public Uri(string uriString, UriKind uriKind);

  /// <summary>Initializes a new instance of the `System.Uri` class based on the specified base URI and relative URI string.</summary>
  /// <param name="baseUri">The base URI.</param>
  /// <param name="relativeUri">The relative URI to add to the base URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`baseUri` is not an absolute `System.Uri` instance.</exception>
  /// <exception cref="T:System.UriFormatException">Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead. The URI formed by combining `baseUri` and `relativeUri` is empty or contains only spaces. -or- The scheme specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The URI formed by combining `baseUri` and `relativeUri` contains too many slashes. -or- The password, host name, file name, or user name specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The host or authority name specified in the URI formed by combining `baseUri` and `relativeUri` is terminated by backslashes. -or- The port number specified in the URI formed by combining `baseUri` and `relativeUri` is not valid or cannot be parsed. -or- The length of the URI formed by combining `baseUri` and `relativeUri` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in the URI formed by combining `baseUri` and `relativeUri` exceeds 1023 characters. -or- There is an invalid character sequence in the URI formed by combining `baseUri` and `relativeUri`. -or- The MS-DOS path specified in `baseUri` doesn't start with c:\\.</exception>
  public Uri(Uri baseUri, string relativeUri);

  /// <summary>Initializes a new instance of the `System.Uri` class based on the specified base and relative URIs, with explicit control of character escaping.</summary>
  /// <param name="baseUri">The base URI.</param>
  /// <param name="relativeUri">The relative URI to add to the base URI.</param>
  /// <param name="dontEscape">`true` if `baseUri` and `relativeUri` are completely escaped; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`baseUri` is not an absolute `System.Uri` instance.</exception>
  /// <exception cref="T:System.UriFormatException">The URI formed by combining `baseUri` and `relativeUri` is empty or contains only spaces. -or- The scheme specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The URI formed by combining `baseUri` and `relativeUri` contains too many slashes. -or- The password, host name, file name, or user name specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The host or authority name specified in the URI formed by combining `baseUri` and `relativeUri` is terminated by backslashes. -or- The port number specified in the URI formed by combining `baseUri` and `relativeUri` is not valid or cannot be parsed. -or- The length of the URI formed by combining `baseUri` and `relativeUri` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in the URI formed by combining `baseUri` and `relativeUri` exceeds 1023 characters. -or- There is an invalid character sequence in the URI formed by combining `baseUri` and `relativeUri`. -or- The MS-DOS path specified in `baseUri` doesn't start with c:\\.</exception>
  public Uri(Uri baseUri, string relativeUri, bool dontEscape);

  /// <summary>Initializes a new instance of the `System.Uri` class based on the combination of a specified base `System.Uri` instance and a relative `System.Uri` instance.</summary>
  /// <param name="baseUri">An absolute `System.Uri` that is the base for the new `System.Uri` instance.</param>
  /// <param name="relativeUri">A relative `System.Uri` instance that is combined with `baseUri`.</param>
  /// <exception cref="T:System.ArgumentException">`baseUri` is not an absolute `System.Uri` instance.</exception>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`baseUri` is not an absolute `System.Uri` instance.</exception>
  /// <exception cref="T:System.UriFormatException">Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead. The URI formed by combining `baseUri` and `relativeUri` is empty or contains only spaces. -or- The scheme specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The URI formed by combining `baseUri` and `relativeUri` contains too many slashes. -or- The password, host name, file name, or user name specified in the URI formed by combining `baseUri` and `relativeUri` is not valid. -or- The host or authority name specified in the URI formed by combining `baseUri` and `relativeUri` is terminated by backslashes. -or- The port number specified in the URI formed by combining `baseUri` and `relativeUri` is not valid or cannot be parsed. -or- The length of the URI formed by combining `baseUri` and `relativeUri` exceeds 65519 characters (.NET 9 and earlier versions only). -or- The length of the scheme specified in the URI formed by combining `baseUri` and `relativeUri` exceeds 1023 characters. -or- There is an invalid character sequence in the URI formed by combining `baseUri` and `relativeUri`. -or- The MS-DOS path specified in `baseUri` doesn't start with c:\\.</exception>
  public Uri(Uri baseUri, Uri relativeUri);

  /// <summary>Determines whether the specified host name is a valid DNS name.</summary>
  /// <param name="name">The host name to validate. This can be an IPv4 or IPv6 address or an Internet host name.</param>
  /// <returns>The type of the host name. If the type of the host name cannot be determined or if the host name is `null` or a zero-length string, this method returns `System.UriHostNameType.Unknown`.</returns>
  public static UriHostNameType CheckHostName(string name);

  /// <summary>Determines whether the specified scheme name is valid.</summary>
  /// <param name="schemeName">The scheme name to validate.</param>
  /// <returns>`true` if the scheme name is valid; otherwise, `false`.</returns>
  public static bool CheckSchemeName(string schemeName);

  /// <summary>Compares the specified parts of two URIs using the specified comparison rules.</summary>
  /// <param name="uri1">The first URI.</param>
  /// <param name="uri2">The second URI.</param>
  /// <param name="partsToCompare">A bitwise combination of the `System.UriComponents` values that specifies the parts of `uri1` and `uri2` to compare.</param>
  /// <param name="compareFormat">One of the enumeration values that specifies the character escaping used when the URI components are compared.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the culture, case, and sort rules for the comparison.</param>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>A value that indicates the lexical relationship between the compared `System.Uri` components. ``` Value`` Meaning```` Less than zero```uri1` is less than `uri2`.```` Zero```uri1` equals `uri2`.```` Greater than zero```uri1` is greater than `uri2`.```</returns>
  public static int Compare(Uri uri1, Uri uri2, UriComponents partsToCompare, UriFormat compareFormat, StringComparison comparisonType);

  /// <summary>Compares two `System.Uri` instances for equality.</summary>
  /// <param name="comparand">The URI or a URI identifier to compare with the current instance.</param>
  /// <returns>`true` if the two instances represent the same URI; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Compares two `System.Uri` instances for equality.</summary>
  /// <param name="other">The `System.Uri` to compare to this instance.</param>
  /// <returns>`true` if the two instances represent the same URI; otherwise, `false`.</returns>
  public bool Equals(Uri other);

  /// <summary>Converts a span to its escaped representation.</summary>
  /// <param name="charsToEscape">The span to escape.</param>
  /// <returns>The escaped representation of `charsToEscape`.</returns>
  public static string EscapeDataString(ReadOnlySpan<char> charsToEscape);

  /// <summary>Converts a string to its escaped representation.</summary>
  /// <param name="stringToEscape">The string to escape.</param>
  /// <exception cref="T:System.ArgumentNullException">`stringToEscape` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">.NET Framework only: The length of `stringToEscape` exceeds 32766 characters.</exception>
  /// <returns>The escaped representation of `stringToEscape`.</returns>
  public static string EscapeDataString(string stringToEscape);

  /// <summary>Converts a URI string to its escaped representation.</summary>
  /// <param name="stringToEscape">The string to escape.</param>
  /// <exception cref="T:System.ArgumentNullException">`stringToEscape` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">.NET Framework only: The length of `stringToEscape` exceeds 32766 characters.</exception>
  /// <returns>The escaped representation of `stringToEscape`.</returns>
  public static string EscapeUriString(string stringToEscape);

  /// <summary>Gets the decimal value of a hexadecimal digit.</summary>
  /// <param name="digit">The hexadecimal digit (0-9, a-f, A-F) to convert.</param>
  /// <exception cref="T:System.ArgumentException">`digit` is not a valid hexadecimal digit (0-9, a-f, A-F).</exception>
  /// <returns>A number from 0 to 15 that corresponds to the specified hexadecimal digit.</returns>
  public static int FromHex(char digit);

  /// <summary>Gets the specified components of the current instance using the specified escaping for special characters.</summary>
  /// <param name="components">A bitwise combination of the `System.UriComponents` values that specifies which parts of the current instance to return to the caller.</param>
  /// <param name="format">One of the enumeration values that controls how special characters are escaped.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`components` is not a combination of valid `System.UriComponents` values.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Uri` is not an absolute URI. Relative URIs cannot be used with this method.</exception>
  /// <returns>The components of the current instance.</returns>
  public string GetComponents(UriComponents components, UriFormat format);

  /// <summary>Gets the hash code for the URI.</summary>
  /// <returns>The hash value generated for this URI.</returns>
  public int GetHashCode();

  /// <summary>Gets the specified portion of a `System.Uri` instance.</summary>
  /// <param name="part">One of the enumeration values that specifies the end of the URI portion to return.</param>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Uri` instance is not an absolute instance.</exception>
  /// <exception cref="T:System.ArgumentException">The specified `part` is not valid.</exception>
  /// <returns>The specified portion of the `System.Uri` instance.</returns>
  public string GetLeftPart(UriPartial part);

  /// <summary>Converts a specified character into its hexadecimal equivalent.</summary>
  /// <param name="character">The character to convert to hexadecimal representation.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`character` is greater than 255.</exception>
  /// <returns>The hexadecimal representation of the specified character.</returns>
  public static string HexEscape(char character);

  /// <summary>Converts a specified hexadecimal representation of a character to the character.</summary>
  /// <param name="pattern">The hexadecimal representation of a character.</param>
  /// <param name="index">The location in `pattern` where the hexadecimal representation of a character begins.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to the number of characters in `pattern`.</exception>
  /// <returns>The character represented by the hexadecimal encoding at position `index`. If the character at `index` is not hexadecimal encoded, the character at `index` is returned. The value of `index` is incremented to point to the character following the one returned.</returns>
  public static char HexUnescape(string pattern, ref int index);

  /// <summary>Determines whether the current `System.Uri` instance is a base of the specified `System.Uri` instance.</summary>
  /// <param name="uri">The specified URI to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <returns>`true` if the current `System.Uri` instance is a base of `uri`; otherwise, `false`.</returns>
  public bool IsBaseOf(Uri uri);

  /// <summary>Determines whether a specified character is a valid hexadecimal digit.</summary>
  /// <param name="character">The character to validate.</param>
  /// <returns>`true` if the character is a valid hexadecimal digit; otherwise, `false`.</returns>
  public static bool IsHexDigit(char character);

  /// <summary>Determines whether a character in a string is hexadecimal encoded.</summary>
  /// <param name="pattern">The string to check.</param>
  /// <param name="index">The location in `pattern` to check for hexadecimal encoding.</param>
  /// <returns>`true` if `pattern` is hexadecimal encoded at the specified location; otherwise, `false`.</returns>
  public static bool IsHexEncoding(string pattern, int index);

  /// <summary>Indicates whether the string used to construct this `System.Uri` was well-formed and does not require further escaping.</summary>
  /// <returns>`true` if the string was well-formed; otherwise, `false`.</returns>
  public bool IsWellFormedOriginalString();

  /// <summary>Indicates whether the string is well-formed by attempting to construct a URI with the string and ensures that the string does not require further escaping.</summary>
  /// <param name="uriString">The string used to attempt to construct a `System.Uri`.</param>
  /// <param name="uriKind">The type of the `System.Uri` in `uriString`.</param>
  /// <returns>`true` if the string was well-formed; otherwise, `false`.</returns>
  public static bool IsWellFormedUriString(string uriString, UriKind uriKind);

  /// <summary>Determines the difference between two `System.Uri` instances.</summary>
  /// <param name="toUri">The URI to compare to the current URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`toUri` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this method is valid only for absolute URIs.</exception>
  /// <returns>If the hostname and scheme of this URI instance and `toUri` are the same, then this method returns a `System.String` that represents a relative URI that, when appended to the current URI instance, yields the `toUri` parameter. If the hostname or scheme is different, then this method returns a `System.String` that represents the `toUri` parameter.</returns>
  public string MakeRelative(Uri toUri);

  /// <summary>Determines the difference between two `System.Uri` instances.</summary>
  /// <param name="uri">The URI to compare to the current URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This instance represents a relative URI, and this property is valid only for absolute URIs.</exception>
  /// <returns>If the hostname and scheme of this URI instance and `uri` are the same, then this method returns a relative `System.Uri` that, when appended to the current URI instance, yields `uri`. If the hostname or scheme is different, then this method returns a `System.Uri` that represents the `uri` parameter.</returns>
  public Uri MakeRelativeUri(Uri uri);

  /// <summary>Gets a canonical string representation for the specified `System.Uri` instance.</summary>
  /// <returns>The unescaped canonical representation of the `System.Uri` instance. All characters are unescaped except #, ?, and %.</returns>
  public string ToString();

  /// <summary>Creates a new `System.Uri` using the specified `System.String` instance and `System.UriCreationOptions`.</summary>
  /// <param name="uriString">The string representation of the `System.Uri`.</param>
  /// <param name="creationOptions">Options that control how the `System.Uri` is created and behaves.</param>
  /// <param name="result">When this method returns, contains the constructed `System.Uri`.</param>
  /// <returns>`true` if the `System.Uri` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(string uriString, in UriCreationOptions creationOptions, out Uri result);

  /// <summary>Creates a new `System.Uri` using the specified `System.String` instance and a `System.UriKind`.</summary>
  /// <param name="uriString">The string representation of the `System.Uri`.</param>
  /// <param name="uriKind">The type of the Uri.</param>
  /// <param name="result">When this method returns, contains the constructed `System.Uri`.</param>
  /// <returns>`true` if the `System.Uri` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(string uriString, UriKind uriKind, out Uri result);

  /// <summary>Creates a new `System.Uri` using the specified base and relative `System.String` instances.</summary>
  /// <param name="baseUri">The base URI.</param>
  /// <param name="relativeUri">The string representation of the relative URI to add to the base `System.Uri`.</param>
  /// <param name="result">When this method returns, contains a `System.Uri` constructed from `baseUri` and `relativeUri`. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `System.Uri` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(Uri baseUri, string relativeUri, out Uri result);

  /// <summary>Creates a new `System.Uri` using the specified base and relative `System.Uri` instances.</summary>
  /// <param name="baseUri">The base URI.</param>
  /// <param name="relativeUri">The relative URI to add to the base `System.Uri`.</param>
  /// <param name="result">When this method returns, contains a `System.Uri` constructed from `baseUri` and `relativeUri`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null`.</exception>
  /// <returns>`true` if the `System.Uri` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(Uri baseUri, Uri relativeUri, out Uri result);

  /// <summary>Attempts to convert a span to its escaped representation.</summary>
  /// <param name="charsToEscape">The span to escape.</param>
  /// <param name="destination">The output span that contains the escaped result of the operation.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars that were written into `destination`.</param>
  /// <returns>`true` if the `destination` was large enough to hold the entire result; otherwise, `false`.</returns>
  public static bool TryEscapeDataString(ReadOnlySpan<char> charsToEscape, Span<char> destination, out int charsWritten);

  /// <summary>Attempts to format a canonical string representation for the `System.Uri` instance into the specified span.</summary>
  /// <param name="destination">The span into which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to convert a span to its unescaped representation.</summary>
  /// <param name="charsToUnescape">The span to unescape.</param>
  /// <param name="destination">The output span that contains the unescaped result of the operation.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars that were written into `destination`.</param>
  /// <returns>`true` if the `destination` was large enough to hold the entire result; otherwise, `false`.</returns>
  public static bool TryUnescapeDataString(ReadOnlySpan<char> charsToUnescape, Span<char> destination, out int charsWritten);

  /// <summary>Converts a span to its unescaped representation.</summary>
  /// <param name="charsToUnescape">The span to unescape.</param>
  /// <returns>The unescaped representation of `charsToUnescape`.</returns>
  public static string UnescapeDataString(ReadOnlySpan<char> charsToUnescape);

  /// <summary>Converts a string to its unescaped representation.</summary>
  /// <param name="stringToUnescape">The string to unescape.</param>
  /// <exception cref="T:System.ArgumentNullException">`stringToUnescape` is `null`.</exception>
  /// <returns>The unescaped representation of `stringToUnescape`.</returns>
  public static string UnescapeDataString(string stringToUnescape);
}
