import java.lang.classfile.MethodTransform;

/**
 * A transformation on streams of `MethodElement`.
 */
public interface MethodTransform extends ClassFileTransform {

  /**
   * A method transform that passes all elements to the builder.
   */
  public static final MethodTransform ACCEPT_ALL;

  /**
   * Creates a stateful method transform from a `Supplier`.
   * @param supplier a `Supplier` that produces a fresh transform object for each traversal
   * @return the stateful method transform
   */
  public static MethodTransform ofStateful(Supplier<MethodTransform> supplier);

  /**
   * Creates a method transform that passes each element through to the builder, and calls the specified function when transformation is complete.
   * @param finisher the function to call when transformation is complete
   * @return the method transform
   */
  public static MethodTransform endHandler(Consumer<MethodBuilder> finisher);

  /**
   * Creates a method transform that passes each element through to the builder, except for those that the supplied `Predicate` is true for.
   * @param filter the predicate that determines which elements to drop
   * @return the method transform
   */
  public static MethodTransform dropping(Predicate<MethodElement> filter);

  /**
   * Creates a method transform that transforms `CodeModel` elements with the supplied code transform, passing every other element through to the builder.
   * @param xform the method transform
   * @return the class transform
   */
  public static MethodTransform transformingCode(CodeTransform xform);

  /**
   * Compose this transform with `t`. Elements emitted by the first transform become the input of the second.
   */
  public MethodTransform andThen(MethodTransform t);
}
