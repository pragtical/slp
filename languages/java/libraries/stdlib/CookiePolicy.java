import java.net.CookiePolicy;

/**
 * CookiePolicy implementations decide which cookies should be accepted and which should be rejected.
 */
public interface CookiePolicy {

  /**
   * One pre-defined policy which accepts all cookies.
   */
  public static final CookiePolicy ACCEPT_ALL;

  /**
   * One pre-defined policy which accepts no cookies.
   */
  public static final CookiePolicy ACCEPT_NONE;

  /**
   * One pre-defined policy which only accepts cookies from original server.
   */
  public static final CookiePolicy ACCEPT_ORIGINAL_SERVER;

  /**
   * Will be called to see whether or not this cookie should be accepted.
   * @param uri the URI to consult accept policy with
   * @param cookie the HttpCookie object in question
   * @return `true` if this cookie should be accepted; otherwise, `false`
   */
  public boolean shouldAccept(URI uri, HttpCookie cookie);
}
