import java.io.ObjectStreamConstants;

/**
 * Constants written into the Object Serialization Stream.
 */
public interface ObjectStreamConstants {

  /**
   * Magic number that is written to the stream header.
   */
  public static final short STREAM_MAGIC;

  /**
   * Version number that is written to the stream header.
   */
  public static final short STREAM_VERSION;

  /**
   * First tag value.
   */
  public static final byte TC_BASE;

  /**
   * Null object reference.
   */
  public static final byte TC_NULL;

  /**
   * Reference to an object already written into the stream.
   */
  public static final byte TC_REFERENCE;

  /**
   * new Class Descriptor.
   */
  public static final byte TC_CLASSDESC;

  /**
   * new Object.
   */
  public static final byte TC_OBJECT;

  /**
   * new String.
   */
  public static final byte TC_STRING;

  /**
   * new Array.
   */
  public static final byte TC_ARRAY;

  /**
   * Reference to Class.
   */
  public static final byte TC_CLASS;

  /**
   * Block of optional data.
   */
  public static final byte TC_BLOCKDATA;

  /**
   * End of optional block data blocks for an object.
   */
  public static final byte TC_ENDBLOCKDATA;

  /**
   * Reset stream context.
   */
  public static final byte TC_RESET;

  /**
   * long Block data.
   */
  public static final byte TC_BLOCKDATALONG;

  /**
   * Exception during write.
   */
  public static final byte TC_EXCEPTION;

  /**
   * Long string.
   */
  public static final byte TC_LONGSTRING;

  /**
   * new Proxy Class Descriptor.
   */
  public static final byte TC_PROXYCLASSDESC;

  /**
   * new Enum constant.
   */
  public static final byte TC_ENUM;

  /**
   * Last tag value.
   */
  public static final byte TC_MAX;

  /**
   * First wire handle to be assigned.
   */
  public static final int baseWireHandle;

  /**
   * Bit mask for ObjectStreamClass flag.
   */
  public static final byte SC_WRITE_METHOD;

  /**
   * Bit mask for ObjectStreamClass flag.
   */
  public static final byte SC_BLOCK_DATA;

  /**
   * Bit mask for ObjectStreamClass flag.
   */
  public static final byte SC_SERIALIZABLE;

  /**
   * Bit mask for ObjectStreamClass flag.
   */
  public static final byte SC_EXTERNALIZABLE;

  /**
   * Bit mask for ObjectStreamClass flag.
   */
  public static final byte SC_ENUM;

  /**
   * Enable substitution of one object for another during serialization/deserialization.
   */
  public static final SerializablePermission SUBSTITUTION_PERMISSION;

  /**
   * Enable overriding of readObject and writeObject.
   */
  public static final SerializablePermission SUBCLASS_IMPLEMENTATION_PERMISSION;

  /**
   * Enable setting the system-wide serial filter.
   */
  public static final SerializablePermission SERIAL_FILTER_PERMISSION;

  /**
   * A Stream Protocol Version.
   */
  public static final int PROTOCOL_VERSION_1;

  /**
   * A Stream Protocol Version.
   */
  public static final int PROTOCOL_VERSION_2;
}
