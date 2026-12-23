import java.util.EventObject;

/**
 * The root class from which all event state objects shall be derived.
 */
public class EventObject extends Serializable {

  /**
   * Constructs a prototypical Event.
   * @param source the object on which the Event initially occurred
   * @throws IllegalArgumentException if source is null
   */
  public EventObject(Object source);

  /**
   * The object on which the Event initially occurred.
   * @return the object on which the Event initially occurred
   */
  public Object getSource();

  /**
   * Returns a String representation of this EventObject.
   * @return a String representation of this EventObject
   */
  public String toString();
}
