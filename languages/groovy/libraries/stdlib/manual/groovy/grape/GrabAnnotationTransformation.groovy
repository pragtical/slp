import groovy.grape.GrabAnnotationTransformation;

/** Use `groovy.grape.GrabAnnotationTransformation` to access these members. */
class GrabAnnotationTransformation {

  /** * Provides access to the SourceUnit for error reporting during visitation. * Implementations must override this method. * * */
  SourceUnit getSourceUnit();

  /** * Sets the compilation unit currently applying this transformation. * * */
  void setCompilationUnit(CompilationUnit compilationUnit);

  /** Visits the source module and processes supported Grape annotations. */
  void visit(ASTNode[] nodes, SourceUnit source);

  /** Adds the annotation to the internal target list if a match is found. */
  void visitAnnotations(AnnotatedNode node);

}
