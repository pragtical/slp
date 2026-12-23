import groovy.beans.VetoableASTTransformation;

/** Use `groovy.beans.VetoableASTTransformation` to access these members. */
class VetoableASTTransformation {

  /** Convenience method to see if an annotated node is @Vetoable. */
  static boolean hasVetoableAnnotation(AnnotatedNode node);

  /** Handles the bulk of the processing, mostly delegating to other methods. */
  void visit(ASTNode[] nodes, SourceUnit source);

}
