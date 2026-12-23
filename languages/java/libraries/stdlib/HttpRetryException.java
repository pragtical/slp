import java.net.HttpRetryException;

/**
 * Thrown to indicate that a HTTP request needs to be retried but cannot be retried automatically, due to streaming mode being enabled.
 */
public class HttpRetryException extends IOException {

  /**
   * Constructs a new `HttpRetryException` from the specified response code and exception detail message
   * @param detail the detail message.
   * @param code the HTTP response code from server.
   */
  public HttpRetryException(String detail, int code);

  /**
   * Constructs a new `HttpRetryException` with detail message responseCode and the contents of the Location response header field.
   * @param detail the detail message.
   * @param code the HTTP response code from server.
   * @param location the URL to be redirected to
   */
  public HttpRetryException(String detail, int code, String location);

  /**
   * Returns the http response code
   * @return The http response code.
   */
  public int responseCode();

  /**
   * Returns a string explaining why the http request could not be retried.
   * @return The reason string
   */
  public String getReason();

  /**
   * Returns the value of the Location header field if the error resulted from redirection.
   * @return The location string
   */
  public String getLocation();
}
