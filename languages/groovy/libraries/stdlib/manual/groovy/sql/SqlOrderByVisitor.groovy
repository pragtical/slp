import groovy.sql.SqlOrderByVisitor;

/** Use `groovy.sql.SqlOrderByVisitor` to access these members. */
class SqlOrderByVisitor {

  /** Returns the SQL ORDER BY fragment built so far. */
  String getOrderBy();

  /** Appends the outermost referenced property name of each property access in the supplied closure body, in source order. */
  void visit(Statement code);

}
