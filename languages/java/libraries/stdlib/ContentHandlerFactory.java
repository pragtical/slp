import java.net.ContentHandlerFactory;

/**
 * This interface defines a factory for content handlers.
 */
public interface ContentHandlerFactory {

  /**
   * Creates a new `ContentHandler` to read an object from a `URLStreamHandler`.
   * @param mimetype the MIME type for which a content handler is desired.
   * @return a new `ContentHandler` to read an object from a `URLStreamHandler`.
   */
  public ContentHandler createContentHandler(String mimetype);
}
