import java.lang.classfile.constantpool.ConstantPool;

/**
 * Provides read access to the constant pool and the bootstrap method table of a `class` file.
 */
public interface ConstantPool extends Iterable {

  /**
   * Returns the entry at the specified index.
   * @param index the index within the pool of the desired entry
   * @throws ConstantPoolException if the index is out of range of the constant pool, or is considered unusable
   */
  public PoolEntry entryByIndex(int index);

  /**
   * {@return the exclusive upper bound of the valid indices of this constant pool}
   */
  public int size();

  /**
   * Returns the entry of a given type at the specified index.
   * @param index the index within the pool of the desired entry
   * @param cls the entry type
   * @throws ConstantPoolException if the index is out of range of the constant pool or considered unusable, or the entry is not of the given type
   */
  public T entryByIndex(int index, Class<T> cls);

  /**
   * Returns an iterator over pool entries.
   */
  public Iterator<PoolEntry> iterator();

  /**
   * {@return the `BootstrapMethodEntry` at the specified index within the bootstrap method table}
   * @param index the index within the bootstrap method table of the desired entry
   * @throws ConstantPoolException if the index is out of range of the bootstrap methods
   */
  public BootstrapMethodEntry bootstrapMethodEntry(int index);

  /**
   * Returns the number of entries in the bootstrap method table.
   */
  public int bootstrapMethodCount();
}
