import groovy.text.markup.TemplateConfiguration;

/** Use `groovy.text.markup.TemplateConfiguration` to access these members. */
class TemplateConfiguration {

  /** Returns the indentation unit inserted when automatic indentation is enabled. */
  String getAutoIndentString();

  /** Returns the base class used for generated template scripts. */
  Class<? extends BaseTemplate> getBaseTemplateClass();

  /** Call `TemplateConfiguration.getDeclarationEncoding()`. */
  String getDeclarationEncoding();

  /** Returns the locale used when resolving localized templates. */
  Locale getLocale();

  /** Returns the line separator inserted by BaseTemplate.newLine. */
  String getNewLineString();

  /** Call `TemplateConfiguration.isAutoEscape()`. */
  boolean isAutoEscape();

  /** Call `TemplateConfiguration.isAutoIndent()`. */
  boolean isAutoIndent();

  /** Indicates whether source layout should automatically insert line separators. */
  boolean isAutoNewLine();

  /** Indicates whether templates resolved from external resources are cached. */
  boolean isCacheTemplates();

  /** Call `TemplateConfiguration.isExpandEmptyElements()`. */
  boolean isExpandEmptyElements();

  /** Call `TemplateConfiguration.isUseDoubleQuotes()`. */
  boolean isUseDoubleQuotes();

  /** Set to true if you want variables in the model which are assignable to CharSequence to be escaped automatically in templates. If this flag is set to true and that you want a value not to be automatically escaped, then you need to use ${unescaped.variable} instead of $variable */
  void setAutoEscape(boolean autoEscape);

  /** Set this to true if you want the template engine to render indents automatically. In that case, the supplied writer is wrapped into a DelegatingIndentWriter and indents are inserted after each call to newLine. */
  void setAutoIndent(boolean autoIndent);

  /** Sets the indentation unit inserted when automatic indentation is enabled. */
  void setAutoIndentString(String autoIndentString);

  /** Sets whether source layout should automatically insert line separators. */
  void setAutoNewLine(boolean autoNewLine);

  /** Set the template base class. You can use a distinct template class to provide more statically available data to your templates. */
  void setBaseTemplateClass(Class<? extends BaseTemplate> baseTemplateClass);

  /** If cache is enabled, then templates are compiled once for each source (URL or File). It is recommended to keep this flag to true unless you are in development mode and want automatic reloading of templates. */
  void setCacheTemplates(boolean cacheTemplates);

  /** Set the encoding used to write the declaration header. Note that it is the responsibility of the user to ensure that it matches the writer encoding. */
  void setDeclarationEncoding(String declarationEncoding);

  /** Sets whether empty elements should be expanded into explicit opening and closing tags. */
  void setExpandEmptyElements(boolean expandEmptyElements);

  /** Sets the locale used when resolving localized templates. */
  void setLocale(Locale locale);

  /** Sets the line separator inserted by BaseTemplate.newLine. */
  void setNewLineString(String newLineString);

  /** Sets whether attributes should be rendered with double quotes. */
  void setUseDoubleQuotes(boolean useDoubleQuotes);

}
