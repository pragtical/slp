import groovy.jmx.builder.JmxOperationInfoManager;

/** Use `groovy.jmx.builder.JmxOperationInfoManager` to access these members. */
class JmxOperationInfoManager {

  /** Build an array of MBeanParameterInfo from the operation's meta map. */
  static List<MBeanParameterInfo> buildParamInfosFromMaps(Map metaMap);

  /** Returns a MBean operation info for getter operation specified by the MetaProperty. Since no meta map is provided, this method will generate all default descriptor values to describe the operation. */
  static ModelMBeanOperationInfo createGetterOperationInfoFromProperty(MetaProperty prop);

  /** Returns a MBean operation info for setter operation specified by the MetaProperty. Since no meta data is provided, this method will generate all default descriptor values to describe operation. */
  static ModelMBeanOperationInfo createSetterOperationInfoFromProperty(MetaProperty prop);

  /** This method extracts ModelMBeanConstructorInfo from provided meta map. It also iterates over any parameters and builds the necessary MBeanParameterInfo array. */
  static ModelMBeanConstructorInfo getConstructorInfoFromMap(Map map);

  /** This method extracts an array of MBeanConstructorInfo from a list of meta maps. */
  static List<ModelMBeanConstructorInfo> getConstructorInfosFromMap(Map metaMap);

  /** Generates a ModelMBeanOperationInfo object from a meta map provided. */
  static ModelMBeanOperationInfo getOperationInfoFromMap(Map map);

  /** This method extracts an array of MBeanOperationInfo from a list of meta maps. */
  static List<ModelMBeanOperationInfo> getOperationInfosFromMap(Map metaMap);

}
