import java.lang.annotation.Target;

/**
 * Indicates the contexts in which an annotation interface is applicable.
 */
public interface Target {

  /**
   * Returns an array of the kinds of elements an annotation interface can be applied to.
   * @return an array of the kinds of elements an annotation interface can be applied to
   */
  public ElementType[] value();
}
