import groovy.xml.Namespace;

/** Use `groovy.xml.Namespace` to access these members. */
class Namespace {

  /** Returns the QName for the given localName. */
  QName get(String localName);

  /** Returns the prefix mapped to this namespace */
  String getPrefix();

  /** Returns the URI of this namespace */
  String getUri();

}
