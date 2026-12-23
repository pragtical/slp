import java.lang.classfile.CodeTransform;

/**
 * A transformation on streams of `CodeElement`.
 */
public interface CodeTransform extends ClassFileTransform {

  /**
   * A code transform that passes all elements to the builder.
   */
  public static final CodeTransform ACCEPT_ALL;

  /**
   * Creates a stateful code transform from a `Supplier`.
   * @param supplier a `Supplier` that produces a fresh transform object for each traversal
   * @return the stateful code transform
   */
  public static CodeTransform ofStateful(Supplier<CodeTransform> supplier);

  /**
   * Creates a code transform that passes each element through to the builder, and calls the specified function when transformation is complete.
   * @param finisher the function to call when transformation is complete
   * @return the code transform
   */
  public static CodeTransform endHandler(Consumer<CodeBuilder> finisher);

  /**
   * Compose this transform with `t`. Elements emitted by the first transform become the input of the second.
   */
  public CodeTransform andThen(CodeTransform t);
}
