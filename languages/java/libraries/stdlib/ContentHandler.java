import java.net.ContentHandler;

/**
 * The abstract class `ContentHandler` is the superclass of all classes that read an `Object` from a `URLConnection`.
 */
public class ContentHandler {

  /**
   * Given a URL connect stream positioned at the beginning of the representation of an object, this method reads that stream and creates an object from it.
   * @param urlc a URL connection.
   * @return the object read by the `ContentHandler`.
   * @throws IOException if an I/O error occurs while reading the object.
   */
  public Object getContent(URLConnection urlc);

  /**
   * Given a URL connect stream positioned at the beginning of the representation of an object, this method reads that stream and creates an object that matches one of the types specified.
   * @param urlc a URL connection.
   * @param classes an array of types requested
   * @return the object read by the `ContentHandler` that is the first match of the suggested types or `null` if none of the requested are supported.
   * @throws IOException if an I/O error occurs while reading the object.
   */
  public Object getContent(URLConnection urlc, Class[] classes);
}
