import java.lang.invoke.TypeDescriptor;

/**
 * An entity that has a type descriptor.
 */
public interface TypeDescriptor {

  /**
   * Returns the descriptor string for this `TypeDescriptor` object.
   * @return the descriptor string for this `TypeDescriptor` object
   */
  public String descriptorString();
}
