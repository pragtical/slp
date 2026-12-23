import java.util.Observable;

/**
 * This class represents an observable object, or "data" in the model-view paradigm.
 */
public class Observable {

  /**
   * Construct an Observable with zero Observers.
   */
  public Observable();

  /**
   * Adds an observer to the set of observers for this object, provided that it is not the same as some observer already in the set.
   * @param o an observer to be added.
   * @throws NullPointerException if the parameter o is null.
   */
  public void addObserver(Observer o);

  /**
   * Deletes an observer from the set of observers of this object.
   * @param o the observer to be deleted.
   */
  public void deleteObserver(Observer o);

  /**
   * If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer changed.
   */
  public void notifyObservers();

  /**
   * If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer changed.
   * @param arg any object.
   */
  public void notifyObservers(Object arg);

  /**
   * Clears the observer list so that this object no longer has any observers.
   */
  public void deleteObservers();

  /**
   * Tests if this object has changed.
   * @return `true` if and only if the `setChanged` method has been called more recently than the `clearChanged` method on this object; `false` otherwise.
   */
  public boolean hasChanged();

  /**
   * Returns the number of observers of this `Observable` object.
   * @return the number of observers of this object.
   */
  public int countObservers();
}
