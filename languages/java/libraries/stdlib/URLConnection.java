import java.net.URLConnection;

/**
 * The abstract class `URLConnection` is the superclass of all classes that represent a communications link between the application and a URL.
 */
public class URLConnection {

  /**
   * Loads filename map (a mimetable) from a data file.
   * @return the FileNameMap
   */
  public static FileNameMap getFileNameMap();

  /**
   * Sets the FileNameMap.
   * @param map the FileNameMap to be set
   */
  public static void setFileNameMap(FileNameMap map);

  /**
   * Opens a communications link to the resource referenced by this URL, if such a connection has not already been established.
   * @throws SocketTimeoutException if the timeout expires before the connection can be established
   * @throws IOException if an I/O error occurs while opening the connection.
   */
  public void connect();

  /**
   * Sets a specified timeout value, in milliseconds, to be used when opening a communications link to the resource referenced by this URLConnection.
   * @param timeout an `int` that specifies the connect timeout value in milliseconds
   * @throws IllegalArgumentException if the timeout parameter is negative
   */
  public void setConnectTimeout(int timeout);

  /**
   * Returns setting for connect timeout.
   * @return an `int` that indicates the connect timeout value in milliseconds
   */
  public int getConnectTimeout();

  /**
   * Sets the read timeout to a specified timeout, in milliseconds.
   * @param timeout an `int` that specifies the timeout value to be used in milliseconds
   * @throws IllegalArgumentException if the timeout parameter is negative
   */
  public void setReadTimeout(int timeout);

  /**
   * Returns setting for read timeout.
   * @return an `int` that indicates the read timeout value in milliseconds
   */
  public int getReadTimeout();

  /**
   * Returns the value of this `URLConnection`'s `URL` field.
   * @return the value of this `URLConnection`'s `URL` field.
   */
  public URL getURL();

  /**
   * Returns the value of the `content-length` header field.
   * @return the content length of the resource that this connection's URL references, `-1` if the content length is not known, or if the content length is greater than Integer.MAX_VALUE.
   */
  public int getContentLength();

  /**
   * Returns the value of the `content-length` header field as a long.
   * @return the content length of the resource that this connection's URL references, or `-1` if the content length is not known.
   */
  public long getContentLengthLong();

  /**
   * Returns the value of the `content-type` header field.
   * @return the content type of the resource that the URL references, or `null` if not known.
   */
  public String getContentType();

  /**
   * Returns the value of the `content-encoding` header field.
   * @return the content encoding of the resource that the URL references, or `null` if not known.
   */
  public String getContentEncoding();

  /**
   * Returns the value of the `expires` header field.
   * @return the expiration date of the resource that this URL references, or 0 if not known. The value is the number of milliseconds since January 1, 1970 GMT.
   */
  public long getExpiration();

  /**
   * Returns the value of the `date` header field.
   * @return the sending date of the resource that the URL references, or `0` if not known. The value returned is the number of milliseconds since January 1, 1970 GMT.
   */
  public long getDate();

  /**
   * Returns the value of the `last-modified` header field.
   * @return the date the resource referenced by this `URLConnection` was last modified, or 0 if not known.
   */
  public long getLastModified();

  /**
   * Returns the value of the named header field.
   * @param name the name of a header field.
   * @return the value of the named header field, or `null` if there is no such field in the header.
   */
  public String getHeaderField(String name);

  /**
   * Returns an unmodifiable Map of the header fields.
   * @return a Map of header fields
   */
  public Map<String, List<String>> getHeaderFields();

  /**
   * Returns the value of the named field parsed as a number.
   * @param name the name of the header field.
   * @param defaultValue the default value.
   * @return the value of the named field, parsed as an integer. The `defaultValue` value is returned if the field is missing or malformed.
   */
  public int getHeaderFieldInt(String name, int defaultValue);

  /**
   * Returns the value of the named field parsed as a number.
   * @param name the name of the header field.
   * @param defaultValue the default value.
   * @return the value of the named field, parsed as a long. The `defaultValue` value is returned if the field is missing or malformed.
   */
  public long getHeaderFieldLong(String name, long defaultValue);

