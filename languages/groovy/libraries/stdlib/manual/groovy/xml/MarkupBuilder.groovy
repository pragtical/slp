import groovy.xml.MarkupBuilder;

/** Use `groovy.xml.MarkupBuilder` to access these members. */
class MarkupBuilder {

  /** Escapes a single character when required by XML output rules. */
  Optional<String> apply(Character ch);

  /** Returns extra character replacement filters consulted after the default XML escaping rules. */
  List<Function<Character, Optional<String>>> getAdditionalFilters();

  /** Returns true if attribute values are output with double quotes; false if single quotes are used. By default, single quotes are used. */
  boolean getDoubleQuotes();

  /** Property that may be called from within your builder closure to access helper methods, namely MarkupBuilderHelper.yield, MarkupBuilderHelper.yieldUnescaped, MarkupBuilderHelper.pi, MarkupBuilderHelper.xmlDeclaration and MarkupBuilderHelper.comment. */
  MarkupBuilderHelper getMkp();

  /** Returns the escapeAttributes property value. */
  boolean isEscapeAttributes();

  /** Whether empty elements are expanded from <tagName/> to <tagName></tagName>. */
  boolean isExpandEmptyElements();

  /** Determine whether empty attributes will appear in the produced markup. */
  boolean isOmitEmptyAttributes();

  /** Determine whether null attributes will appear in the produced markup. */
  boolean isOmitNullAttributes();

  /** Sets extra character replacement filters consulted after the default XML escaping rules. */
  void setAdditionalFilters(List<Function<Character, Optional<String>>> additionalFilters);

  /** Sets whether the builder outputs attribute values in double quotes or single quotes. */
  void setDoubleQuotes(boolean useDoubleQuotes);

  /** Defaults to true. If set to false then you must escape any special characters within attribute values such as '&', '<', CR/LF, single and double quotes etc. manually as needed. The builder will not guard against producing invalid XML when in this mode and the output may not be able to be parsed/round-tripped but it does give you full control when producing for instance HTML output. */
  void setEscapeAttributes(boolean escapeAttributes);

  /** Whether empty elements are expanded from <tagName/> to <tagName></tagName>. */
  void setExpandEmptyElements(boolean expandEmptyElements);

  /** Allows empty attributes to be removed from the generated markup. */
  void setOmitEmptyAttributes(boolean omitEmptyAttributes);

  /** Allows null attributes to be removed from the generated markup. */
  void setOmitNullAttributes(boolean omitNullAttributes);

}
