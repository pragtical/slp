import java.lang.annotation.Repeatable;

/**
 * The annotation interface `java.lang.annotation.Repeatable` is used to indicate that the annotation interface whose declaration it (meta-)annotates is repeatable.
 */
public interface Repeatable {

  /**
   * Indicates the containing annotation interface for the repeatable annotation interface.
   * @return the containing annotation interface
   */
  public Class<? extends Annotation> value();
}
