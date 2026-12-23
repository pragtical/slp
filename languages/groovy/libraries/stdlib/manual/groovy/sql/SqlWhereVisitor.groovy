import groovy.sql.SqlWhereVisitor;

/** Use `groovy.sql.SqlWhereVisitor` to access these members. */
class SqlWhereVisitor {

  /** Returns the positional parameters collected while building the SQL fragment. */
  List<Object> getParameters();

  /** Returns the SQL WHERE fragment built so far. */
  String getWhere();

  /** Supplies the closure whose captured variables may be referenced while the SQL fragment is being derived. */
  void setClosure(Closure<?> closure);

  /** Visits a binary expression and renders it as SQL, collecting any literal values as parameters. */
  void visitBinaryExpression(BinaryExpression expression);

  /** Visits the wrapped boolean expression. */
  void visitBooleanExpression(BooleanExpression expression);

  /** Adds a constant value as a positional parameter. */
  void visitConstantExpression(ConstantExpression expression);

  /** Appends a property reference as a column name. */
  void visitPropertyExpression(PropertyExpression expression);

  /** Visits the closure return expression that defines the filter. */
  void visitReturnStatement(ReturnStatement statement);

  /** Resolves a variable captured from the enclosing closure scope and adds it as a positional parameter. */
  void visitVariableExpression(VariableExpression expression);

}
