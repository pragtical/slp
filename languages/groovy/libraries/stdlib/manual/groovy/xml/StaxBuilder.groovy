import groovy.xml.StaxBuilder;

/** Use `groovy.xml.StaxBuilder` to access these members. */
class StaxBuilder {

  /** Closes the current element and finalizes the document when the root node completes. */
  @SuppressWarnings(value="UnusedMethodParameter")protected void nodeCompleted(Object parent, Object node);

  /** No-op for StAX output because parent relationships are managed by the stream writer itself. */
  @SuppressWarnings(value=["UnusedMethodParameter", "EmptyMethod"])protected void setParent(Object parent, Object child);

}
