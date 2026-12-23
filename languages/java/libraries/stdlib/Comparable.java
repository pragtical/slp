/**
 * This interface imposes a total ordering on the objects of each class that implements it.
 */
public interface Comparable {

  /**
   * Compares this object with the specified object for order.
   * @param o the object to be compared.
   * @return a negative integer, zero, or a positive integer as this object is less than, equal to, or greater than the specified object.
   * @throws NullPointerException if the specified object is null
   * @throws ClassCastException if the specified object's type prevents it from being compared to this object.
   */
  public int compareTo(T o);
}
