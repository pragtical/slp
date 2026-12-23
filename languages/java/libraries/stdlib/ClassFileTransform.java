import java.lang.classfile.ClassFileTransform;

/**
 * A transformation on a `CompoundElement` by processing its individual member elements and sending the results to a `ClassFileBuilder`, through `ClassFileBuilder#transform`.
 */
public interface ClassFileTransform {

  /**
   * Transform an element by taking the appropriate actions on the builder.
   * @param builder the builder for the new entity
   * @param element the element
   */
  public void accept(B builder, E element);

  /**
   * Take any final action during transformation of a classfile entity.
   * @param builder the builder for the new entity
   */
  public void atEnd(B builder);

  /**
   * Take any preliminary action during transformation of a classfile entity.
   * @param builder the builder for the new entity
   */
  public void atStart(B builder);

  /**
   * Chain this transform with another; elements presented to the builder of this transform will become the input to the next transform.
   * @param next the downstream transform
   * @return the chained transform
   */
  public C andThen(C next);
}
