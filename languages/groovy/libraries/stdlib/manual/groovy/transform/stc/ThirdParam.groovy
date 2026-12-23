import groovy.transform.stc.ThirdParam;

/** Use `groovy.transform.stc.ThirdParam` to access these members. */
class ThirdParam {

  /** * * Returns the single parameter signature accepted by the hinted closure. * * */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit unit, ASTNode usage);

}
