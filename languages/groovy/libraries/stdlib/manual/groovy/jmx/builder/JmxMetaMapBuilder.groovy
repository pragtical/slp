import groovy.jmx.builder.JmxMetaMapBuilder;

/** Use `groovy.jmx.builder.JmxMetaMapBuilder` to access these members. */
class JmxMetaMapBuilder {

  /** Builds attribute meta map with default information from an instance of an object. */
  static Map buildAttributeMapFrom(Object object);

  /** Sanitizes and builds an attribute meta map from a descriptor collection. The collection can either be a map of the form [attribName:[descriptor...],...] or [attribName1,...attribNameN]. The code guests sensible defaults when values are not provided */
  static Map buildAttributeMapFrom(Object object, Object descCollection);

  /** Returns a meta map of constructors from given object. */
  static Map buildConstructorMapFrom(Object object);

  /** Builds a fully normalized constructor meta map. */
  static Map buildConstructorMapFrom(Object object, Object descCollection);

  /** Creates a fully-normalized meta map for a given collection of listeners. */
  static Object buildListenerMapFrom(Object descCollection);

  /** Builds a complete meta map graph for the specified object using default values. All generated attributes are set to read-only. */
  static Map buildObjectMapFrom(Object object);

  /** Builds a complete meta map graph for a given target and descriptor. */
  static Map buildObjectMapFrom(Object object, Object descriptor);

  /** Returns a meta map of operations from given object. */
  static Map buildOperationMapFrom(Object object);

  /** Builds an operation meta map from the supplied descriptor collection. */
  static Map buildOperationMapFrom(Object object, Object descCollection);

  /** Builds a normalized parameter meta map for all params on provided method. */
  static Map buildParameterMapFrom(Object method);

  /** Builds a fully normalized parameter meta map for the method and the given meta map. */
  static Map buildParameterMapFrom(Object method, Object descCollection);

  /** Builds normalized meta map of the provided listener descriptor. */
  static Map createListenerMap(Object descriptor);

}
