import java.util.PrimitiveIterator;

/**
 * A base type for primitive specializations of `Iterator`.
 */
public interface PrimitiveIterator extends Iterator {

  /**
   * Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
   * @param action The action to be performed for each element
   * @throws NullPointerException if the specified action is null
   */
  public void forEachRemaining(T_CONS action);
}
