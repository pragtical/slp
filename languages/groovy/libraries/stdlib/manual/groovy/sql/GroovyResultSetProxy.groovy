import groovy.sql.GroovyResultSetProxy;

/** Use `groovy.sql.GroovyResultSetProxy` to access these members. */
class GroovyResultSetProxy {

  /** Gets a proxy instance that can be used as GroovyResultSet. */
  GroovyResultSet getImpl();

  /** Invokes a method for the GroovyResultSet. This will try to invoke the given method first on the extension and then on the result set given as proxy parameter. */
  Object invoke(Object proxy, Method method, Object[] args);

}
