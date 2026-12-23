import groovy.markdown.MarkdownDocument;

/** Use `groovy.markdown.MarkdownDocument` to access these members. */
class MarkdownDocument {

  /** All fenced and indented code blocks anywhere in the document. */
  List<Map<String, Object>> getCodeBlocks();

  /** All headings anywhere in the document, in document order. */
  List<Map<String, Object>> getHeadings();

  /** All links anywhere in the document. */
  List<Map<String, Object>> getLinks();

  /** The raw top-level nodes of the document. */
  List<Map<String, Object>> getNodes();

  /** All tables anywhere in the document. Tables are only produced when enableTables(true) was set on the slurper. */
  List<Map<String, Object>> getTables();

  /** Plain-text projection of the document formatting markers are stripped and block-level elements are separated by newlines. */
  String getText();

  /** Returns an iterator over the document's top-level nodes. */
  Iterator<Map<String, Object>> iterator();

  /** Return the nodes under the heading with the given text, up to the next heading of the same or higher level. The heading itself is not included. Returns an empty list if no matching heading is found. */
  List<Map<String, Object>> section(String headingText);

}
