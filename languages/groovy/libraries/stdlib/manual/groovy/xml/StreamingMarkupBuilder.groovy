import groovy.xml.StreamingMarkupBuilder;

/** Use `groovy.xml.StreamingMarkupBuilder` to access these members. */
class StreamingMarkupBuilder {

  /** Returns a Writable object, which may be used to render the markup directly to a String, or send the output to a stream. */
  Object bind(Object closure);

  /** Convenience method for binding a single node. The call bindNode(node) is equivalent to bind{ out << node }. Returns a Writable object, which may be used to render the markup directly to a String, or send the output to a stream. */
  Object bindNode(Object node);

  /** Returns the quote character currently preferred for generated XML. */
  Object getQt();

}
