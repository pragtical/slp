import java.io.ObjectInputFilter;

/**
 * Filter classes, array lengths, and graph metrics during deserialization.
 */
public interface ObjectInputFilter {

  /**
   * Check the class, array length, number of object references, depth, stream size, and other available filtering information.
   * @param filterInfo provides information about the current object being deserialized, if any, and the status of the `ObjectInputStream`
   * @return `Status.ALLOWED` if accepted, `Status.REJECTED` if rejected, `Status.UNDECIDED` if undecided.
   */
  public Status checkInput(FilterInfo filterInfo);

  /**
   * Returns a filter that returns `Status.ALLOWED` if the predicate on the class is `true`.
   * @param predicate a predicate to test a non-null Class
   * @param otherStatus a Status to use if the predicate is `false`
   * @return a filter that returns `ALLOWED` if the predicate on the class is `true`
   */
  public static ObjectInputFilter allowFilter(Predicate<Class<?>> predicate, Status otherStatus);

  /**
   * Returns a filter that returns `Status.REJECTED` if the predicate on the class is `true`.
   * @param predicate a predicate to test a non-null Class
   * @param otherStatus a Status to use if the predicate is `false`
   * @return returns a filter that returns `REJECTED` if the predicate on the class is `true`
   */
  public static ObjectInputFilter rejectFilter(Predicate<Class<?>> predicate, Status otherStatus);

  /**
   * Returns a filter that merges the status of a filter and another filter.
   * @param filter a filter
   * @param anotherFilter a filter to be merged with the filter, may be `null`
   * @return an `ObjectInputFilter` that merges the status of the filter and another filter
   */
  public static ObjectInputFilter merge(ObjectInputFilter filter, ObjectInputFilter anotherFilter);

  /**
   * Returns a filter that invokes a given filter and maps `UNDECIDED` to `REJECTED` for classes, with some special cases, and otherwise returns the status.
   * @param filter a filter
   * @return an `ObjectInputFilter` that maps an `Status#UNDECIDED` status to `Status#REJECTED` for classes, otherwise returns the filter status
   */
  public static ObjectInputFilter rejectUndecidedClass(ObjectInputFilter filter);
}
