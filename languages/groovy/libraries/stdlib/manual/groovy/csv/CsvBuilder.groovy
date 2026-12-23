import groovy.csv.CsvBuilder;

/** Use `groovy.csv.CsvBuilder` to access these members. */
class CsvBuilder {

  /** Build CSV from a collection of maps. */
  CsvBuilder call(Collection<? extends Map<String, ?>> data);

  /** Set the quote character (default: double-quote). */
  CsvBuilder setQuoteChar(char quoteChar);

  /** Set the column separator character (default: comma). */
  CsvBuilder setSeparator(char separator);

  /** Convert a collection of maps to CSV. The keys of the first map are used as column headers. */
  static String toCsv(Collection<? extends Map<String, ?>> data);

  /** Convert a collection of typed objects to CSV using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations. Columns for records appear in component declaration order; for other classes the order is alphabetical. Use @JsonPropertyOrder on the type to set an explicit column order. */
  <T> public static String toCsv(Collection<T> data, Class<T> type);

  /** Returns the CSV content built so far, or an empty string if no data has been written yet. */
  String toString();

  /** Writes the current CSV content to the supplied writer. */
  Writer writeTo(Writer out);

}
