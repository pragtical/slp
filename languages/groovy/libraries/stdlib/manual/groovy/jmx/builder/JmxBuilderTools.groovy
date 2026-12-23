import groovy.jmx.builder.JmxBuilderTools;

/** Use `groovy.jmx.builder.JmxBuilderTools` to access these members. */
class JmxBuilderTools {

  /** Capitalize the string passed. */
  static String capitalize(String value);

  /** Builds a default ObjectName() instance for a given backing POJO/POGO */
  static ObjectName getDefaultObjectName(Object obj);

  /** Returns an MBeanServerConnection instance. It searches for declared MBeanServers from the MBeanServerFactory. If none is found, the default Platform MBeanServer is returned. */
  static MBeanServerConnection getMBeanServer();

  /** Returns the proper type's class name when a short version is provided (i.e. String returns java.lang.String) */
  static String getNormalizedType(String type);

  /** Returns method signature (as Class[]) given the meta map that describes the method. */
  static Class[] getSignatureFromParamInfo(Object params);

  /** Tests whether the provided class implements MBean. It uses the following runes */
  static boolean isClassMBean(Class cls);

  /** Registers an MBean described by the supplied metadata map. */
  static GroovyMBean registerMBeanFromMap(String regPolicy, Map metaMap);

  /** Uncapitalizes a string. */
  static String uncapitalize(String value);

}
