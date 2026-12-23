import groovy.util.PermutationGenerator;

/** Use `groovy.util.PermutationGenerator` to access these members. */
class PermutationGenerator {

  /** Returns the total number of permutations. */
  BigInteger getTotal();

  /** Returns true if the iteration has more elements. (In other words, returns true if next would return an element rather than throwing an exception.) */
  boolean hasNext();

  /** Generate next permutation (algorithm from Rosen p. 284) */
  List<E> next();

  /** Removes from the underlying collection the last element returned by this iterator (optional operation). This method can be called only once per call to next. */
  void remove();

  /** Resets the generator to its initial state. */
  void reset();

}
