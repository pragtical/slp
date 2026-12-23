import groovy.text.SimpleTemplateEngine;

/** Use `groovy.text.SimpleTemplateEngine` to access these members. */
class SimpleTemplateEngine {

  /** Compiles template source from the supplied reader. */
  Template createTemplate(Reader reader);

  /** Indicates whether backslashes are escaped while parsing template source. */
  boolean isEscapeBackslash();

  /** Indicates whether generated template scripts are printed during compilation. */
  boolean isVerbose();

  /** Controls whether backslashes in template source should be preserved using the legacy GROOVY-4585 behavior. */
  void setEscapeBackslash(boolean escapeBackslash);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/text/SimpleTemplateEngine.html */
  void setVerbose(boolean verbose);

}
