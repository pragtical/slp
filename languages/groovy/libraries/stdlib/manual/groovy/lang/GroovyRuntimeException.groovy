import groovy.lang.GroovyRuntimeException;

/** Use `groovy.lang.GroovyRuntimeException` to access these members. */
class GroovyRuntimeException {

  /** Returns the message including location information when available. */
  String getMessage();

  /** Returns the detail message without appended location information. */
  String getMessageWithoutLocationText();

  /** Returns the related module, if any. */
  ModuleNode getModule();

  /** Returns the related AST node, if any. */
  ASTNode getNode();

  /** Sets the module used when reporting location information. */
  void setModule(ModuleNode module);

}
