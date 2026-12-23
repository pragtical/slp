import groovy.transform.Immutable;

/** Use `groovy.transform.Immutable` to access these members. */
class Immutable {

  /** No longer used directly but instead collected from ImmutableBase. Remains for legacy handling only. */
  boolean copyWith();

  /** No longer used directly but instead collected from ImmutableOptions. Remains for legacy handling only. */
  Class[] knownImmutableClasses();

  /** No longer used directly but instead collected from ImmutableOptions. Remains for legacy handling only. */
  String[] knownImmutables();

}
