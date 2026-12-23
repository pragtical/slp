import groovy.transform.stc.SingleSignatureClosureHint;

/** Use `groovy.transform.stc.SingleSignatureClosureHint` to access these members. */
class SingleSignatureClosureHint {

  /** Call `SingleSignatureClosureHint.getClosureSignatures(MethodNode node, SourceUnit sourceUnit, CompilationUnit compilationUnit, String[] options, ASTNode usage)`. */
  List<ClassNode> getClosureSignatures(MethodNode node, SourceUnit sourceUnit, CompilationUnit compilationUnit, String[] options, ASTNode usage);

  /** Returns the single parameter signature accepted by the hinted closure. */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit unit, ASTNode usage);

}
