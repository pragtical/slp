import java.net.URI;

/**
 * Represents a Uniform Resource Identifier (URI) reference.
 */
public class URI extends Comparable, Serializable {

  /**
   * Constructs a URI by parsing the given string.
   * @param str The string to be parsed into a URI
   * @throws NullPointerException If `str` is `null`
   * @throws URISyntaxException If the given string violates RFC 2396, as augmented by the above deviations
   */
  public URI(String str);

  /**
   * Constructs a hierarchical URI from the given components.
   * @param scheme Scheme name
   * @param userInfo User name and authorization information
   * @param host Host name
   * @param port Port number
   * @param path Path
   * @param query Query
   * @param fragment Fragment
   */
  public URI(String scheme, String userInfo, String host, int port, String path, String query, String fragment);

  /**
   * Constructs a hierarchical URI from the given components.
   * @param scheme Scheme name
   * @param authority Authority
   * @param path Path
   * @param query Query
   * @param fragment Fragment
   */
  public URI(String scheme, String authority, String path, String query, String fragment);

  /**
   * Constructs a hierarchical URI from the given components.
   * @param scheme Scheme name
   * @param host Host name
   * @param path Path
   * @param fragment Fragment
   * @throws URISyntaxException If the URI string constructed from the given components violates RFC 2396
   */
  public URI(String scheme, String host, String path, String fragment);

  /**
   * Constructs a URI from the given components.
   * @param scheme Scheme name
   * @param ssp Scheme-specific part
   * @param fragment Fragment
   * @throws URISyntaxException If the URI string constructed from the given components violates RFC 2396
   */
  public URI(String scheme, String ssp, String fragment);

  /**
   * Creates a URI by parsing the given string.
   * @param str The string to be parsed into a URI
   * @return The new URI
   * @throws NullPointerException If `str` is `null`
   * @throws IllegalArgumentException If the given string violates RFC 2396
   */
  public static URI create(String str);

  /**
   * Attempts to parse this URI's authority component, if defined, into user-information, host, and port components.
   * @return A URI whose authority field has been parsed as a server-based authority
   * @throws URISyntaxException If the authority component of this URI is defined but cannot be parsed as a server-based authority according to RFC 2396
   */
  public URI parseServerAuthority();

  /**
   * Normalizes this URI's path.
   * @return A URI equivalent to this URI, but whose path is in normal form
   */
  public URI normalize();

  /**
   * Resolves the given URI against this URI.
   * @param uri The URI to be resolved against this URI
   * @return The resulting URI
   * @throws NullPointerException If `uri` is `null`
   */
  public URI resolve(URI uri);

  /**
   * Constructs a new URI by parsing the given string and then resolving it against this URI.
   * @param str The string to be parsed into a URI
   * @return The resulting URI
   * @throws NullPointerException If `str` is `null`
   * @throws IllegalArgumentException If the given string violates RFC 2396
   */
  public URI resolve(String str);

  /**
   * Relativizes the given URI against this URI.
   * @param uri The URI to be relativized against this URI
   * @return The resulting URI
   * @throws NullPointerException If `uri` is `null`
   */
  public URI relativize(URI uri);

  /**
   * Constructs a URL from this URI.
   * @return A URL constructed from this URI
   * @throws IllegalArgumentException If this URL is not absolute
   * @throws MalformedURLException If a protocol handler for the URL could not be found, or if some other error occurred while constructing the URL
   */
  public URL toURL();

  /**
   * Returns the scheme component of this URI.
   * @return The scheme component of this URI, or `null` if the scheme is undefined
   */
  public String getScheme();

  /**
   * Tells whether or not this URI is absolute.
   * @return `true` if, and only if, this URI is absolute
   */
  public boolean isAbsolute();

  /**
   * Tells whether or not this URI is opaque.
   * @return `true` if, and only if, this URI is opaque
   */
  public boolean isOpaque();

  /**
   * Returns the raw scheme-specific part of this URI.
   * @return The raw scheme-specific part of this URI (never `null`)
   */
  public String getRawSchemeSpecificPart();

  /**
   * Returns the decoded scheme-specific part of this URI.
   * @return The decoded scheme-specific part of this URI (never `null`)
   */
  public String getSchemeSpecificPart();

  /**
   * Returns the raw authority component of this URI.
   * @return The raw authority component of this URI, or `null` if the authority is undefined
   */
  public String getRawAuthority();

  /**
   * Returns the decoded authority component of this URI.
   * @return The decoded authority component of this URI, or `null` if the authority is undefined
   */
  public String getAuthority();

  /**
   * Returns the raw user-information component of this URI.
   * @return The raw user-information component of this URI, or `null` if the user information is undefined
   */
  public String getRawUserInfo();

  /**
   * Returns the decoded user-information component of this URI.
   * @return The decoded user-information component of this URI, or `null` if the user information is undefined
   */
  public String getUserInfo();

  /**
   * Returns the host component of this URI.
   * @return The host component of this URI, or `null` if the host is undefined
   */
  public String getHost();

  /**
   * Returns the port number of this URI.
   * @return The port component of this URI, or `-1` if the port is undefined
   */
  public int getPort();

  /**
   * Returns the raw path component of this URI.
   * @return The path component of this URI, or `null` if the path is undefined
   */
  public String getRawPath();

  /**
   * Returns the decoded path component of this URI.
   * @return The decoded path component of this URI, or `null` if the path is undefined
   */
  public String getPath();

  /**
   * Returns the raw query component of this URI.
   * @return The raw query component of this URI, or `null` if the query is undefined
   */
  public String getRawQuery();

  /**
   * Returns the decoded query component of this URI.
   * @return The decoded query component of this URI, or `null` if the query is undefined
   */
  public String getQuery();

  /**
   * Returns the raw fragment component of this URI.
   * @return The raw fragment component of this URI, or `null` if the fragment is undefined
   */
  public String getRawFragment();

  /**
   * Returns the decoded fragment component of this URI.
   * @return The decoded fragment component of this URI, or `null` if the fragment is undefined
   */
  public String getFragment();

  /**
   * Tests this URI for equality with another object.
   * @param ob The object to which this object is to be compared
   * @return `true` if, and only if, the given object is a URI that is identical to this URI
   */
  public boolean equals(Object ob);

  /**
   * Returns a hash-code value for this URI.
   * @return A hash-code value for this URI
   */
  public int hashCode();

  /**
   * Compares this URI to another object, which must be a URI.
   * @param that The object to which this URI is to be compared
   * @return A negative integer, zero, or a positive integer as this URI is less than, equal to, or greater than the given URI
   * @throws ClassCastException If the given object is not a URI
   */
  public int compareTo(URI that);

  /**
   * Returns the content of this URI as a string.
   * @return The string form of this URI
   */
  public String toString();

  /**
   * Returns the content of this URI as a US-ASCII string.
   * @return The string form of this URI, encoded as needed so that it only contains characters in the US-ASCII charset
   */
  public String toASCIIString();
}
