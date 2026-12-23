import java.text.Collator;

/**
 * The `Collator` class performs locale-sensitive `String` comparison.
 */
public class Collator extends Comparator, Cloneable {

  /**
   * Collator strength value.
   */
  public static final int PRIMARY;

  /**
   * Collator strength value.
   */
  public static final int SECONDARY;

  /**
   * Collator strength value.
   */
  public static final int TERTIARY;

  /**
   * Collator strength value.
   */
  public static final int IDENTICAL;

  /**
   * Decomposition mode value.
   */
  public static final int NO_DECOMPOSITION;

  /**
   * Decomposition mode value.
   */
  public static final int CANONICAL_DECOMPOSITION;

  /**
   * Decomposition mode value.
   */
  public static final int FULL_DECOMPOSITION;

  /**
   * Gets the Collator for the current default locale.
   * @return the Collator for the default locale.(for example, en_US)
   */
  public static Collator getInstance();

  /**
   * Gets the Collator for the desired locale.
   * @param desiredLocale the desired locale.
   * @return the Collator for the desired locale.
   */
  public static Collator getInstance(Locale desiredLocale);

  /**
   * Compares the source string to the target string according to the collation rules for this Collator.
   * @param source the source string.
   * @param target the target string.
   * @return Returns an integer value. Value is less than zero if source is less than target, value is zero if source and target are equal, value is greater than zero if source is greater than target.
   */
  public int compare(String source, String target);

  /**
   * Compares its two arguments for order.
   * @return a negative integer, zero, or a positive integer as the first argument is less than, equal to, or greater than the second.
   * @throws ClassCastException the arguments cannot be cast to Strings.
   */
  public int compare(Object o1, Object o2);

  /**
   * Transforms the String into a series of bits that can be compared bitwise to other CollationKeys.
   * @param source the string to be transformed into a collation key.
   * @return the CollationKey for the given String based on this Collator's collation rules. If the source String is null, a null CollationKey is returned.
   */
  public CollationKey getCollationKey(String source);

  /**
   * Convenience method for comparing the equality of two strings based on this Collator's collation rules.
   * @param source the source string to be compared with.
   * @param target the target string to be compared with.
   * @return true if the strings are equal according to the collation rules. false, otherwise.
   */
  public boolean equals(String source, String target);

  /**
   * Returns this Collator's strength property.
   * @return this Collator's current strength property.
   */
  public int getStrength();

  /**
   * Sets this Collator's strength property.
   * @param newStrength the new strength value.
   * @throws IllegalArgumentException If the new strength value is not one of PRIMARY, SECONDARY, TERTIARY or IDENTICAL.
   */
  public void setStrength(int newStrength);

  /**
   * Get the decomposition mode of this Collator.
   * @return the decomposition mode
   */
  public int getDecomposition();

  /**
   * Set the decomposition mode of this Collator.
   * @param decompositionMode the new decomposition mode.
   * @throws IllegalArgumentException If the given value is not a valid decomposition mode.
   */
  public void setDecomposition(int decompositionMode);

  /**
   * Returns an array of all locales for which the `getInstance` methods of this class can return localized instances.
   * @return An array of locales for which localized `Collator` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Overrides Cloneable
   */
  public Object clone();

  /**
   * Compares the equality of two Collators.
   * @param that the Collator to be compared with this.
   * @return true if this Collator is the same as that Collator; false otherwise.
   */
  public boolean equals(Object that);

  /**
   * Generates the hash code for this Collator.
   */
  public int hashCode();
}
