import java.text.RuleBasedCollator;

/**
 * The `RuleBasedCollator` class is a concrete subclass of `Collator` that provides a simple, data-driven, table collator.
 */
public class RuleBasedCollator extends Collator {

  /**
   * RuleBasedCollator constructor.
   * @param rules the collation rules to build the collation table from.
   * @throws ParseException A format exception will be thrown if the build process of the rules fails. For example, build rule "a < ? < d" will cause the constructor to throw the ParseException because the '?' is not quoted.
   */
  public RuleBasedCollator(String rules);

  /**
   * Gets the table-based rules for the collation object.
   * @return returns the collation rules that the table collation object was created from.
   */
  public String getRules();

  /**
   * Returns a CollationElementIterator for the given String.
   * @param source the string to be collated
   * @return a `CollationElementIterator` object
   */
  public CollationElementIterator getCollationElementIterator(String source);

  /**
   * Returns a CollationElementIterator for the given CharacterIterator.
   * @param source the character iterator to be collated
   * @return a `CollationElementIterator` object
   */
  public CollationElementIterator getCollationElementIterator(CharacterIterator source);

  /**
   * Compares the character data stored in two different strings based on the collation rules.
   * @throws NullPointerException if `source` or `target` is null.
   */
  public int compare(String source, String target);

  /**
   * Transforms the string into a series of characters that can be compared with CollationKey.compareTo.
   */
  public CollationKey getCollationKey(String source);

  /**
   * Standard override; no change in semantics.
   */
  public Object clone();

  /**
   * Compares the equality of two collation objects.
   * @param obj the table-based collation object to be compared with this.
   * @return true if the current table-based collation object is the same as the table-based collation object obj; false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Generates the hash code for the table-based collation object
   */
  public int hashCode();
}
