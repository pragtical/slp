/**
 * Thrown when an application tries to access an enum constant by name and the enum type contains no constant with the specified name.
 */
public class EnumConstantNotPresentException extends RuntimeException {

  /**
   * Constructs an `EnumConstantNotPresentException` for the specified constant.
   * @param enumType the type of the missing enum constant
   * @param constantName the name of the missing enum constant
   */
  public EnumConstantNotPresentException(Class<? extends Enum> enumType, String constantName);

  /**
   * Returns the type of the missing enum constant.
   * @return the type of the missing enum constant
   */
  public Class<? extends Enum> enumType();

  /**
   * Returns the name of the missing enum constant.
   * @return the name of the missing enum constant
   */
  public String constantName();
}
