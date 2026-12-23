import groovy.yaml.YamlSlurper;

/** Use `groovy.yaml.YamlSlurper` to access these members. */
class YamlSlurper {

  /** Returns how a date-like string is handled when parsing. */
  JsonDateHandling getDateHandling();

  /** Parse the content of the specified file into a tree of Nodes. */
  Object parse(File file);

  /** Parse the content of the specified reader into a tree of Nodes. */
  Object parse(InputStream stream);

  /** Parse the content of the specified reader into a tree of Nodes. */
  Object parse(Reader reader);

  /** Parse the content of the specified path into a tree of Nodes. */
  Object parse(Path path);

  /** Parse YAML from a file into a typed object. */
  <T> public T parseAs(Class<T> type, File file);

  /** Parse YAML from an input stream into a typed object. */
  <T> public T parseAs(Class<T> type, InputStream stream);

  /** Parse YAML from a reader into a typed object. */
  <T> public T parseAs(Class<T> type, Reader reader);

  /** Parse YAML from a path into a typed object. */
  <T> public T parseAs(Class<T> type, Path path);

  /** Parse the content of the specified yaml into a tree of Nodes. */
  Object parseText(String yaml);

  /** Parse the content of the specified YAML text into a typed object using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations for property mapping and type conversion. */
  <T> public T parseTextAs(Class<T> type, String yaml);

  /** Chooses what a string in full ISO-8601 or JSON-date form becomes, matching the date handling JsonSlurper offers. The default is JsonDateHandling.STRING: a date-like string is left as a String, which is what this slurper has always produced. A date carrying no time, such as "2026-09-04", is left as a String whatever is chosen here. */
  YamlSlurper setDateHandling(JsonDateHandling dateHandling);

}
