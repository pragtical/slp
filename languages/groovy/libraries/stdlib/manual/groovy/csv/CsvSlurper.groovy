import groovy.csv.CsvSlurper;

/** Use `groovy.csv.CsvSlurper` to access these members. */
class CsvSlurper {

  /** Parse CSV from a UTF-8 encoded file. */
  List<Map<String, String>> parse(File file);

  /** Parse CSV from a file decoded with the given charset. */
  List<Map<String, String>> parse(File file, Charset charset);

  /** Parse CSV from a UTF-8 encoded input stream. The caller is responsible for closing the stream. */
  List<Map<String, String>> parse(InputStream stream);

  /** Parse CSV from an input stream decoded with the given charset. The caller is responsible for closing the stream. */
  List<Map<String, String>> parse(InputStream stream, Charset charset);

  /** Parse CSV from a reader. When explicit column names have been supplied via setColumns(String...), each row is returned as a map keyed by those names. Otherwise, when useHeader is true (the default), maps are keyed by column headers from the first row. Otherwise, maps are keyed by generated column names c1, c2, ... */
  List<Map<String, String>> parse(Reader reader);

  /** Parse CSV from a UTF-8 encoded path. */
  List<Map<String, String>> parse(Path path);

  /** Parse CSV from a path decoded with the given charset. */
  List<Map<String, String>> parse(Path path, Charset charset);

  /** Parse CSV from a UTF-8 encoded file into typed objects. */
  <T> public List<T> parseAs(Class<T> type, File file);

  /** Parse CSV from a file decoded with the given charset into typed objects. */
  <T> public List<T> parseAs(Class<T> type, File file, Charset charset);

  /** Parse CSV from a reader into typed objects. When explicit column names have been supplied via setColumns(String...), values are bound to properties of those names by position. Otherwise, when useHeader is true (the default), values are bound by the column names in the header row. Otherwise, positional columns are derived from the target type's properties: component declaration order for records, alphabetical order for other classes. Use @JsonPropertyOrder on the type to set an explicit column order. */
  <T> public List<T> parseAs(Class<T> type, Reader reader);

  /** Parse CSV into typed objects using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations for column mapping and type conversion. */
  <T> public List<T> parseAs(Class<T> type, String csv);

  /** Parse CSV from a UTF-8 encoded path into typed objects. */
  <T> public List<T> parseAs(Class<T> type, Path path);

  /** Parse CSV from a path decoded with the given charset into typed objects. */
  <T> public List<T> parseAs(Class<T> type, Path path, Charset charset);

  /** Parse the content of the specified CSV text. */
  List<Map<String, String>> parseText(String csv);

  /** Set explicit column names, typically for CSV without a header row. When column names are supplied and useHeader is true, the first row is still consumed as a header row but the supplied names take precedence over the names it contains. */
  CsvSlurper setColumns(String columns);

  /** Set explicit column names, typically for CSV without a header row. When column names are supplied and useHeader is true, the first row is still consumed as a header row but the supplied names take precedence over the names it contains. */
  CsvSlurper setColumns(List<String> columns);

  /** Set the quote character (default: double-quote). */
  CsvSlurper setQuoteChar(char quoteChar);

  /** Set the column separator character (default: comma). */
  CsvSlurper setSeparator(char separator);

  /** Set whether the first row is a header row (default: true). */
  CsvSlurper setUseHeader(boolean useHeader);

}
