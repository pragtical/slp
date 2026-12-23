import java.text.AttributedCharacterIterator;

/**
 * An `AttributedCharacterIterator` allows iteration through both text and related attribute information.
 */
public interface AttributedCharacterIterator extends CharacterIterator {

  /**
   * Returns the index of the first character of the run with respect to all attributes containing the current character.
   * @return the index of the first character of the run
   */
  public int getRunStart();

  /**
   * Returns the index of the first character of the run with respect to the given `attribute` containing the current character.
   * @param attribute the desired attribute.
   * @return the index of the first character of the run
   */
  public int getRunStart(Attribute attribute);

  /**
   * Returns the index of the first character of the run with respect to the given `attributes` containing the current character.
   * @param attributes a set of the desired attributes.
   * @return the index of the first character of the run
   */
  public int getRunStart(Set<? extends Attribute> attributes);

  /**
   * Returns the index of the first character following the run with respect to all attributes containing the current character.
   * @return the index of the first character following the run
   */
  public int getRunLimit();

  /**
   * Returns the index of the first character following the run with respect to the given `attribute` containing the current character.
   * @param attribute the desired attribute
   * @return the index of the first character following the run
   */
  public int getRunLimit(Attribute attribute);

  /**
   * Returns the index of the first character following the run with respect to the given `attributes` containing the current character.
   * @param attributes a set of the desired attributes
   * @return the index of the first character following the run
   */
  public int getRunLimit(Set<? extends Attribute> attributes);

  /**
   * Returns a map with the attributes defined on the current character.
   * @return a map with the attributes defined on the current character
   */
  public Map<Attribute, Object> getAttributes();

  /**
   * Returns the value of the named `attribute` for the current character.
   * @param attribute the desired attribute
   * @return the value of the named `attribute` or `null`
   */
  public Object getAttribute(Attribute attribute);

  /**
   * Returns the keys of all attributes defined on the iterator's text range.
   * @return the keys of all attributes
   */
  public Set<Attribute> getAllAttributeKeys();
}
