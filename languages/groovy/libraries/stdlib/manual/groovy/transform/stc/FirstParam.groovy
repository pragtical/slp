import groovy.transform.stc.FirstParam;

/** Use `groovy.transform.stc.FirstParam` to access these members. */
class FirstParam {

  /** * * Returns the single parameter signature accepted by the hinted closure. * * */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit unit, ASTNode usage);

}
