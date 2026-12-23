import groovy.mock.interceptor.LooseExpectation;

/** Use `groovy.mock.interceptor.LooseExpectation` to access these members. */
class LooseExpectation {

  /** Determines whether the recorded demand at the supplied index can satisfy the current call. */
  boolean isEligible(String name, int i);

  /** Match the requested method name against eligible demands. Fail early if no match possible. Return the demand's behavior closure on match. Also skips over names matching ignore filter, if any. */
  Closure match(String name);

  /** verify all calls are in expected range */
  void verify();

}