  /**
   * Returns the value of the named field parsed as date.
   * @param name the name of the header field.
   * @param defaultValue a default value.
   * @return the value of the field, parsed as a date. The value of the `defaultValue` argument is returned if the field is missing or malformed.
   */
  public long getHeaderFieldDate(String name, long defaultValue);

  /**
   * Returns the key for the `n`^(th) header field.
   * @param n an index, where `n>=0`
   * @return the key for the `n`^(th) header field, or `null` if there are fewer than `n+1` fields when `n > 0`.
   */
  public String getHeaderFieldKey(int n);

  /**
   * Returns the value for the `n`^(th) header field.
   * @param n an index, where `n>=0`
   * @return the value of the `n`^(th) header field or `null` if there are fewer than `n+1` fields
   */
  public String getHeaderField(int n);

  /**
   * Retrieves the contents of this URL connection.
   * @return the object fetched. The `instanceof` operator should be used to determine the specific kind of object returned.
   * @throws IOException if an I/O error occurs while getting the content.
   * @throws UnknownServiceException if the protocol does not support the content type.
   */
  public Object getContent();

  /**
   * Retrieves the contents of this URL connection.
   * @param classes the `Class` array indicating the requested types
   * @return the object fetched that is the first match of the type specified in the classes array. null if none of the requested types are supported. The `instanceof` operator should be used to determine the specific kind of object returned.
   * @throws IOException if an I/O error occurs while getting the content.
   * @throws UnknownServiceException if the protocol does not support the content type.
   */
  public Object getContent(Class<?>[] classes);

  /**
   * Returns a permission object representing the permission necessary to make the connection represented by this object.
   * @return the permission object representing the permission necessary to make the connection represented by this URLConnection.
   * @throws IOException if the computation of the permission requires network or file I/O and an exception occurs while computing it.
   */
  public Permission getPermission();

  /**
   * Returns an input stream that reads from this open connection.
   * @return an input stream that reads from this open connection.
   * @throws IOException if an I/O error occurs while creating the input stream.
   * @throws UnknownServiceException if the protocol does not support input.
   */
  public InputStream getInputStream();

  /**
   * Returns an output stream that writes to this connection.
   * @return an output stream that writes to this connection.
   * @throws IOException if an I/O error occurs while creating the output stream.
   * @throws UnknownServiceException if the protocol does not support output.
   */
  public OutputStream getOutputStream();

  /**
   * Returns a `String` representation of this URL connection.
   * @return a string representation of this `URLConnection`.
   */
  public String toString();

  /**
   * Sets the value of the `doInput` field for this `URLConnection` to the specified value.
   * @param doinput the new value.
   * @throws IllegalStateException if already connected
   */
  public void setDoInput(boolean doinput);

  /**
   * Returns the value of this `URLConnection`'s `doInput` flag.
   * @return the value of this `URLConnection`'s `doInput` flag.
   */
  public boolean getDoInput();

  /**
   * Sets the value of the `doOutput` field for this `URLConnection` to the specified value.
   * @param dooutput the new value.
   * @throws IllegalStateException if already connected
   */
  public void setDoOutput(boolean dooutput);

  /**
   * Returns the value of this `URLConnection`'s `doOutput` flag.
   * @return the value of this `URLConnection`'s `doOutput` flag.
   */
  public boolean getDoOutput();

  /**
   * Set the value of the `allowUserInteraction` field of this `URLConnection`.
   * @param allowuserinteraction the new value.
   * @throws IllegalStateException if already connected
   */
  public void setAllowUserInteraction(boolean allowuserinteraction);

  /**
   * Returns the value of the `allowUserInteraction` field for this object.
   * @return the value of the `allowUserInteraction` field for this object.
   */
  public boolean getAllowUserInteraction();

  /**
   * Sets the default value of the `allowUserInteraction` field for all future `URLConnection` objects to the specified value.
   * @param defaultallowuserinteraction the new value.
   */
  public static void setDefaultAllowUserInteraction(boolean defaultallowuserinteraction);

  /**
   * Returns the default value of the `allowUserInteraction` field.
   * @return the default value of the `allowUserInteraction` field.
   */
  public static boolean getDefaultAllowUserInteraction();

