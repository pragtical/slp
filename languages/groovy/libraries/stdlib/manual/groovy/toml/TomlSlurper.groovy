import groovy.toml.TomlSlurper;

/** Use `groovy.toml.TomlSlurper` to access these members. */
class TomlSlurper {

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

  /** Parse TOML from a file into a typed object. */
  <T> public T parseAs(Class<T> type, File file);

  /** Parse TOML from an input stream into a typed object. */
  <T> public T parseAs(Class<T> type, InputStream stream);

  /** Parse TOML from a reader into a typed object. */
  <T> public T parseAs(Class<T> type, Reader reader);

  /** Parse TOML from a path into a typed object. */
  <T> public T parseAs(Class<T> type, Path path);

  /** Parse the content of the specified toml into a tree of Nodes. */
  Object parseText(String toml);

  /** Parse the content of the specified TOML text into a typed object using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations for property mapping and type conversion. */
  <T> public T parseTextAs(Class<T> type, String toml);

  /** Chooses what a string in full ISO-8601 or JSON-date form becomes, matching the date handling JsonSlurper offers. The default is JsonDateHandling.STRING: a date-like string is left as a String, which is what this slurper has always produced. A date carrying no time, such as "2026-09-04", is left as a String whatever is chosen here. */
  TomlSlurper setDateHandling(JsonDateHandling dateHandling);

}
