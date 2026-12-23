import groovy.json.DefaultJsonGenerator;

/** Use `groovy.json.DefaultJsonGenerator` to access these members. */
class DefaultJsonGenerator {

  /** Converts a given value. */
  Object convert(Object value, String key);

  /** Any two Converter instances registered for the same type are considered to be equal. This comparison makes managing instances in a Set easier; since there is no chaining of Converters it makes sense to only allow one per type. */
  boolean equals(Object o);

  /** Returns true if this converter can handle conversions of the given type. */
  boolean handles(Class<?> type);

  /** Returns a hash code based on the handled type. */
  int hashCode();

  /** Returns a string form that includes the handled type. */
  String toString();

  /** * Indicates whether this JsonGenerator is configured to exclude fields by * the given name. * * */
  boolean isExcludingFieldsNamed(String name);

  /** * Indicates whether this JsonGenerator is configured to exclude values * of the given object (may be null). * * */
  boolean isExcludingValues(Object value);

  /** * Converts an object to its JSON representation. * * */
  String toJson(Object object);

}
