import groovy.time.Timed;

/** Use `groovy.time.Timed` to access these members. */
class Timed {

  /** Returns the record component at the given index: 0 for the result, 1 for the nanos. Supports Groovy's subscript operator and positional multiple assignment. */
  Object getAt(int i);

  /** Returns the elapsed time as a Duration. Exposed to Groovy as the read-only duration property. */
  Duration getDuration();

  /** Returns the elapsed time in whole milliseconds, truncated toward zero. Exposed to Groovy as the read-only millis property. */
  long getMillis();

  /** Returns the number of record components, which is always 2. */
  int size();

  /** Returns the record components, in declaration order, as an unmodifiable list. */
  List<Object> toList();

  /** Returns the record components, in declaration order, as an unmodifiable map keyed by component name. */
  Map<String, Object> toMap();

}
