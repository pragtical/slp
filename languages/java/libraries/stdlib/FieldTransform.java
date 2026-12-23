import java.lang.classfile.FieldTransform;

/**
 * A transformation on streams of `FieldElement`.
 */
public interface FieldTransform extends ClassFileTransform {

  /**
   * A field transform that passes all elements to the builder.
   */
  public static final FieldTransform ACCEPT_ALL;

  /**
   * Creates a stateful field transform from a `Supplier`.
   * @param supplier a `Supplier` that produces a fresh transform object for each traversal
   * @return the stateful field transform
   */
  public static FieldTransform ofStateful(Supplier<FieldTransform> supplier);

  /**
   * Creates a field transform that passes each element through to the builder, and calls the specified function when transformation is complete.
   * @param finisher the function to call when transformation is complete
   * @return the field transform
   */
  public static FieldTransform endHandler(Consumer<FieldBuilder> finisher);

  /**
   * Creates a field transform that passes each element through to the builder, except for those that the supplied `Predicate` is true for.
   * @param filter the predicate that determines which elements to drop
   * @return the field transform
   */
  public static FieldTransform dropping(Predicate<FieldElement> filter);

  /**
   * Compose this transform with `t`. Elements emitted by the first transform become the input of the second.
   */
  public FieldTransform andThen(FieldTransform t);
}
