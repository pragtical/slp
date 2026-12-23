// `xml` is a module to parse XML documents into a tree structure. It also supports validation of XML documents against a DTD.
module xml
  // Default entities constant used by `encoding.xml`. Refer to the named constant so the value follows the selected target.
  pub const default_entities
  // Default entities reverse constant used by `encoding.xml`. Refer to the named constant so the value follows the selected target.
  pub const default_entities_reverse

  // get_element_by_id returns the first element with the given id, or none if no
  // such element exists.
  pub fn (s XMLDocument) get_element_by_id(id string) ?XMLNode

  // get_elements_by_attribute returns all elements with the given attribute-value pair.
  // If there are no such elements, an empty array is returned.
  pub fn (s XMLDocument) get_elements_by_attribute(attribute string, value string) []XMLNode

  // get_elements_by_tag returns all elements with the given tag name.
  // If there are no such elements, an empty array is returned.
  pub fn (s XMLDocument) get_elements_by_tag(tag string) []XMLNode

  // pretty_str returns a pretty-printed version of the XML document. It requires the string used to
  // indent each level of the document. Significant text whitespace is preserved with character
  // references, and comments and CDATA do not add whitespace inside text runs.
  pub fn (s XMLDocument) pretty_str(indent string) string

  // str returns a string representation of the XML document. It uses a 2-space indentation
  // to pretty-print the document.
  pub fn (s XMLDocument) str() string

  // validate checks the document is well-formed and valid. It returns a new
  // document when validation is successful. Entities are decoded during parsing.
  // Otherwise it returns an error.
  pub fn (s XMLDocument) validate() !XMLDocument

  // get_element_by_id returns the first element with the given id, or none if no
  // such element exists in the subtree rooted at this node.
  pub fn (s XMLNode) get_element_by_id(id string) ?XMLNode

  // get_elements_by_attribute returns all elements with the given attribute-value pair in
  // the subtree rooted at this node. If there are no such elements, an empty array is returned.
  pub fn (s XMLNode) get_elements_by_attribute(attribute string, value string) []XMLNode

  // get_elements_by_tag returns all elements with the given tag name in the subtree
  // rooted at this node. If there are no such elements, an empty array is returned.
  pub fn (s XMLNode) get_elements_by_tag(tag string) []XMLNode

  // pretty_str returns a pretty-printed version of the XML node. It requires the current indentation
  // the node is at, the depth of the node in the tree, and a map of reverse entities to use when
  // escaping text. Text runs containing comments or CDATA stay together, and significant whitespace
  // is preserved with character references.
  pub fn (s XMLNode) pretty_str(original_indent string, depth int, reverse_entities map[string]string) string

  // XMLDocument.from_file parses an XML document from a file. Note that the file is read in its entirety
  // and then parsed. If the file is too large, try using the XMLDocument.from_reader function instead.
  pub fn XMLDocument.from_file(path string) !XMLDocument

  // XMLDocument.from_reader parses an XML document and decodes entities in text and attributes. This is the most generic way to parse
  // an XML document from any arbitrary source that implements that io.Reader interface.
  pub fn XMLDocument.from_reader(mut reader io.Reader) !XMLDocument

  // XMLDocument.from_string parses an XML document and decodes entities in text and attributes.
  pub fn XMLDocument.from_string(raw_contents string) !XMLDocument

  // escape_text replaces all entities in the given string with their respective
  // XML entity strings. See default_entities, which can be overridden.
  pub fn escape_text(content string, config EscapeConfig) string

  // parse_single_node parses a single XML node from the reader. The first character of the tag is passed
  // in as the first_char parameter. Predefined entities and character references are decoded.
  // This function is meant to assist in parsing nested nodes one at a time. Using this function as
  // opposed to the recommended static functions makes it easier to parse smaller nodes in extremely large
  // XML documents without running out of memory.
  pub fn parse_single_node(first_char u8, mut reader io.Reader) !XMLNode

  // unescape_text replaces all entities in the given string with their respective
  // original characters or strings. Decimal and hexadecimal character references are also decoded.
  // Unknown entities and invalid XML character references return an error.
  // See default_entities, which can be overridden.
  pub fn unescape_text(content string, config UnescapeConfig) !string
  // Represents dtd element in `encoding.xml`. Inspect `definition` and `name` on an instance.
  pub struct DTDElement {
  pub:
    // Definition of `DTDElement`. This field is required when constructing the value.
    definition []string
    // Name identifying the `DTDElement` entry in `encoding.xml`. This field is required when constructing the value.
    name string
  }
  // Represents dtd entity in `encoding.xml`. Inspect `name` and `value` on an instance.
  pub struct DTDEntity {
  pub:
    // Name identifying the `DTDEntity` entry in `encoding.xml`. This field is required when constructing the value.
    name string
    // Value stored in this `DTDEntity` entry, represented by `string`. This field is required when constructing the value.
    value string
  }
  // Represents document type in `encoding.xml`. Inspect `dtd`, `external_id` and `name` on an instance.
  pub struct DocumentType {
  pub:
    // Dtd stored as `DTDInfo` on `DocumentType`.
    dtd DTDInfo

    // external_id retains the quoted SYSTEM or PUBLIC identifier; external resources are not loaded.
    external_id string
    // Name identifying the `DocumentType` entry in `encoding.xml`. This field is required when constructing the value.
    name string
  }
  // Represents document type definition in `encoding.xml`. Inspect `list` and `name` on an instance.
  pub struct DocumentTypeDefinition {
  pub:
    // List of `DocumentTypeDefinition`. Iterate over `obj.list` or inspect `obj.list.len` before indexing.
    list []DTDListItem
    // Name identifying the `DocumentTypeDefinition` entry in `encoding.xml`.
    name string
  }
  // Options for escape in `encoding.xml`. Pass to `xml.escape_text()`.
  pub struct EscapeConfig {
  pub:
    // Set reverse entities when constructing `EscapeConfig`. Defaults to `default_entities_reverse`. Used by `escape_text()`.
    reverse_entities map[string]string
  }
  // Options for unescape in `encoding.xml`. Pass to `xml.unescape_text()`.
  pub struct UnescapeConfig {
  pub:
    // Set entities when constructing `UnescapeConfig`. Defaults to `default_entities`. Used by `unescape_text()`.
    entities map[string]string
  }
  // Represents xmlc data in `encoding.xml`. Inspect `text` on an instance.
  pub struct XMLCData {
  pub:
    // Text of `XMLCData`. This field is required when constructing the value.
    text string
  }
  // Represents XML comment in `encoding.xml`. Inspect `text` on an instance.
  pub struct XMLComment {
  pub:
    // Text of `XMLComment`. This field is required when constructing the value.
    text string
  }

  // XMLDocument is the struct that represents a single XML document.
  // It contains the prolog and the single root node. The prolog struct
  // is embedded into the XMLDocument struct, so that the prolog fields
  // are accessible directly from the this struct.
  // Public prolog fields include version, enccoding, comments preceding
  // the root node, and the document type definition.
  pub struct XMLDocument {
  pub:
    // Root of `XMLDocument`. This field is required when constructing the value. Used by `pretty_str()` and `get_element_by_id()`.
    root XMLNode
  }

  // XMLNode represents a single XML node. It contains the node name,
  // a map of attributes, and a list of children. The children can be
  // other XML nodes, CDATA, plain text, or comments.
  pub struct XMLNode {
  pub:
    // Attributes of `XMLNode`. Used by `get_element_by_id()` and `get_elements_by_attribute()`.
    attributes map[string]string
    // Children of `XMLNode`. Used by `get_element_by_id()` and `get_elements_by_tag()`.
    children []XMLNodeContents
    // Name identifying the `XMLNode` entry in `encoding.xml`. This field is required when constructing the value. Used by `get_elements_by_tag()`.
    name string
  }
  // Represents dtd list item in `encoding.xml`. Refer to the type as `DTDListItem` in declarations that use this module.
  pub type DTDListItem
  // Represents XML node contents in `encoding.xml`. Refer to the type as `XMLNodeContents` in declarations that use this module.
  pub type XMLNodeContents
