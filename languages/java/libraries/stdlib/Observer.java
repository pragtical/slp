import java.util.Observer;

/**
 * A class can implement the `Observer` interface when it wants to be informed of changes in observable objects.
 */
public interface Observer {

  /**
   * This method is called whenever the observed object is changed.
   * @param o the observable object.
   * @param arg an argument passed to the `notifyObservers` method.
   */
  public void update(Observable o, Object arg);
}
