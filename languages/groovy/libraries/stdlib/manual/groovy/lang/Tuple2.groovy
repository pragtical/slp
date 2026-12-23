import groovy.lang.Tuple2;

/** Use `groovy.lang.Tuple2` to access these members. */
class Tuple2 {

  /** * Creates and returns a copy of this object. The precise meaning of "copy" may depend on the class of the object. The general intent is that, for any object x, the expression: */
  Tuple2<T1, T2> clone();

  /** Returns the first element. */
  @Deprecatedpublic T1 getFirst();

  /** Returns the second element. */
  @Deprecatedpublic T2 getSecond();

  /** Returns the first element. */
  T1 getV1();

  /** Returns the second element. */
  T2 getV2();

}
