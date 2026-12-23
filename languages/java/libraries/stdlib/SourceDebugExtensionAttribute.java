import java.lang.classfile.attribute.SourceDebugExtensionAttribute;

/**
 * Models the `SourceDebugExtension` attribute (JVMS 4.7.11), which stores arbitrary `modified UTF-8` data.
 */
public interface SourceDebugExtensionAttribute extends Attribute, ClassElement {

  /**
   * Returns the debug extension payload.
   */
  public byte[] contents();

  /**
   * Returns a `SourceDebugExtension` attribute.
   * @param contents the extension contents
   */
  public static SourceDebugExtensionAttribute of(byte[] contents);
}
