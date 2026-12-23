import groovy.transform.builder.DefaultStrategy;

/** Use `groovy.transform.builder.DefaultStrategy` to access these members. */
class DefaultStrategy {

  /** Call `DefaultStrategy.build(BuilderASTTransformation transform, AnnotatedNode annotatedNode, AnnotationNode anno)`. */
  void build(BuilderASTTransformation transform, AnnotatedNode annotatedNode, AnnotationNode anno);

  /** Builds a helper builder class for an annotated type. */
  void buildClass(BuilderASTTransformation transform, ClassNode buildee, AnnotationNode anno);

  /** Builds a helper builder class for an annotated factory method. */
  void buildMethod(BuilderASTTransformation transform, MethodNode mNode, AnnotationNode anno);

}
