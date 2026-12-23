import groovy.transform.stc.SecondParam;

/** Use `groovy.transform.stc.SecondParam` to access these members. */
class SecondParam {

  /** * * Returns the single parameter signature accepted by the hinted closure. * * */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit unit, ASTNode usage);

}
