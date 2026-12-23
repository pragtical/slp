import groovy.beans.ListenerListASTTransformation;

/** Use `groovy.beans.ListenerListASTTransformation` to access these members. */
class ListenerListASTTransformation {

  /** * The method is invoked when an AST Transformation is active. For local transformations, it is invoked once * each time the local annotation is encountered. For global transformations, it is invoked once for every source * unit, which is typically a source file. * * */
  @SuppressWarnings(value="Instanceof")void visit(ASTNode[] nodes, SourceUnit source);

}
