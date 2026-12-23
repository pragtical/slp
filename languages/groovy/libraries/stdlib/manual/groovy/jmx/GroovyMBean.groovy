import groovy.jmx.GroovyMBean;

/** Use `groovy.jmx.GroovyMBean` to access these members. */
class GroovyMBean {

  /** Description of the specified attribute name. */
  String describeAttribute(String attributeName);

  /** Get the description of the specified operation. This returns a Collection since operations can be overloaded and one operationName can have multiple forms. */
  List<String> describeOperation(String operationName);

  /** Reads an attribute from the wrapped MBean. */
  Object getProperty(String property);

  /** Returns cached metadata for the wrapped MBean. */
  MBeanInfo info();

  /** Invokes an operation on the wrapped MBean. */
  Object invokeMethod(String method, Object arguments);

  /** List of string representations of all the attributes on the MBean. */
  Collection<String> listAttributeDescriptions();

  /** List of the names of each of the attributes on the MBean */
  Collection<String> listAttributeNames();

  /** The values of each of the attributes on the MBean */
  List<String> listAttributeValues();

  /** Description of all the operations available on the MBean. */
  Collection<String> listOperationDescriptions();

  /** Names of all the operations available on the MBean. */
  Collection<String> listOperationNames();

  /** Returns the object name of the wrapped MBean. */
  ObjectName name();

  /** Returns the backing server connection. */
  MBeanServerConnection server();

  /** Writes an attribute on the wrapped MBean. */
  void setProperty(String property, Object value);

  /** Return an end user readable representation of the underlying MBean */
  String toString();

}