  /**
   * Sets the value of the `useCaches` field of this `URLConnection` to the specified value.
   * @param usecaches a `boolean` indicating whether or not to allow caching
   * @throws IllegalStateException if already connected
   */
  public void setUseCaches(boolean usecaches);

  /**
   * Returns the value of this `URLConnection`'s `useCaches` field.
   * @return the value of this `URLConnection`'s `useCaches` field.
   */
  public boolean getUseCaches();

  /**
   * Sets the value of the `ifModifiedSince` field of this `URLConnection` to the specified value.
   * @param ifmodifiedsince the new value.
   * @throws IllegalStateException if already connected
   */
  public void setIfModifiedSince(long ifmodifiedsince);

  /**
   * Returns the value of this object's `ifModifiedSince` field.
   * @return the value of this object's `ifModifiedSince` field.
   */
  public long getIfModifiedSince();

  /**
   * Returns the default value of a `URLConnection`'s `useCaches` flag.
   * @return the default value of a `URLConnection`'s `useCaches` flag.
   */
  public boolean getDefaultUseCaches();

  /**
   * Sets the default value of the `useCaches` field to the specified value.
   * @param defaultusecaches the new value.
   */
  public void setDefaultUseCaches(boolean defaultusecaches);

  /**
   * Sets the default value of the `useCaches` field for the named protocol to the given value.
   * @param protocol the protocol to set the default for
   * @param defaultVal whether caching is enabled by default for the given protocol
   */
  public static void setDefaultUseCaches(String protocol, boolean defaultVal);

  /**
   * Returns the default value of the `useCaches` flag for the given protocol.
   * @param protocol the protocol whose defaultUseCaches setting is required
   * @return the default value of the `useCaches` flag for the given protocol.
   */
  public static boolean getDefaultUseCaches(String protocol);

  /**
   * Sets the general request property.
   * @param key the keyword by which the request is known (e.g., "`Accept`").
   * @param value the value associated with it.
   * @throws IllegalStateException if already connected
   * @throws NullPointerException if key is `null`
   */
  public void setRequestProperty(String key, String value);

  /**
   * Adds a general request property specified by a key-value pair.
   * @param key the keyword by which the request is known (e.g., "`Accept`").
   * @param value the value associated with it.
   * @throws IllegalStateException if already connected
   * @throws NullPointerException if key is null
   */
  public void addRequestProperty(String key, String value);

  /**
   * Returns the value of the named general request property for this connection.
   * @param key the keyword by which the request is known (e.g., "Accept").
   * @return the value of the named general request property for this connection. If key is null, then null is returned.
   * @throws IllegalStateException if already connected
   */
  public String getRequestProperty(String key);

  /**
   * Returns an unmodifiable Map of general request properties for this connection.
   * @return a Map of the general request properties for this connection.
   * @throws IllegalStateException if already connected
   */
  public Map<String, List<String>> getRequestProperties();

  /**
   * Sets the default value of a general request property.
   * @param key the keyword by which the request is known (e.g., "`Accept`").
   * @param value the value associated with the key.
   */
  public static void setDefaultRequestProperty(String key, String value);

  /**
   * Returns the value of the default request property.
   * @param key the keyword by which the request is known (e.g., "Accept").
   * @return the value of the default request property for the specified key.
   */
  public static String getDefaultRequestProperty(String key);

  /**
   * Sets the `ContentHandlerFactory` of an application.
   * @param fac the desired factory.
   * @throws Error if the factory has already been defined.
   */
  public static void setContentHandlerFactory(ContentHandlerFactory fac);

  /**
   * Tries to determine the content type of an object, based on the specified "file" component of a URL.
   * @param fname a filename.
   * @return a guess as to what the content type of the object is, based upon its file name.
   */
  public static String guessContentTypeFromName(String fname);

  /**
   * Tries to determine the type of an input stream based on the characters at the beginning of the input stream.
   * @param is an input stream that supports marks.
   * @return a guess at the content type, or `null` if none can be determined.
   * @throws IOException if an I/O error occurs while reading the input stream.
   */
  public static String guessContentTypeFromStream(InputStream is);
}
