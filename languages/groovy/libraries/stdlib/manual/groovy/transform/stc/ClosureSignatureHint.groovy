import groovy.transform.stc.ClosureSignatureHint;

/** Use `groovy.transform.stc.ClosureSignatureHint` to access these members. */
class ClosureSignatureHint {

  /** Subclasses should implement this method, which returns the list of accepted closure signatures. */
  List<ClassNode> getClosureSignatures(MethodNode node, SourceUnit sourceUnit, CompilationUnit compilationUnit, String[] options, ASTNode usage);

  /** A helper method which will extract the n-th generic type from a class node. */
  static ClassNode pickGenericType(ClassNode type, int gtIndex);

  /** A helper method which will extract the n-th generic type from the n-th parameter of a method node. */
  static ClassNode pickGenericType(MethodNode node, int parameterIndex, int gtIndex);

}
