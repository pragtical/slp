import groovy.transform.stc.PickAnyArgumentHint;

/** Use `groovy.transform.stc.PickAnyArgumentHint` to access these members. */
class PickAnyArgumentHint {

  /** * Returns the single parameter signature accepted by the hinted closure. * * */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit unit, ASTNode usage);

}
