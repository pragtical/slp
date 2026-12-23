import groovy.namespace.QName;

/** Use `groovy.namespace.QName` to access these members. */
class QName {

  /** Tests this QName for equality with another object. */
  boolean equals(Object o);

  /** Gets the Local part for this QName */
  String getLocalPart();

  /** Gets the Namespace URI for this QName */
  String getNamespaceURI();

  /** Gets the Prefix for this QName */
  String getPrefix();

  /** Returns the fully qualified name of this QName */
  String getQualifiedName();

  /** Returns a hash code value for this QName object. The hash code is based on both the localPart and namespaceURI parts of the QName. This method satisfies the general contract of the Object.hashCode method. */
  int hashCode();

  /** Tests if this QName matches another object. */
  boolean matches(Object o);

  /** Returns a string representation of this QName */
  String toString();

  /** Returns a QName holding the value of the specified String. */
  static QName valueOf(String s);

}
