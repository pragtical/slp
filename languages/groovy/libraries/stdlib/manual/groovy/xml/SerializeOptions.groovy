import groovy.xml.SerializeOptions;

/** Use `groovy.xml.SerializeOptions` to access these members. */
class SerializeOptions {

  /** The character encoding as a Charset. */
  Charset getCharset();

  /** The character encoding for the XML output. Default is "UTF-8". */
  String getEncoding();

  /** The number of spaces to use for indentation. Default is 2. */
  int getIndent();

  /** Whether to allow DOCTYPE declarations during serialization. Default is false. */
  boolean isAllowDocTypeDeclaration();

  /** Whether the underlying TransformerFactory may resolve external DTDs and stylesheets (e.g. via <xsl:import> or <xsl:include>). Default is false; set to true when serializing XSLT documents that legitimately reference external resources. */
  boolean isAllowExternalResources();

  /** Sets whether DOCTYPE declarations are allowed during serialization. */
  void setAllowDocTypeDeclaration(boolean allowDocTypeDeclaration);

  /** Sets whether external DTDs and stylesheets may be resolved during serialization. */
  void setAllowExternalResources(boolean allowExternalResources);

  /** Sets the character encoding for the XML output. */
  void setEncoding(String encoding);

  /** Sets the number of spaces to use for indentation. */
  void setIndent(int indent);

}
