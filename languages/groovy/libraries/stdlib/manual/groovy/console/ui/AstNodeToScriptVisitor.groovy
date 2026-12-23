import groovy.console.ui.AstNodeToScriptVisitor;

/** Use `groovy.console.ui.AstNodeToScriptVisitor` to access these members. */
class AstNodeToScriptVisitor {

  /** Renders the supplied primary class node and optional script body. */
  @Overridevoid call(SourceUnit source, GeneratorContext context, ClassNode classNode);

  /** Executes the supplied block one indentation level deeper. */
  Object indented(Closure block);

  /** Writes text, applying the current indentation rules. */
  void print(Object parameter);

  /** Ensures the output ends with a blank line. */
  Object printDoubleBreak();

  /** Ensures the output ends with a single line break. */
  Object printLineBreak();

  /** This visitor writes directly to its target and does not support println-style output. */
  Object println(Object parameter);

  /** Renders an annotation and its members. */
  void visitAnnotationNode(AnnotationNode node);

  /** Renders an argument list expression. */
  @Overridevoid visitArgumentlistExpression(ArgumentListExpression expression);

  /** Retained for compatibility; delegates to visitArgumentlistExpression(ArgumentListExpression). */
  @Deprecatedvoid visitArgumentlistExpression(ArgumentListExpression expression, boolean showTypesIgnored);

  /** Renders an array expression. */
  @Overridevoid visitArrayExpression(ArrayExpression expression);

  /** Renders an assert statement. */
  @Overridevoid visitAssertStatement(AssertStatement statement);

  /** Renders an attribute access expression. */
  @Overridevoid visitAttributeExpression(AttributeExpression attributeExpression);

  /** Renders a binary or assignment expression. */
  @Overridevoid visitBinaryExpression(BinaryExpression expression);

  /** Renders a bitwise negation expression. */
  @Overridevoid visitBitwiseNegationExpression(BitwiseNegationExpression expression);

  /** Renders a block statement. */
  @Overridevoid visitBlockStatement(BlockStatement block);

  /** Renders a boolean expression. */
  @Overridevoid visitBooleanExpression(BooleanExpression expression);

  /** Renders a break statement. */
  @Overridevoid visitBreakStatement(BreakStatement statement);

  /** Emits a placeholder for a bytecode expression. */
  @Overridevoid visitBytecodeExpression(BytecodeExpression expression);

  /** Renders a switch case. */
  @Overridevoid visitCaseStatement(CaseStatement statement);

  /** Renders a cast or coercion expression. */
  @Overridevoid visitCastExpression(CastExpression expression);

  /** Renders a catch clause. */
  @Overridevoid visitCatchStatement(CatchStatement statement);

  /** Renders a class or interface declaration. */
  @Overridevoid visitClass(ClassNode node);

  /** Renders a class literal expression. */
  @Overridevoid visitClassExpression(ClassExpression expression);

  /** Renders a closure expression. */
  @Overridevoid visitClosureExpression(ClosureExpression expression);

  /** Renders a closure list expression. */
  @Overridevoid visitClosureListExpression(ClosureListExpression expression);

  /** Renders a constant expression. */
  @Overridevoid visitConstantExpression(ConstantExpression expression, boolean unwrapQuotes);

  /** Renders a constructor declaration. */
  @Overridevoid visitConstructor(ConstructorNode node);

  /** Renders a constructor invocation expression. */
  @Overridevoid visitConstructorCallExpression(ConstructorCallExpression expression);

  /** Renders a continue statement. */
  @Overridevoid visitContinueStatement(ContinueStatement statement);

  /** Renders a declaration expression. */
  @Overridevoid visitDeclarationExpression(DeclarationExpression expression);

  /** Renders a do/while-loop statement. */
  @Overridevoid visitDoWhileLoop(DoWhileStatement statement);

  /** Renders a standalone expression statement. */
  @Overridevoid visitExpressionStatement(ExpressionStatement statement);

  /** Renders a field declaration. */
  @Overridevoid visitField(FieldNode node);

  /** Renders a field reference expression. */
  @Overridevoid visitFieldExpression(FieldExpression expression);

