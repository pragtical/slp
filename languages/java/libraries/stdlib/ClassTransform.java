import java.lang.classfile.ClassTransform;

/**
 * A transformation on streams of `ClassElement`.
 */
public interface ClassTransform extends ClassFileTransform {

  /**
   * A class transform that passes all elements to the builder.
   */
  public static final ClassTransform ACCEPT_ALL;

  /**
   * Creates a stateful class transform from a `Supplier`.
   * @param supplier a `Supplier` that produces a fresh transform object for each traversal
   * @return the stateful class transform
   */
  public static ClassTransform ofStateful(Supplier<ClassTransform> supplier);

  /**
   * Creates a class transform that passes each element through to the builder, and calls the specified function when transformation is complete.
   * @param finisher the function to call when transformation is complete
   * @return the class transform
   */
  public static ClassTransform endHandler(Consumer<ClassBuilder> finisher);

  /**
   * Creates a class transform that passes each element through to the builder, except for those that the supplied `Predicate` returns true for.
   * @param filter the predicate that determines which elements to drop
   * @return the class transform
   */
  public static ClassTransform dropping(Predicate<ClassElement> filter);

  /**
   * Creates a class transform that transforms `MethodModel` elements with the supplied method transform for methods that the supplied `Predicate` returns true for, passing other elements through to the builder.
   * @param filter a predicate that determines which methods to transform
   * @param xform the method transform
   * @return the class transform
   */
  public static ClassTransform transformingMethods(Predicate<MethodModel> filter, MethodTransform xform);

  /**
   * Creates a class transform that transforms `MethodModel` elements with the supplied method transform, passing other elements through to the builder.
   * @param xform the method transform
   * @return the class transform
   */
  public static ClassTransform transformingMethods(MethodTransform xform);

  /**
   * Creates a class transform that transforms the `CodeAttribute` (method body) of `MethodModel` elements with the supplied code transform for methods that the supplied `Predicate` returns true for, passing other elements through to the builder.
   * @param filter a predicate that determines which methods to transform
   * @param xform the code transform
   * @return the class transform
   */
  public static ClassTransform transformingMethodBodies(Predicate<MethodModel> filter, CodeTransform xform);

  /**
   * Creates a class transform that transforms the `CodeAttribute` (method body) of `MethodModel` elements with the supplied code transform, passing other elements through to the builder.
   * @param xform the code transform
   * @return the class transform
   */
  public static ClassTransform transformingMethodBodies(CodeTransform xform);

  /**
   * Creates a class transform that transforms `FieldModel` elements with the supplied field transform, passing other elements through to the builder.
   * @param xform the field transform
   * @return the class transform
   */
  public static ClassTransform transformingFields(FieldTransform xform);

  /**
   * Compose this transform with `t`. Elements emitted by the first transform become the input of the second.
   */
  public ClassTransform andThen(ClassTransform t);
}
