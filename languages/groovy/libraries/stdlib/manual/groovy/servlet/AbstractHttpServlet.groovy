import groovy.servlet.AbstractHttpServlet;

/** Use `groovy.servlet.AbstractHttpServlet` to access these members. */
class AbstractHttpServlet {

  /** Interface method for ResourceContainer. This is used by the GroovyScriptEngine. */
  URLConnection getResourceConnection(String name);

  /** Overrides the generic init method to set some debug flags. */
  void init(ServletConfig config);

}
