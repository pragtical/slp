import java.lang.foreign.AddressLayout;

/**
 * A value layout used to model the address of some region of memory.
 */
public interface AddressLayout extends ValueLayout {

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public AddressLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public AddressLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public AddressLayout withByteAlignment(long byteAlignment);

  /**
   * Returns a value layout with the same characteristics as this layout, but with the given byte order.
   * @param order the desired byte order
   */
  public AddressLayout withOrder(ByteOrder order);

  /**
   * Returns an address layout with the same carrier, alignment constraint, name and order as this address layout, but associated with the specified target layout.
   * @param layout the target layout
   * @return an address layout with same characteristics as this layout, but with the provided target layout
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public AddressLayout withTargetLayout(MemoryLayout layout);

  /**
   * Returns an address layout with the same carrier, alignment constraint, name and order as this address layout, but with no target layout.
   * @return an address layout with same characteristics as this layout, but with no target layout
   */
  public AddressLayout withoutTargetLayout();

  /**
   * Returns the target layout associated with this address layout (if any).
   */
  public Optional<MemoryLayout> targetLayout();
}
