import java.lang.classfile.TypeAnnotation;

/**
 * Models a `type_annotation` structure (JVMS 4.7.20).
 */
public interface TypeAnnotation {

  /**
   * {@return information describing precisely which type in a declaration or expression is annotated}
   */
  public TargetInfo targetInfo();

  /**
   * Returns which part of the type indicated by `#targetInfo()` is annotated.
   */
  public List<TypePathComponent> targetPath();

  /**
   * Returns the annotation applied to the part indicated by `#targetPath()`.
   */
  public Annotation annotation();

  /**
   * Returns a `type_annotation` structure.
   * @param targetInfo which type in a declaration or expression is annotated
   * @param targetPath which part of the type is annotated
   * @param annotation the annotation
   * @throws IllegalArgumentException if the size of `targetPath` exceeds the limit of `u1`
   */
  public static TypeAnnotation of(TargetInfo targetInfo, List<TypePathComponent> targetPath, Annotation annotation);
}
