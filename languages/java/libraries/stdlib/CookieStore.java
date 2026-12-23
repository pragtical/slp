import java.net.CookieStore;

/**
 * A CookieStore object represents a storage for cookie.
 */
public interface CookieStore {

  /**
   * Adds one HTTP cookie to the store.
   * @param uri the uri this cookie associated with. if `null`, this cookie will not be associated with an URI
   * @param cookie the cookie to store
   * @throws NullPointerException if `cookie` is `null`
   */
  public void add(URI uri, HttpCookie cookie);

  /**
   * Retrieve cookies associated with given URI, or whose domain matches the given URI.
   * @return an immutable list of HttpCookie, return empty list if no cookies match the given URI
   * @param uri the uri associated with the cookies to be returned
   * @throws NullPointerException if `uri` is `null`
   */
  public List<HttpCookie> get(URI uri);

  /**
   * Get all not-expired cookies in cookie store.
   * @return an immutable list of http cookies; return empty list if there's no http cookie in store
   */
  public List<HttpCookie> getCookies();

  /**
   * Get all URIs which identify the cookies in this cookie store.
   * @return an immutable list of URIs; return empty list if no cookie in this cookie store is associated with an URI
   */
  public List<URI> getURIs();

  /**
   * Remove a cookie from store.
   * @param uri the uri this cookie associated with. if `null`, the cookie to be removed is not associated with an URI when added; if not `null`, the cookie to be removed is associated with the given URI when added.
   * @param cookie the cookie to remove
   * @return `true` if this store contained the specified cookie
   * @throws NullPointerException if `cookie` is `null`
   */
  public boolean remove(URI uri, HttpCookie cookie);

  /**
   * Remove all cookies in this cookie store.
   * @return `true` if this store changed as a result of the call
   */
  public boolean removeAll();
}
