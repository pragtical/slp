import groovy.util.regex.RegexGuard;

/** Use `groovy.util.regex.RegexGuard` to access these members. */
class RegexGuard {

  /** Runtime hook used by Groovy's regex operators and extension methods: wraps the input so that reads are guarded when an ambient guard (see guard(long, Closure)) is active on the current thread, and returns the input unchanged otherwise. */
  static CharSequence ambientGuard(CharSequence input);

  /** Runtime hook used by the SafeRegex transform: equivalent to matcher(Object, Object, long) but with the operands in the =~ operator's order, so that a rewritten expression still evaluates its operands left to right, exactly as the original did. */
  static Matcher findRegex(Object input, Object pattern, long millis);

  /** Variant of guard(CharSequence, long) taking the timeout as a Duration. */
  static CharSequence guard(CharSequence input, Duration timeout);

  /** Wraps a character sequence so that reads beyond the deadline throw RegexTimeoutException.  */
  static CharSequence guard(CharSequence input, long millis);

  /** Variant of guard(long, Closure) taking the timeout as a Duration. */
  <T> public static T guard(Duration timeout, Closure<T> closure);

  /** Runs the closure with an ambient regex timeout active on the current thread and returns the closure's result. While active, every regex evaluation reached through Groovy's regex operators (==~, =~, and switch/case, grep and in against a Pattern) or the CharSequence extension methods (find, findAll, findGroups, findAllGroups, eachMatch, matches, replaceAll, replaceFirst, splitEachLine, ...) is guarded: each individual evaluation that exceeds the timeout throws RegexTimeoutException. */
  <T> public static T guard(long millis, Closure<T> closure);

  /** Variant of matcher(Object, Object, long) taking the timeout as a Duration. */
  static Matcher matcher(Object pattern, Object input, Duration timeout);

  /** Creates a matcher of the pattern over deadline-guarded input, like the =~ operator. Matcher operations that read the input, e.g. find() or matches(), throw RegexTimeoutException once the deadline, measured from this call, has passed. */
  static Matcher matcher(Object pattern, Object input, long millis);

  /** Variant of matches(Object, Object, long) taking the timeout as a Duration. */
  static boolean matches(Object pattern, Object input, Duration timeout);

  /** Matches the whole input against the pattern like the ==~ operator, giving up once the timeout has elapsed. Follows the operator's conventions: a null pattern or input yields false, non-Pattern patterns and non-String inputs are converted via their default string representation, and the matcher is stored for Matcher.lastMatcher. */
  static boolean matches(Object pattern, Object input, long millis);

  /** Runtime hook used by the SafeRegex transform: equivalent to matches(Object, Object, long) but with the operands in the ==~ operator's order, so that a rewritten expression still evaluates its operands left to right, exactly as the original did. */
  static boolean matchRegex(Object input, Object pattern, long millis);

  /** Runtime hook used by Groovy's regex extension methods: normalizes an input for regex evaluation. A String, or a sequence guarded via guard(CharSequence, long), is passed through, so an attached deadline is honoured by the evaluation; any other sequence (e.g. a GString or StringBuilder) is snapshotted via toString(), as the extension methods have always done. An ambient guard (see guard(long, Closure)), if active, is then applied on top. */
  static CharSequence prepare(CharSequence input);

}
