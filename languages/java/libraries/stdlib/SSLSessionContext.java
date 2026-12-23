import javax.net.ssl.SSLSessionContext;

/**
 * A `SSLSessionContext` represents a set of `SSLSession`s associated with a single entity.
 */
public interface SSLSessionContext {

  /**
   * Returns the `SSLSession` bound to the specified session id.
   * @param sessionId the Session identifier
   * @return the `SSLSession` or null if the specified session id does not refer to a valid SSLSession.
   * @throws NullPointerException if `sessionId` is null.
   */
  public SSLSession getSession(byte[] sessionId);

  /**
   * Returns an Enumeration of all known session id's grouped under this `SSLSessionContext`.
   * @return an enumeration of all the Session id's
   */
  public Enumeration<byte[]> getIds();

  /**
   * Sets the timeout limit for `SSLSession` objects grouped under this `SSLSessionContext`.
   * @param seconds the new session timeout limit in seconds; zero means there is no limit.
   * @throws IllegalArgumentException if the timeout specified is `< 0`.
   */
  public void setSessionTimeout(int seconds);

  /**
   * Returns the timeout limit of `SSLSession` objects grouped under this `SSLSessionContext`.
   * @return the session timeout limit in seconds; zero means there is no limit.
   */
  public int getSessionTimeout();

  /**
   * Sets the size of the cache used for storing `SSLSession` objects grouped under this `SSLSessionContext`.
   * @param size the new session cache size limit; zero means there is no limit.
   * @throws IllegalArgumentException if the specified size is `< 0`.
   */
  public void setSessionCacheSize(int size);

  /**
   * Returns the size of the cache used for storing `SSLSession` objects grouped under this `SSLSessionContext`.
   * @return size of the session cache; zero means there is no size limit.
   */
  public int getSessionCacheSize();
}
