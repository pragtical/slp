import scala.collection.mutable.Buffer

/** Members of `scala.collection.mutable.Buffer` from the Scala standard library. */
class Buffer {

  /** Prepends a single element at the front of this Buffer. */
  def prepend(elem: A): this.type

  /** Appends the given elements to this buffer. */
  def append(elem: A): this.type

  /** Appends the elements contained in a iterable object to this buffer. @param elems the iterable object containing the elements to append. @return this Buffer */
  def appendAll(@deprecatedName("xs") elems: IterableOnce[A]): this.type

  /** Prepends the elements contained in a iterable object to this buffer. @param elems the iterable object containing the elements to append. @return this Buffer */
  def prependAll(elems: IterableOnce[A]): this.type

  /** Removes a single element from this buffer, at its first occurrence. If the buffer does not contain that element, it is unchanged. */
  def subtractOne(x: A): this.type

  /** Replaces a slice of elements in this Buffer by another sequence of elements. */
  def patchInPlace(from: Int, patch: scala.collection.IterableOnce[A], replaced: Int): this.type

  /** Removes the first `n` elements from this Buffer. */
  def dropInPlace(n: Int): this.type

  /** Removes the last `n` elements from this Buffer. */
  def dropRightInPlace(n: Int): this.type

  /** Retains the first `n` elements from this Buffer and removes the rest. */
  def takeInPlace(n: Int): this.type

  /** Retains the last `n` elements from this Buffer and removes the rest. */
  def takeRightInPlace(n: Int): this.type

  /** Retains the specified slice from this Buffer and removes the rest. */
  def sliceInPlace(start: Int, end: Int): this.type

  /** Drops the longest prefix of elements that satisfy a predicate. */
  def dropWhileInPlace(p: A => Boolean): this.type

  /** Retains the longest prefix of elements that satisfy a predicate. */
  def takeWhileInPlace(p: A => Boolean): this.type

  /** Appends the given element to this Buffer until a target length is reached. */
  def padToInPlace(len: Int, elem: A): this.type

  /** Replaces the contents of this Buffer with the flatmapped result. */
  def flatMapInPlace(f: A => IterableOnce[A]): this.type

  /** Replaces the contents of this Buffer with the filtered result. */
  def filterInPlace(p: A => Boolean): this.type

}
