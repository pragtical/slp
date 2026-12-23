import groovy.mock.interceptor.StrictExpectation;

/** Use `groovy.mock.interceptor.StrictExpectation` to access these members. */
class StrictExpectation {

  /** Match the requested method name against eligible demands. Fail early if no match possible. Return the demand's behavior closure on match. Also skips over names matching ignore filter, if any. */
  Closure match(String name);

  /** verify all calls are in expected range */
  void verify();

}
