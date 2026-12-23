import groovy.lang.Tuple4;

/** Use `groovy.lang.Tuple4` to access these members. */
class Tuple4 {

  /** * Creates and returns a copy of this object. The precise meaning of "copy" may depend on the class of the object. The general intent is that, for any object x, the expression: */
  Tuple4<T1, T2, T3, T4> clone();

  /** Returns the first element. */
  @Deprecatedpublic T1 getFirst();

  /** Returns the fourth element. */
  @Deprecatedpublic T4 getFourth();

  /** Returns the second element. */
  @Deprecatedpublic T2 getSecond();

  /** Returns the third element. */
  @Deprecatedpublic T3 getThird();

  /** Returns the first element. */
  T1 getV1();

  /** Returns the second element. */
  T2 getV2();

  /** Returns the third element. */
  T3 getV3();

  /** Returns the fourth element. */
  T4 getV4();

}
