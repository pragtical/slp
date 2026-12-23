import groovy.jmx.builder.JmxBeanInfoManager;

/** Use `groovy.jmx.builder.JmxBeanInfoManager` to access these members. */
class JmxBeanInfoManager {

  /** Builds a default JMX ObjectName instance using meta data from object. */
  static ObjectName buildDefaultObjectName(String defaultDomain, String defaultType, Object object);

  /** Returns a fully-realized ModelMBeanInfo object from info gathered from the associated meta map. */
  static ModelMBeanInfo getModelMBeanInfoFromMap(Map map);

}
