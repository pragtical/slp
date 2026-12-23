import groovy.jmx.builder.JmxBuilder;

/** Use `groovy.jmx.builder.JmxBuilder` to access these members. */
class JmxBuilder {

  /** Returns the default domain used when generating object names. */
  String getDefaultJmxNameDomain();

  /** Returns the default type used when generating object names. */
  String getDefaultJmxNameType();

  /** Returns the active MBean server connection, creating the default one on demand. */
  MBeanServerConnection getMBeanServer();

  /** Returns the current builder mode. */
  String getMode();

  /** Sets the default domain used when generating object names. */
  void setDefaultJmxNameDomain(String domain);

  /** Sets the default type used when generating object names. */
  void setDefaultJmxNameType(String type);

  /** Replaces the active MBean server connection. */
  void setMBeanServer(MBeanServerConnection svr);

  /** Sets the builder mode. */
  void setMode(String mode);

}
