import java.net.URLPermission;

/**
 * Represents permission to access a resource or set of resources defined by a given url, and for a given set of user-settable request methods and request headers.
 */
public class URLPermission extends Permission {

  /**
   * Creates a new URLPermission from a url string and which permits the given request methods and user-settable request headers.
   * @param url the url string
   * @param actions the actions string
   * @throws IllegalArgumentException if url is invalid or if actions contains white-space.
   */
  public URLPermission(String url, String actions);

  /**
   * Creates a URLPermission with the given url string and unrestricted methods and request headers by invoking the two argument constructor as follows: URLPermission(url, "*:*")
   * @param url the url string
   * @throws IllegalArgumentException if url does not result in a valid `URI`
   */
  public URLPermission(String url);

  /**
   * Returns the normalized method list and request header list, in the form:
   */
  public String getActions();

  /**
   * Checks if this URLPermission implies the given permission.
   */
  public boolean implies(Permission p);

  /**
   * Returns true if, this.getActions().equals(p.getActions()) and p's url equals this's url.
   */
  public boolean equals(Object p);

  /**
   * Returns a hashcode calculated from the hashcode of the actions String and the url string.
   */
  public int hashCode();
}
