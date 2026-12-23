import java.lang.classfile.ClassReader;

/**
 * Advanced `class` file reading support for `AttributeMapper`s.
 */
public interface ClassReader extends ConstantPool {

  /**
   * Returns the table of custom attribute mappers.
   */
  public Function<Utf8Entry, AttributeMapper<?>> customAttributes();

  /**
   * Returns the access flags for the class, as a bit mask.
   */
  public int flags();

  /**
   * Returns the constant pool entry describing the name of class.
   */
  public ClassEntry thisClassEntry();

  /**
   * Returns the constant pool entry describing the name of the superclass, if any.
   */
  public Optional<ClassEntry> superclassEntry();

  /**
   * Returns the length of the `class` file, in number of bytes.
   */
  public int classfileLength();

  /**
   * {@return the constant pool entry whose index is given at the specified offset within the `class` file}
   * @param offset the offset of the index within the `class` file
   * @throws ConstantPoolException if the index is out of range of the constant pool size, or zero
   */
  public PoolEntry readEntry(int offset);

  /**
   * {@return the constant pool entry of a given type whose index is given at the specified offset within the `class` file}
   * @param offset the offset of the index within the `class` file
   * @param cls the entry type
   * @throws ConstantPoolException if the index is out of range of the constant pool size, or zero, or the entry is not of the given type
   */
  public T readEntry(int offset, Class<T> cls);

  /**
   * {@return the constant pool entry whose index is given at the specified offset within the `class` file, or `null` if the index at the specified offset is zero}
   * @param offset the offset of the index within the `class` file
   * @throws ConstantPoolException if the index is out of range of the constant pool size
   */
  public PoolEntry readEntryOrNull(int offset);

  /**
   * {@return the constant pool entry of a given type whose index is given at the specified offset within the `class` file, or `null` if the index at the specified offset is zero}
   * @param offset the offset of the index within the `class` file
   * @param cls the entry type
   * @throws ConstantPoolException if the index is out of range of the constant pool size, or zero, or the entry is not of the given type
   */
  public T readEntryOrNull(int offset, Class<T> cls);

  /**
   * Returns the unsigned byte at the specified offset within the `class` file.
   * @param offset the offset within the `class` file
   */
  public int readU1(int offset);

  /**
   * {@return the `u2` at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public int readU2(int offset);

  /**
   * {@return the signed byte at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public int readS1(int offset);

  /**
   * {@return the signed byte at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public int readS2(int offset);

  /**
   * {@return the signed int at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public int readInt(int offset);

  /**
   * {@return the signed long at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public long readLong(int offset);

  /**
   * {@return the float value at the specified offset within the `class` file}
   * @param offset the offset within the `class` file
   */
  public float readFloat(int offset);

  /**
   * Returns the double value at the specified offset within the `class` file.
   * @param offset the offset within the `class` file
   */
  public double readDouble(int offset);

  /**
   * {@return a copy of the bytes at the specified range in the `class` file}
   * @param offset the offset within the `class` file
   * @param len the length of the range
   */
  public byte[] readBytes(int offset, int len);

  /**
   * Copy a range of bytes from the `class` file to a `BufWriter`.
   * @param buf the `BufWriter`
   * @param offset the offset within the `class` file
   * @param len the length of the range
   */
  public void copyBytesTo(BufWriter buf, int offset, int len);
}
