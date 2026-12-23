import java.lang.constant.Constable;

/**
 * Represents a type which is constable.
 */
public interface Constable {

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, if one can be constructed, or an empty `Optional` if one cannot be constructed.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<? extends ConstantDesc> describeConstable();
}
