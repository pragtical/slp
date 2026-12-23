import groovy.typecheckers.NullChecker;

/** Use `groovy.typecheckers.NullChecker` to access these members. */
class NullChecker {

  /** Registers null-safety checks for each visited method body and, in strict mode, definite-initialization checks for @NonNull fields of each visited class. */
  @OverrideObject run();

}
