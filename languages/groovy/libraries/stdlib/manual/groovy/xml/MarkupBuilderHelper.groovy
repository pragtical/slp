import groovy.xml.MarkupBuilderHelper;

/** Use `groovy.xml.MarkupBuilderHelper` to access these members. */
class MarkupBuilderHelper {

  /** Produce a comment in the output. */
  void comment(String value);

  /** Produce an XML processing instruction in the output. For example: */
  void pi(Map<String, Map<String, Object>> args);

  /** Produce an XML declaration in the output. For example: */
  void xmlDeclaration(Map<String, Object> args);

  /** Prints data in the body of the current tag, escaping XML entities. For example: mkp.yield('5 < 7') */
  void yield(Object value);

  /** Prints data in the body of the current tag, escaping XML entities. For example: mkp.yield('5 < 7') */
  void yield(String value);

  /** Print data in the body of the current tag. Does not escape XML entities. For example: mkp.yieldUnescaped('I am <i>happy</i>!'). */
  void yieldUnescaped(Object value);

  /** Print data in the body of the current tag. Does not escape XML entities. For example: mkp.yieldUnescaped('I am <i>happy</i>!'). */
  void yieldUnescaped(String value);

}
