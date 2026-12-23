import groovy.json.JsonGenerator;

/** Use `groovy.json.JsonGenerator` to access these members. */
class JsonGenerator {

  /** Converts a given object. */
  Object convert(Object value, String key);

  /** Returns true if this converter can handle conversions of the given type. */
  boolean handles(Class<?> type);

  /** Indicates whether this JsonGenerator is configured to exclude fields by the given name. */
  boolean isExcludingFieldsNamed(String name);

  /** Indicates whether this JsonGenerator is configured to exclude values of the given object (may be null). */
  boolean isExcludingValues(Object value);

  /** Registers a closure that will be called when the specified type or subtype is serialized. */
  <T> public JsonGenerator.Options addConverter(Class<T> type, @ClosureParams(value=FromString.class, options={"T","T,String"})Closure<?> closure);

  /** Registers a converter that will be called when a type it handles is encountered. */
  JsonGenerator.Options addConverter(JsonGenerator.Converter converter);

  /** Creates a JsonGenerator that is based on the current options. */
  JsonGenerator build();

  /** Sets the date format that will be used to serialize Date objects. This must be a valid pattern for SimpleDateFormat and the date formatter will be constructed with the default locale of Locale.US. */
  JsonGenerator.Options dateFormat(String format);

  /** Sets the date format that will be used to serialize Date objects. This must be a valid pattern for SimpleDateFormat. */
  JsonGenerator.Options dateFormat(String format, Locale locale);

  /** Disables the escaping of Unicode characters in JSON String values. */
  JsonGenerator.Options disableUnicodeEscaping();

  /** Excludes from the output any fields that match the specified names. */
  JsonGenerator.Options excludeFieldsByName(Iterable<? extends CharSequence> fieldNames);

  /** Excludes from the output any fields that match the specified names. */
  JsonGenerator.Options excludeFieldsByName(CharSequence fieldNames);

  /** Excludes from the output any fields whose type is the same or is assignable to any of the given types. */
  JsonGenerator.Options excludeFieldsByType(Class<?> types);

  /** Excludes from the output any fields whose type is the same or is assignable to any of the given types. */
  JsonGenerator.Options excludeFieldsByType(Iterable<Class<?>> types);

  /** Do not serialize null values. */
  JsonGenerator.Options excludeNulls();

  /** Sets the time zone that will be used to serialize dates. */
  JsonGenerator.Options timezone(String timezone);

  /** Converts an object to its JSON representation. */
  String toJson(Object object);

}
