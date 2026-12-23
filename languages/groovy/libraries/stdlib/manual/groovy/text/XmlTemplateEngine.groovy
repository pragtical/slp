import groovy.text.XmlTemplateEngine;

/** Use `groovy.text.XmlTemplateEngine` to access these members. */
class XmlTemplateEngine {

  /** Parses XML template source from the supplied reader and compiles it into a template. */
  Template createTemplate(Reader reader);

  /** Returns the indentation string used for pretty-printed XML output. */
  String getIndentation();

  /** Closure that can be used to configure the printer. The printer is passed as a parameter to the closure. */
  void setConfigurePrinter(Closure configurePrinter);

  /** Sets the indentation string used for pretty-printed XML output. */
  void setIndentation(String indentation);

  /** Returns a concise engine name for diagnostics. */
  String toString();

}
