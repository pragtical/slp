import groovy.beans.BindableASTTransformation;

/** Use `groovy.beans.BindableASTTransformation` to access these members. */
class BindableASTTransformation {

  /** Convenience method to see if an annotated node is @Bindable. */
  static boolean hasBindableAnnotation(AnnotatedNode node);

  /** Handles the bulk of the processing, mostly delegating to other methods. */
  void visit(ASTNode[] nodes, SourceUnit source);

}
