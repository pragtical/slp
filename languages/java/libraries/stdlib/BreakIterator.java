import java.text.BreakIterator;

/**
 * The `BreakIterator` class implements methods for finding the location of boundaries in text.
 */
public class BreakIterator extends Cloneable {

  /**
   * Create a copy of this iterator
   * @return A copy of this
   */
  public Object clone();

  /**
   * DONE is returned by previous(), next(), next(int), preceding(int) and following(int) when either the first or last text boundary has been reached.
   */
  public static final int DONE;

  /**
   * Returns the first boundary.
   * @return The character index of the first text boundary.
   */
  public int first();

  /**
   * Returns the last boundary.
   * @return The character index of the last text boundary.
   */
  public int last();

  /**
   * Returns the nth boundary from the current boundary.
   * @param n which boundary to return. A value of 0 does nothing. Negative values move to previous boundaries and positive values move to later boundaries.
   * @return The character index of the nth boundary from the current position or `BreakIterator.DONE` if either first or last text boundary has been reached.
   */
  public int next(int n);

  /**
   * Returns the boundary following the current boundary.
   * @return The character index of the next text boundary or `BreakIterator.DONE` if the current boundary is the last text boundary. Equivalent to next(1).
   */
  public int next();

  /**
   * Returns the boundary preceding the current boundary.
   * @return The character index of the previous text boundary or `BreakIterator.DONE` if the current boundary is the first text boundary.
   */
  public int previous();

  /**
   * Returns the first boundary following the specified character offset.
   * @param offset the character offset to begin scanning.
   * @return The first boundary after the specified offset or `BreakIterator.DONE` if the last text boundary is passed in as the offset.
   * @throws IllegalArgumentException if the specified offset is less than the first text boundary or greater than the last text boundary.
   */
  public int following(int offset);

  /**
   * Returns the last boundary preceding the specified character offset.
   * @param offset the character offset to begin scanning.
   * @return The last boundary before the specified offset or `BreakIterator.DONE` if the first text boundary is passed in as the offset.
   * @throws IllegalArgumentException if the specified offset is less than the first text boundary or greater than the last text boundary.
   */
  public int preceding(int offset);

  /**
   * Returns true if the specified character offset is a text boundary.
   * @param offset the character offset to check.
   * @return `true` if "offset" is a boundary position, `false` otherwise.
   * @throws IllegalArgumentException if the specified offset is less than the first text boundary or greater than the last text boundary.
   */
  public boolean isBoundary(int offset);

  /**
   * Returns character index of the text boundary that was most recently returned by next(), next(int), previous(), first(), last(), following(int) or preceding(int).
   * @return The text boundary returned from the above methods, first or last text boundary.
   */
  public int current();

  /**
   * Get the text being scanned
   * @return the text being scanned
   */
  public CharacterIterator getText();

  /**
   * Set a new text string to be scanned.
   * @param newText new text to scan.
   */
  public void setText(String newText);

  /**
   * Set a new text for scanning.
   * @param newText new text to scan.
   */
  public void setText(CharacterIterator newText);

  /**
   * Returns a new `BreakIterator` instance for word breaks for the `default locale`.
   * @return A break iterator for word breaks
   */
  public static BreakIterator getWordInstance();

  /**
   * Returns a new `BreakIterator` instance for word breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for word breaks
   * @throws NullPointerException if `locale` is null
   */
  public static BreakIterator getWordInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for line breaks for the `default locale`.
   * @return A break iterator for line breaks
   */
  public static BreakIterator getLineInstance();

  /**
   * Returns a new `BreakIterator` instance for line breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for line breaks
   * @throws NullPointerException if `locale` is null
   */
  public static BreakIterator getLineInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for character breaks for the `default locale`.
   * @return A break iterator for character breaks
   */
  public static BreakIterator getCharacterInstance();

  /**
   * Returns a new `BreakIterator` instance for character breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for character breaks
   * @throws NullPointerException if `locale` is null
   */
  public static BreakIterator getCharacterInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for sentence breaks for the `default locale`.
   * @return A break iterator for sentence breaks
   */
  public static BreakIterator getSentenceInstance();

  /**
   * Returns a new `BreakIterator` instance for sentence breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for sentence breaks
   * @throws NullPointerException if `locale` is null
   */
  public static BreakIterator getSentenceInstance(Locale locale);

  /**
   * Returns an array of all locales for which the `get*Instance` methods of this class can return localized instances.
   * @return An array of locales for which localized `BreakIterator` instances are available.
   */
  public static Locale[] getAvailableLocales();
}
