import java.lang.classfile.ClassFileBuilder;

/**
 * A builder for a `CompoundElement`, which accepts the member elements to be integrated into the built structure.
 */
public interface ClassFileBuilder extends Consumer {

  /**
   * Integrates the member element into the structure being built.
   * @param e the member element
   * @throws IllegalArgumentException if the member element cannot be represented in the `class` file format
   */
  public void accept(E e);

  /**
   * Integrates the member element into the structure being built.
   * @param e the member element
   * @return this builder
   * @throws IllegalArgumentException if the member element cannot be represented in the `class` file format
   */
  public B with(E e);

  /**
   * Returns the constant pool builder associated with this builder.
   */
  public ConstantPoolBuilder constantPool();

  /**
   * Applies a transform to a compound structure, directing results to this builder.
   * @param model the structure to transform
   * @param transform the transform to apply
   * @return this builder
   */
  public B transform(CompoundElement<E> model, ClassFileTransform<?, E, B> transform);
}
