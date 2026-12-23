// net/html is an **HTML Parser** written in pure V.
module html
  // Select one of the close tag type alternatives in `net.html`. Use the named variants when matching a value.
  pub enum CloseTagType

  // get_root returns the root of the document.
  pub fn (s DocumentObjectModel) get_root() &Tag

  // get_tags returns all tags stored in the document.
  pub fn (s DocumentObjectModel) get_tags(options GetTagsOptions) []&Tag

  // get_tags_by_attribute retrieves all tags in the document that have the given attribute name.
  pub fn (s DocumentObjectModel) get_tags_by_attribute(name string) []&Tag

  // get_tags_by_attribute_value retrieves all tags in the document that have the given attribute name and value.
  pub fn (s DocumentObjectModel) get_tags_by_attribute_value(name string, value string) []&Tag

  // get_tags_by_class_name retrieves all tags recursively in the document root that have the given class name(s).
  pub fn (s DocumentObjectModel) get_tags_by_class_name(names ...string) []&Tag

  // parse_error returns the reason the DOM could not be parsed, or none on success.
  pub fn (s DocumentObjectModel) parse_error() ?string

  // This function is used to add a tag for the parser ignore it's content.
  // For example, if you have an html or XML with a custom tag, like `<script>`, using this function,
  // like `add_code_tag('script')` will make all `script` tags content be jumped,
  // so you still have its content, but will not confuse the parser with it's `>` or `<`.
  pub fn (s Parser) add_code_tag(name string)

  // finalize flushes pending text and finishes the parsing stage.
  pub fn (s Parser) finalize()

  // get_dom returns the parser's current DOM representation.
  pub fn (s Parser) get_dom() DocumentObjectModel

  // parse_html parses the given HTML string as a new document. Use split_parse for streaming chunks.
  // If a parser resource limit is exceeded, get_dom returns an empty DOM with the reason available from parse_error.
  pub fn (s Parser) parse_html(data string)

  // parse_html_checked parses the data and returns an error if nesting exceeds 256 elements or aggregate rebuilt
  // `Tag.content` bytes would exceed min(64 MiB, 256 times the input size).
  pub fn (s Parser) parse_html_checked(data string) !

  // split_parse parses the HTML fragment
  pub fn (s Parser) split_parse(data string)

  // get_tag retrieves the first found child tag in the tag that has the given tag name.
  pub fn (s Tag) get_tag(name string) ?&Tag

  // get_tag_by_attribute retrieves the first found child tag in the tag that has the given attribute name.
  pub fn (s Tag) get_tag_by_attribute(name string) ?&Tag

  // get_tag_by_attribute_value retrieves the first found child tag in the tag that has the given attribute name and value.
  pub fn (s Tag) get_tag_by_attribute_value(name string, value string) ?&Tag

  // get_tag_by_class_name retrieves the first found child tag in the tag that has the given class name(s).
  pub fn (s Tag) get_tag_by_class_name(names ...string) ?&Tag

  // get_tags retrieves all child tags recursively in the tag that have the given tag name.
  pub fn (s Tag) get_tags(name string) []&Tag

  // get_tags_by_attribute retrieves all child tags recursively in the tag that have the given attribute name.
  pub fn (s Tag) get_tags_by_attribute(name string) []&Tag

  // get_tags_by_attribute_value retrieves all child tags recursively in the tag that have the given attribute name and value.
  pub fn (s Tag) get_tags_by_attribute_value(name string, value string) []&Tag

  // get_tags_by_class_name retrieves all child tags recursively in the tag that have the given class name(s).
  pub fn (s Tag) get_tags_by_class_name(names ...string) []&Tag

  // str serializes the tag and its children without recursive calls.
  pub fn (s Tag) str() string

  // text returns the text contents of the tag and its children.
  // A br element (including the parser's br/ form) contributes a newline.
  pub fn (s Tag) text() string

  // parse parses and returns the DOM from the given text.
  // Note: this function converts tags to lowercase.
  // E.g. `<MyTag>content</MyTag>` is parsed as `<mytag>content</mytag>`.
  // If a parser resource limit is exceeded, it returns an empty DOM with an error available from `parse_error()`.
  pub fn parse(text string) DocumentObjectModel

  // parse_checked parses the given text and returns an error if nesting exceeds 256 elements or aggregate rebuilt
  // `Tag.content` bytes would exceed min(64 MiB, 256 times the input size).
  pub fn parse_checked(text string) !DocumentObjectModel

  // parse_file parses and returns the DOM from the contents of a file.
  // Note: this function converts tags to lowercase.
  // E.g. `<MyTag>content</MyTag>` is parsed as `<mytag>content</mytag>`.
  // If a parser resource limit is exceeded or the file cannot be read, it returns an empty DOM with an error
  // available from `parse_error()`.
  pub fn parse_file(filename string) DocumentObjectModel

  // parse_file_checked parses a file and returns an error if it cannot be read or a parser resource limit is exceeded.
  pub fn parse_file_checked(filename string) !DocumentObjectModel

  // The W3C Document Object Model (DOM) is a platform and language-neutral
  // interface that allows programs and scripts to dynamically access and
  // update the content, structure, and style of a document.
  //
  // https://www.w3.org/TR/WD-DOM/introduction.html
  pub struct DocumentObjectModel {
  }
  // Options for get tags in `net.html`. Pass to `html.DocumentObjectModel.get_tags()`.
  pub struct GetTagsOptions {
  pub:
    // Set name when constructing `GetTagsOptions`. Used by `get_tags()`.
    name string
  }

  // Parser is responsible for reading the HTML strings and converting them into a `DocumentObjectModel`.
  pub struct Parser {
  }

  // Tag holds the information of an HTML tag.
  pub struct Tag {
  pub:

    // attributes will be like map[name]value
    attributes map[string]string
    // Children of `Tag`. Iterate over `obj.children` or inspect `obj.children.len` before indexing.
    children []&Tag
    // Class set of `Tag`. Returned by `html.DocumentObjectModel.get_root()` and `html.DocumentObjectModel.get_tags()`.
    class_set datatypes.Set[string]
    // Close type of `Tag`. Defaults to `.in_name`.
    close_type CloseTagType
    // Flag indicating closed for `Tag`. Returned by `html.DocumentObjectModel.get_root()` and `html.DocumentObjectModel.get_tags()`.
    closed bool
    // Content of `Tag`. Example initializer: `content: 'raw text'`.
    content string
    // Last attribute of `Tag`. Returned by `html.DocumentObjectModel.get_root()` and `html.DocumentObjectModel.get_tags()`.
    last_attribute string
    // Name identifying the `Tag` entry in `net.html`. Example initializer: `name: 'text'`. Used by `text()`.
    name string
    // Parent referenced by `Tag`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    parent &Tag
    // Position in parent of `Tag`. Returned by `html.DocumentObjectModel.get_root()` and `html.DocumentObjectModel.get_tags()`.
    position_in_parent int
  }
