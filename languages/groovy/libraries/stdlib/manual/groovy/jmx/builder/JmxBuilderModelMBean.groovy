import groovy.jmx.builder.JmxBuilderModelMBean;

/** Use `groovy.jmx.builder.JmxBuilderModelMBean` to access these members. */
class JmxBuilderModelMBean {

  /** Sets up event listeners for this MBean as described in the descriptor. The descriptor contains a map with layout {item -> Map[event:"...", from:ObjectName, callback:&Closure],...,} */
  void addEventListeners(MBeanServer server, Map<String, Map<String, Object>> descriptor);

  /** Registers listeners for operation calls (i.e. method, getter, and setter calls) when invoked on this bean from the MBeanServer. Descriptor should contain a map with layout item -> [Map[methodListener:[target:"", tpe:"", callback:&Closure], ... ,]] */
  void addOperationCallListeners(Map<String, Map<String, Map<String, Object>>> descriptor);

  /** Handles notifications received by this model MBean. */
  void handleNotification(Notification note, Object handback);

  /** Invokes the named operation and emits any configured call notifications. */
  Object invoke(String opName, Object[] opArgs, String[] signature);

  /** Updates the managed resource exposed by this model MBean. */
  void setManagedResource(Object obj);

}
