import groovy.text.TemplateEngine;

/** Use `groovy.text.TemplateEngine` to access these members. */
class TemplateEngine {

  /** Creates a template from the File contents. If the encoding for the file can be determined, that encoding will be used, otherwise the default encoding will be used. Consider using createTemplate(File, Charset) if you need to explicitly set the encoding. */
  Template createTemplate(File file);

  /** Creates a template from the File contents using the given charset encoding. */
  Template createTemplate(File file, Charset cs);

  /** Creates a template by reading content from the Reader. */
  Template createTemplate(Reader reader);

  /** Creates a template from the String contents. */
  Template createTemplate(String templateText);

  /** Creates a template from the content found at the URL using the default encoding. Please consider using createTemplate(URL, Charset). */
  @edu.umd.cs.findbugs.annotations.SuppressFBWarnings(value = "DM_DEFAULT_ENCODING", justification = "left for legacy reasons but users expected to heed warning")public Template createTemplate(URL url);

  /** Creates a template from the content found at the URL using the given charset encoding. */
  Template createTemplate(URL url, Charset cs);

}
