import java.util.Spliterators;

/**
 * Static classes and methods for operating on or creating instances of `Spliterator` and its primitive specializations `Spliterator.OfInt`, `Spliterator.OfLong`, and `Spliterator.OfDouble`.
 */
public class Spliterators {

  /**
   * Creates an empty `Spliterator`
   * @return An empty spliterator
   */
  public static Spliterator<T> emptySpliterator();

  /**
   * Creates an empty `Spliterator.OfInt`
   * @return An empty spliterator
   */
  public static Spliterator.OfInt emptyIntSpliterator();

  /**
   * Creates an empty `Spliterator.OfLong`
   * @return An empty spliterator
   */
  public static Spliterator.OfLong emptyLongSpliterator();

  /**
   * Creates an empty `Spliterator.OfDouble`
   * @return An empty spliterator
   */
  public static Spliterator.OfDouble emptyDoubleSpliterator();

  /**
   * Creates a `Spliterator` covering the elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   */
  public static Spliterator<T> spliterator(Object[] array, int additionalCharacteristics);

  /**
   * Creates a `Spliterator` covering a range of elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param fromIndex The least index (inclusive) to cover
   * @param toIndex One past the greatest index to cover
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex` is negative, `toIndex` is less than `fromIndex`, or `toIndex` is greater than the array size
   */
  public static Spliterator<T> spliterator(Object[] array, int fromIndex, int toIndex, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfInt` covering the elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   */
  public static Spliterator.OfInt spliterator(int[] array, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfInt` covering a range of elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param fromIndex The least index (inclusive) to cover
   * @param toIndex One past the greatest index to cover
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex` is negative, `toIndex` is less than `fromIndex`, or `toIndex` is greater than the array size
   */
  public static Spliterator.OfInt spliterator(int[] array, int fromIndex, int toIndex, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfLong` covering the elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   */
  public static Spliterator.OfLong spliterator(long[] array, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfLong` covering a range of elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param fromIndex The least index (inclusive) to cover
   * @param toIndex One past the greatest index to cover
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex` is negative, `toIndex` is less than `fromIndex`, or `toIndex` is greater than the array size
   */
  public static Spliterator.OfLong spliterator(long[] array, int fromIndex, int toIndex, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfDouble` covering the elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   */
  public static Spliterator.OfDouble spliterator(double[] array, int additionalCharacteristics);

  /**
   * Creates a `Spliterator.OfDouble` covering a range of elements of a given array, using a customized set of spliterator characteristics.
   * @param array The array, assumed to be unmodified during use
   * @param fromIndex The least index (inclusive) to cover
   * @param toIndex One past the greatest index to cover
   * @param additionalCharacteristics Additional spliterator characteristics of this spliterator's source or elements beyond `SIZED` and `SUBSIZED` which are always reported
   * @return A spliterator for an array
   * @throws NullPointerException if the given array is `null`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex` is negative, `toIndex` is less than `fromIndex`, or `toIndex` is greater than the array size
   */
  public static Spliterator.OfDouble spliterator(double[] array, int fromIndex, int toIndex, int additionalCharacteristics);

  /**
   * Creates a `Spliterator` using the given collection's `iterator` as the source of elements, and reporting its `size` as its initial size.
   * @param c The collection
   * @param characteristics Characteristics of this spliterator's source or elements. The characteristics `SIZED` and `SUBSIZED` are additionally reported unless `CONCURRENT` is supplied.
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given collection is `null`
   */
  public static Spliterator<T> spliterator(Collection<? extends T> c, int characteristics);

  /**
   * Creates a `Spliterator` using a given `Iterator` as the source of elements, and with a given initially reported size.
   * @param iterator The iterator for the source
   * @param size The number of elements in the source, to be reported as initial `estimateSize`
   * @param characteristics Characteristics of this spliterator's source or elements. The characteristics `SIZED` and `SUBSIZED` are additionally reported unless `CONCURRENT` is supplied.
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator<T> spliterator(Iterator<? extends T> iterator, long size, int characteristics);

  /**
   * Creates a `Spliterator` using a given `Iterator` as the source of elements, with no initial size estimate.
   * @param iterator The iterator for the source
   * @param characteristics Characteristics of this spliterator's source or elements (`SIZED` and `SUBSIZED`, if supplied, are ignored and are not reported.)
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator<T> spliteratorUnknownSize(Iterator<? extends T> iterator, int characteristics);

  /**
   * Creates a `Spliterator.OfInt` using a given `IntStream.IntIterator` as the source of elements, and with a given initially reported size.
   * @param iterator The iterator for the source
   * @param size The number of elements in the source, to be reported as initial `estimateSize`.
   * @param characteristics Characteristics of this spliterator's source or elements. The characteristics `SIZED` and `SUBSIZED` are additionally reported unless `CONCURRENT` is supplied.
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfInt spliterator(PrimitiveIterator.OfInt iterator, long size, int characteristics);

  /**
   * Creates a `Spliterator.OfInt` using a given `IntStream.IntIterator` as the source of elements, with no initial size estimate.
   * @param iterator The iterator for the source
   * @param characteristics Characteristics of this spliterator's source or elements (`SIZED` and `SUBSIZED`, if supplied, are ignored and are not reported.)
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfInt spliteratorUnknownSize(PrimitiveIterator.OfInt iterator, int characteristics);

  /**
   * Creates a `Spliterator.OfLong` using a given `LongStream.LongIterator` as the source of elements, and with a given initially reported size.
   * @param iterator The iterator for the source
   * @param size The number of elements in the source, to be reported as initial `estimateSize`.
   * @param characteristics Characteristics of this spliterator's source or elements. The characteristics `SIZED` and `SUBSIZED` are additionally reported unless `CONCURRENT` is supplied.
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfLong spliterator(PrimitiveIterator.OfLong iterator, long size, int characteristics);

  /**
   * Creates a `Spliterator.OfLong` using a given `LongStream.LongIterator` as the source of elements, with no initial size estimate.
   * @param iterator The iterator for the source
   * @param characteristics Characteristics of this spliterator's source or elements (`SIZED` and `SUBSIZED`, if supplied, are ignored and are not reported.)
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfLong spliteratorUnknownSize(PrimitiveIterator.OfLong iterator, int characteristics);

  /**
   * Creates a `Spliterator.OfDouble` using a given `DoubleStream.DoubleIterator` as the source of elements, and with a given initially reported size.
   * @param iterator The iterator for the source
   * @param size The number of elements in the source, to be reported as initial `estimateSize`
   * @param characteristics Characteristics of this spliterator's source or elements. The characteristics `SIZED` and `SUBSIZED` are additionally reported unless `CONCURRENT` is supplied.
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfDouble spliterator(PrimitiveIterator.OfDouble iterator, long size, int characteristics);

  /**
   * Creates a `Spliterator.OfDouble` using a given `DoubleStream.DoubleIterator` as the source of elements, with no initial size estimate.
   * @param iterator The iterator for the source
   * @param characteristics Characteristics of this spliterator's source or elements (`SIZED` and `SUBSIZED`, if supplied, are ignored and are not reported.)
   * @return A spliterator from an iterator
   * @throws NullPointerException if the given iterator is `null`
   */
  public static Spliterator.OfDouble spliteratorUnknownSize(PrimitiveIterator.OfDouble iterator, int characteristics);

  /**
   * Creates an `Iterator` from a `Spliterator`.
   * @param spliterator The spliterator
   * @return An iterator
   * @throws NullPointerException if the given spliterator is `null`
   */
  public static Iterator<T> iterator(Spliterator<? extends T> spliterator);

  /**
   * Creates an `PrimitiveIterator.OfInt` from a `Spliterator.OfInt`.
   * @param spliterator The spliterator
   * @return An iterator
   * @throws NullPointerException if the given spliterator is `null`
   */
  public static PrimitiveIterator.OfInt iterator(Spliterator.OfInt spliterator);

  /**
   * Creates an `PrimitiveIterator.OfLong` from a `Spliterator.OfLong`.
   * @param spliterator The spliterator
   * @return An iterator
   * @throws NullPointerException if the given spliterator is `null`
   */
  public static PrimitiveIterator.OfLong iterator(Spliterator.OfLong spliterator);

  /**
   * Creates an `PrimitiveIterator.OfDouble` from a `Spliterator.OfDouble`.
   * @param spliterator The spliterator
   * @return An iterator
   * @throws NullPointerException if the given spliterator is `null`
   */
  public static PrimitiveIterator.OfDouble iterator(Spliterator.OfDouble spliterator);
}
