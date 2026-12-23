import groovy.servlet.ServletBinding;

/** Use `groovy.servlet.ServletBinding` to access these members. */
class ServletBinding {

  /** Forwards the current request to another resource using the same request and response. */
  void forward(String path);

  /** Call `ServletBinding.getVariable(String name)`. */
  Object getVariable(String name);

  /** Returns the current binding variables after initializing the lazy servlet helpers. */
  Map getVariables();

  /** Includes another resource in the current response. */
  void include(String path);

  /** Sends a redirect response to the supplied location. */
  void redirect(String location);

  /** Binds a servlet variable while protecting the reserved lazy helper names. */
  void setVariable(String name, Object value);

}
