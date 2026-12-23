import groovy.markdown.MarkdownSlurper;

/** Use `groovy.markdown.MarkdownSlurper` to access these members. */
class MarkdownSlurper {

  /** Enable GFM-style tables. Requires commonmark-ext-gfm-tables on the classpath. */
  MarkdownSlurper enableTables(boolean enable);

  /** Returns the maximum block/container and inline nesting depth the parser will accept. */
  int getMaxNestingDepth();

  /** Parses Markdown content from a file. */
  MarkdownDocument parse(File file);

  /** Parses Markdown content from an input stream. The caller remains responsible for closing the stream. */
  MarkdownDocument parse(InputStream stream);

  /** Parses Markdown content from a reader. */
  MarkdownDocument parse(Reader reader);

  /** Parses Markdown content from a path. */
  MarkdownDocument parse(Path path);

  /** Parses Markdown text into a MarkdownDocument. */
  MarkdownDocument parseText(String md);

  /** Sets the maximum block/container and inline nesting depth. Over-limit nesting is bounded at parse time (via CommonMark's maxOpenBlockParsers and maxInlineNesting) and rejected with a MarkdownRuntimeException. A value of 0 or less disables the limit (CommonMark's caps are raised to Integer.MAX_VALUE); a StackOverflowError from pathological input is still reported as a MarkdownRuntimeException. */
  void setMaxNestingDepth(int maxNestingDepth);

}
