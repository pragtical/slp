import java.lang.annotation.ElementType;

/**
 * The constants of this enumerated class provide a simple classification of the syntactic locations where annotations may appear in a Java program.
 */
public class ElementType {

  /**
   * Return the ElementType constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ElementType[] values();

  /**
   * Look up a ElementType constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ElementType valueOf(String name);

  /**
   * Class, interface (including annotation interface), enum, or record declaration
   */
  public static final ElementType TYPE;

  /**
   * Field declaration (includes enum constants)
   */
  public static final ElementType FIELD;

  /**
   * Method declaration
   */
  public static final ElementType METHOD;

  /**
   * Formal parameter declaration
   */
  public static final ElementType PARAMETER;

  /**
   * Constructor declaration
   */
  public static final ElementType CONSTRUCTOR;

  /**
   * Local variable declaration
   */
  public static final ElementType LOCAL_VARIABLE;

  /**
   * Annotation interface declaration (Formerly known as an annotation type.)
   */
  public static final ElementType ANNOTATION_TYPE;

  /**
   * Package declaration
   */
  public static final ElementType PACKAGE;

  /**
   * Type parameter declaration
   */
  public static final ElementType TYPE_PARAMETER;

  /**
   * Use of a type
   */
  public static final ElementType TYPE_USE;

  /**
   * Module declaration.
   */
  public static final ElementType MODULE;

  /**
   * Record component
   */
  public static final ElementType RECORD_COMPONENT;
}
