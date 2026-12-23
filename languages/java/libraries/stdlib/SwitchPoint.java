import java.lang.invoke.SwitchPoint;

/**
 * A `SwitchPoint` is an object which can publish state transitions to other threads.
 */
public class SwitchPoint {

  /**
   * Creates a new switch point.
   */
  public SwitchPoint();

  /**
   * Determines if this switch point has been invalidated yet.
   * @return true if this switch point has been invalidated
   */
  public boolean hasBeenInvalidated();

  /**
   * Returns a method handle which always delegates either to the target or the fallback.
   * @param target the method handle selected by the switch point as long as it is valid
   * @param fallback the method handle selected by the switch point after it is invalidated
   * @return a combined method handle which always calls either the target or fallback
   * @throws NullPointerException if either argument is null
   * @throws IllegalArgumentException if the two method types do not match
   */
  public MethodHandle guardWithTest(MethodHandle target, MethodHandle fallback);

  /**
   * Sets all of the given switch points into the invalid state.
   * @param switchPoints an array of call sites to be synchronized
   * @throws NullPointerException if the `switchPoints` array reference is null or the array contains a null
   */
  public static void invalidateAll(SwitchPoint[] switchPoints);
}