  /** Renders a for-loop statement. */
  @Overridevoid visitForLoop(ForStatement statement);

  /** Renders a GString expression. */
  @Overridevoid visitGStringExpression(GStringExpression expression);

  /** Renders an if/else statement. */
  @Overridevoid visitIfElse(IfStatement ifElse);

  /** Writes an import declaration. */
  void visitImport(ImportNode node);

  /** Renders a lambda expression. */
  @Overridevoid visitLambdaExpression(LambdaExpression expression);

  /** Renders a list expression. */
  @Overridevoid visitListExpression(ListExpression expression);

  /** Renders a map entry expression. */
  @Overridevoid visitMapEntryExpression(MapEntryExpression expression);

  /** Renders a map expression. */
  @Overridevoid visitMapExpression(MapExpression expression);

  /** Renders a method or initializer declaration. */
  @Overridevoid visitMethod(MethodNode node);

  /** Renders a method call expression. */
  @Overridevoid visitMethodCallExpression(MethodCallExpression expression);

  /** Renders a method pointer expression. */
  @Overridevoid visitMethodPointerExpression(MethodPointerExpression expression);

  /** Renders a method reference expression. */
  @Overridevoid visitMethodReferenceExpression(MethodReferenceExpression expression);

  /** Renders a logical negation expression. */
  @Overridevoid visitNotExpression(NotExpression expression);

  /** Writes the package declaration for the current source unit. */
  void visitPackage(PackageNode packageNode);

  /** Renders a postfix expression. */
  @Overridevoid visitPostfixExpression(PostfixExpression expression);

  /** Renders a prefix expression. */
  @Overridevoid visitPrefixExpression(PrefixExpression expression);

  /** Skips property rendering because fields already emit the corresponding output. */
  @Overridevoid visitProperty(PropertyNode node);

  /** Renders a property access expression. */
  @Overridevoid visitPropertyExpression(PropertyExpression expression);

  /** Renders a range expression. */
  @Overridevoid visitRangeExpression(RangeExpression expression);

  /** Renders a return statement. */
  @Overridevoid visitReturnStatement(ReturnStatement statement);

  /** Renders an Elvis expression. */
  @Overridevoid visitShortTernaryExpression(ElvisOperatorExpression expression);

  /** Renders a spread expression. */
  @Overridevoid visitSpreadExpression(SpreadExpression expression);

  /** Renders a spread-map expression. */
  @Overridevoid visitSpreadMapExpression(SpreadMapExpression expression);

  /** Renders a static method call expression. */
  @Overridevoid visitStaticMethodCallExpression(StaticMethodCallExpression expression);

  /** Renders a switch statement. */
  @Overridevoid visitSwitch(SwitchStatement statement);

  /** Renders a first-class switch expression (GROOVY-12255). */
  @Overridevoid visitSwitchExpression(SwitchExpression expression);

  /** Renders a synchronized statement. */
  @Overridevoid visitSynchronizedStatement(SynchronizedStatement statement);

  /** Renders a ternary expression. */
  @Overridevoid visitTernaryExpression(TernaryExpression expression);

  /** Renders a throw statement. */
  @Overridevoid visitThrowStatement(ThrowStatement statement);

  /** Renders a try/catch/finally statement. */
  @Overridevoid visitTryCatchFinally(TryCatchStatement statement);

  /** Renders a tuple expression. */
  @Overridevoid visitTupleExpression(TupleExpression expression);

  /** Prints out the type, safely handling arrays. */
  void visitType(ClassNode classNode);

  /** Renders a unary minus expression. */
  @Overridevoid visitUnaryMinusExpression(UnaryMinusExpression expression);

  /** Renders a unary plus expression. */
  @Overridevoid visitUnaryPlusExpression(UnaryPlusExpression expression);

  /** Renders a variable reference. */
  @Overridevoid visitVariableExpression(VariableExpression expression, boolean spacePad);

  /** Renders a while-loop statement. */
  @Overridevoid visitWhileLoop(WhileStatement statement);

  /** Renders a yield statement (GROOVY-12255). */
  @Overridevoid visitYieldStatement(YieldStatement statement);

}
