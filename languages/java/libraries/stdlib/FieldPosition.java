import java.text.FieldPosition;

/**
 * `FieldPosition` is a simple class used by `Format` and its subclasses to identify fields in formatted output.
 */
public class FieldPosition {

  /**
   * Creates a FieldPosition object for the given field.
   * @param field the field identifier
   */
  public FieldPosition(int field);

  /**
   * Creates a FieldPosition object for the given field constant.
   * @param attribute Format.Field constant identifying a field
   */
  public FieldPosition(Format.Field attribute);

  /**
   * Creates a `FieldPosition` object for the given field.
   * @param attribute Format.Field constant identifying a field
   * @param fieldID integer constant identifying a field
   */
  public FieldPosition(Format.Field attribute, int fieldID);

  /**
   * Returns the field identifier as an attribute constant from one of the `Field` subclasses.
   * @return Identifier for the field
   */
  public Format.Field getFieldAttribute();

  /**
   * Retrieves the field identifier.
   * @return the field identifier
   */
  public int getField();

  /**
   * Retrieves the index of the first character in the requested field.
   * @return the begin index
   */
  public int getBeginIndex();

  /**
   * Retrieves the index of the character following the last character in the requested field.
   * @return the end index
   */
  public int getEndIndex();

  /**
   * Sets the begin index.
   * @param bi the begin index
   */
  public void setBeginIndex(int bi);

  /**
   * Sets the end index.
   * @param ei the end index
   */
  public void setEndIndex(int ei);

  /**
   * Overrides equals
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code for this FieldPosition.
   */
  public int hashCode();

  /**
   * Return a string representation of this FieldPosition.
   * @return a string representation of this object
   */
  public String toString();
}
