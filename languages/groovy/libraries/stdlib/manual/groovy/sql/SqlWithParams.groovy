import groovy.sql.SqlWithParams;

/** Use `groovy.sql.SqlWithParams` to access these members. */
class SqlWithParams {

  /** Returns the positional parameters. */
  List<Object> getParams();

  /** Returns the SQL text. */
  String getSql();

}
