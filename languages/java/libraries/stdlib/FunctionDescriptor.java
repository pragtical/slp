import java.lang.foreign.FunctionDescriptor;

/**
 * A function descriptor models the signature of a foreign function.
 */
public interface FunctionDescriptor {

  /**
   * Returns the return layout (if any) of this function descriptor.
   */
  public Optional<MemoryLayout> returnLayout();

  /**
   * Returns the argument layouts of this function descriptor (as an unmodifiable list).
   */
  public List<MemoryLayout> argumentLayouts();

  /**
   * Returns a function descriptor with the given argument layouts appended to the argument layouts of this function descriptor.
   * @param addedLayouts the argument layouts to append
   * @throws IllegalArgumentException if one of the layouts in `addedLayouts` is a padding layout
   * @return a new function descriptor, with the provided additional argument layouts
   */
  public FunctionDescriptor appendArgumentLayouts(MemoryLayout... addedLayouts);

  /**
   * Returns a function descriptor with the given argument layouts inserted at the given index, into the argument layout array of this function descriptor.
   * @param index the index at which to insert the arguments
   * @param addedLayouts the argument layouts to insert at given index
   * @return a new function descriptor, with the provided additional argument layouts
   * @throws IllegalArgumentException if one of the layouts in `addedLayouts` is a padding layout
   * @throws IllegalArgumentException if `index < 0 || index > argumentLayouts().size()`
   */
  public FunctionDescriptor insertArgumentLayouts(int index, MemoryLayout... addedLayouts);

  /**
   * Returns a function descriptor with the provided return layout.
   * @param newReturn the new return layout
   * @throws IllegalArgumentException if `newReturn` is a padding layout
   * @return a new function descriptor, with the provided return layout
   */
  public FunctionDescriptor changeReturnLayout(MemoryLayout newReturn);

  /**
   * Returns a new function descriptor, with no return layout.
   */
  public FunctionDescriptor dropReturnLayout();

  /**
   * Returns the method type consisting of the carrier types of the layouts in this function descriptor.
   * @return the method type consisting of the carrier types of the layouts in this function descriptor
   */
  public MethodType toMethodType();

  /**
   * Creates a function descriptor with the given return and argument layouts.
   * @param resLayout the return layout
   * @param argLayouts the argument layouts
   * @throws IllegalArgumentException if `resLayout` is a padding layout
   * @throws IllegalArgumentException if one of the layouts in `argLayouts` is a padding layout
   * @return a new function descriptor with the provided return and argument layouts
   */
  public static FunctionDescriptor of(MemoryLayout resLayout, MemoryLayout... argLayouts);

  /**
   * Creates a function descriptor with the given argument layouts and no return layout.
   * @param argLayouts the argument layouts
   * @throws IllegalArgumentException if one of the layouts in `argLayouts` is a padding layout
   * @return a new function descriptor with the provided argument layouts
   */
  public static FunctionDescriptor ofVoid(MemoryLayout... argLayouts);
}
