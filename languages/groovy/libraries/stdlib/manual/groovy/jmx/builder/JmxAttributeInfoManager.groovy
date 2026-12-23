import groovy.jmx.builder.JmxAttributeInfoManager;

/** Use `groovy.jmx.builder.JmxAttributeInfoManager` to access these members. */
class JmxAttributeInfoManager {

  /** This method builds a single ModelMBeanAttribute info from a given meta data map object. */
  static ModelMBeanAttributeInfo getAttributeInfoFromMap(Map map);

  /** Generates a list of ModelMBeanAttributeInfo from a list meta data Maps. */
  static List<ModelMBeanAttributeInfo> getAttributeInfosFromMap(Map metaMap);

}
