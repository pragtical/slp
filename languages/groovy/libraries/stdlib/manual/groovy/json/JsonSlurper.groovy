import groovy.json.JsonSlurper;

/** Use `groovy.json.JsonSlurper` to access these members. */
class JsonSlurper {

  /** What a string in a full ISO-8601 or JSON-date form is turned into. */
  JsonDateHandling getDateHandling();

  /** The maximum nesting depth of arrays/objects the parser will accept before throwing a JsonException. This guards the recursive-descent parsers against a small but deeply-nested document driving a StackOverflowError. A value of 0 or less disables the check (restoring the previous, unbounded behaviour). Defaults to BaseJsonParser.DEFAULT_MAX_NESTING_DEPTH, and can be overridden globally with the groovy.json.maxNestingDepth system property. */
  int getMaxNestingDepth();

  /** The maximum length, in characters, of a single number token the parser will accept before throwing a JsonException. Converting a digit run past the long range builds a BigInteger or BigDecimal, and decimal conversion is superlinear in the digit count, so an uncapped token lets a small document cost quadratic CPU. A value of 0 or less disables the check (restoring the previous, unbounded behaviour). Defaults to BaseJsonParser.DEFAULT_MAX_NUMBER_LENGTH, and can be overridden globally with the groovy.json.maxNumberLength system property. */
  int getMaxNumberLength();

  /** The threshold (in characters) that selects which parser strategy the File-based parse methods use: documents smaller than this are parsed in memory, larger ones use a windowing buffer parser. */
  int getMaxSizeForInMemory();

  /** Parser type. */
  JsonParserType getType();

  /** Whether a string in a full ISO-8601 or JSON-date form is returned as a Date rather than as a String. On by default. */
  @Deprecatedpublic boolean isCheckDates();

  /** Turns on buffer chopping for index overlay. */
  boolean isChop();

  /** Turns on buffer lazy chopping for index overlay. */
  boolean isLazyChop();

  /** Parse a JSON data structure from content from a byte array. */
  Object parse(byte[] bytes);

  /** Parse a JSON data structure from content from a byte array. */
  Object parse(byte[] bytes, String charset);

  /** Parse a JSON data structure from content from a char array. */
  Object parse(char[] chars);

  /** Parse a JSON data structure from content within a given File. */
  Object parse(File file);

  /** Parse a JSON data structure from content within a given File. */
  Object parse(File file, String charset);

  /** Parse a JSON data structure from content from an inputStream */
  Object parse(InputStream inputStream);

  /** Parse a JSON data structure from content from an inputStream */
  Object parse(InputStream inputStream, String charset);

  /** Parse a JSON data structure from content from a reader */
  Object parse(Reader reader);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, String charset);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, Map params);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, Map params, String charset);

  /** Parse a JSON data structure from content within a given Path. */
  Object parse(Path path);

  /** Parse a JSON data structure from content within a given Path. */
  Object parse(Path path, String charset);

  /** Parse a JSON data structure from content at a given URL. Convenience variant when using Groovy named parameters for the connection params. */
  Object parse(Map params, URL url, String charset);

  /** Parse a JSON data structure from content at a given URL. Convenience variant when using Groovy named parameters for the connection params. */
  Object parse(@NamedParam(value = "connectTimeout", type = Integer.class)@NamedParam(value = "readTimeout", type = Integer.class)@NamedParam(value = "useCaches", type = Boolean.class)@NamedParam(value = "allowUserInteraction", type = Boolean.class)@NamedParam(value = "requestProperties", type = Map.class)Map<String, ?> params, URL url);

  /** Parse a text representation of a JSON data structure */
  Object parseText(String text);

  /** Sets whether a string in a full ISO-8601 or JSON-date form is returned as a Date rather than as a String. On by default. */
  @Deprecatedpublic JsonSlurper setCheckDates(boolean checkDates);

  /** Turns on buffer chopping for index overlay. */
  JsonSlurper setChop(boolean chop);

  /** Sets what a string in a full ISO-8601 or JSON-date form is turned into. Defaults to JsonDateHandling.UTIL_DATE, which is what a slurper has always produced. */
  JsonSlurper setDateHandling(JsonDateHandling dateHandling);

  /** Turns on buffer lazy chopping for index overlay. */
  JsonSlurper setLazyChop(boolean lazyChop);

  /** Sets the maximum nesting depth of arrays/objects the parser will accept before throwing a JsonException. A value of 0 or less disables the check. */
  JsonSlurper setMaxNestingDepth(int maxNestingDepth);

  /** Sets the maximum length, in characters, of a single number token the parser will accept before throwing a JsonException. A value of 0 or less disables the check. */
  JsonSlurper setMaxNumberLength(int maxNumberLength);

  /** Sets the threshold that selects which parser strategy the File-based parse methods use (see getMaxSizeForInMemory()). */
  JsonSlurper setMaxSizeForInMemory(int maxSizeForInMemory);

  /** Parser type. */
  JsonSlurper setType(JsonParserType type);

}
