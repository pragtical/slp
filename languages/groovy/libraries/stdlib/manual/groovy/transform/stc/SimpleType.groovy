import groovy.transform.stc.SimpleType;

/** Use `groovy.transform.stc.SimpleType` to access these members. */
class SimpleType {

  /** * Returns the single parameter signature accepted by the hinted closure. * * */
  ClassNode[] getParameterTypes(MethodNode node, String[] options, SourceUnit sourceUnit, CompilationUnit compilationUnit, ASTNode usage);

}
