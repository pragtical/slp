import java.net.HttpCookie;

/**
 * An HttpCookie object represents an HTTP cookie, which carries state information between server and user agent.
 */
public class HttpCookie extends Cloneable {

  /**
   * Constructs a cookie with a specified name and value.
   * @param name a `String` specifying the name of the cookie
   * @param value a `String` specifying the value of the cookie
   * @throws IllegalArgumentException if the cookie name contains illegal characters
   * @throws NullPointerException if `name` is `null`
   */
  public HttpCookie(String name, String value);

  /**
   * Constructs cookies from set-cookie or set-cookie2 header string.
   * @param header a `String` specifying the set-cookie header. The header should start with "set-cookie", or "set-cookie2" token; or it should have no leading token at all.
   * @return a List of cookie parsed from header line string
   * @throws IllegalArgumentException if header string violates the cookie specification's syntax or the cookie name contains illegal characters.
   * @throws NullPointerException if the header string is `null`
   */
  public static List<HttpCookie> parse(String header);

  /**
   * Reports whether this HTTP cookie has expired or not.
   * @return `true` to indicate this HTTP cookie has expired; otherwise, `false`
   */
  public boolean hasExpired();

  /**
   * Specifies a comment that describes a cookie's purpose.
   * @param purpose a `String` specifying the comment to display to the user
   */
  public void setComment(String purpose);

  /**
   * Returns the comment describing the purpose of this cookie, or `null` if the cookie has no comment.
   * @return a `String` containing the comment, or `null` if none
   */
  public String getComment();

  /**
   * Specifies a comment URL that describes a cookie's purpose.
   * @param purpose a `String` specifying the comment URL to display to the user
   */
  public void setCommentURL(String purpose);

  /**
   * Returns the comment URL describing the purpose of this cookie, or `null` if the cookie has no comment URL.
   * @return a `String` containing the comment URL, or `null` if none
   */
  public String getCommentURL();

  /**
   * Specify whether user agent should discard the cookie unconditionally.
   * @param discard `true` indicates to discard cookie unconditionally
   */
  public void setDiscard(boolean discard);

  /**
   * Returns the discard attribute of the cookie
   * @return a `boolean` to represent this cookie's discard attribute
   */
  public boolean getDiscard();

  /**
   * Specify the portlist of the cookie, which restricts the port(s) to which a cookie may be sent back in a Cookie header.
   * @param ports a `String` specify the port list, which is comma separated series of digits
   */
  public void setPortlist(String ports);

  /**
   * Returns the port list attribute of the cookie
   * @return a `String` contains the port list or `null` if none
   */
  public String getPortlist();

  /**
   * Specifies the domain within which this cookie should be presented.
   * @param pattern a `String` containing the domain name within which this cookie is visible; form is according to RFC 2965
   */
  public void setDomain(String pattern);

  /**
   * Returns the domain name set for this cookie.
   * @return a `String` containing the domain name
   */
  public String getDomain();

  /**
   * Sets the maximum age of the cookie in seconds.
   * @param expiry an integer specifying the maximum age of the cookie in seconds; if zero, the cookie should be discarded immediately; otherwise, the cookie's max age is unspecified.
   */
  public void setMaxAge(long expiry);

  /**
   * Returns the maximum age of the cookie, specified in seconds from the time the object was created.
   * @return an integer specifying the maximum age of the cookie in seconds
   */
  public long getMaxAge();

  /**
   * Specifies a path for the cookie to which the client should return the cookie.
   * @param uri a `String` specifying a path
   */
  public void setPath(String uri);

  /**
   * Returns the path on the server to which the browser returns this cookie.
   * @return a `String` specifying a path that contains a servlet name, for example, /catalog
   */
  public String getPath();

  /**
   * Indicates whether the cookie should only be sent using a secure protocol, such as HTTPS or SSL.
   * @param flag If `true`, the cookie can only be sent over a secure protocol like HTTPS. If `false`, it can be sent over any protocol.
   */
  public void setSecure(boolean flag);

  /**
   * Returns `true` if sending this cookie should be restricted to a secure protocol, or `false` if it can be sent using any protocol.
   * @return `false` if the cookie can be sent over any standard protocol; otherwise, `true`
   */
  public boolean getSecure();

  /**
   * Returns the name of the cookie.
   * @return a `String` specifying the cookie's name
   */
  public String getName();

  /**
   * Assigns a new value to a cookie after the cookie is created.
   * @param newValue a `String` specifying the new value
   */
  public void setValue(String newValue);

  /**
   * Returns the value of the cookie.
   * @return a `String` containing the cookie's present value
   */
  public String getValue();

  /**
   * Returns the version of the protocol this cookie complies with.
   * @return 0 if the cookie complies with the original Netscape specification; 1 if the cookie complies with RFC 2965/2109
   */
  public int getVersion();

  /**
   * Sets the version of the cookie protocol this cookie complies with.
   * @param v 0 if the cookie should comply with the original Netscape specification; 1 if the cookie should comply with RFC 2965/2109
   * @throws IllegalArgumentException if `v` is neither 0 nor 1
   */
  public void setVersion(int v);

  /**
   * Returns `true` if this cookie contains the HttpOnly attribute.
   * @return `true` if this cookie should be considered HTTPOnly
   */
  public boolean isHttpOnly();

  /**
   * Indicates whether the cookie should be considered HTTP Only.
   * @param httpOnly if `true` make the cookie HTTP only, i.e. only visible as part of an HTTP request.
   */
  public void setHttpOnly(boolean httpOnly);

  /**
   * The utility method to check whether a host name is in a domain or not.
   * @param domain the domain name to check host name with
   * @param host the host name in question
   * @return `true` if they domain-matches; `false` if not
   */
  public static boolean domainMatches(String domain, String host);

  /**
   * Constructs a cookie header string representation of this cookie, which is in the format defined by corresponding cookie specification, but without the leading "Cookie:" token.
   * @return a string form of the cookie. The string has the defined format
   */
  public String toString();

  /**
   * Test the equality of two HTTP cookies.
   * @return `true` if two HTTP cookies equal to each other; otherwise, `false`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code of this HTTP cookie.
   * @return this HTTP cookie's hash code
   */
  public int hashCode();

  /**
   * Create and return a copy of this object.
   * @return a clone of this HTTP cookie
   */
  public Object clone();
}
