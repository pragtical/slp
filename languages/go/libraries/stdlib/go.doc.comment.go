// Package comment implements parsing and reformatting of Go doc comments, (documentation comments), which are comments that immediately precede a top-level declaration of a package, const, func, type, or var.
package comment // import "go/doc/comment"

// A Printer is a doc comment printer. The fields in the struct can be filled in before calling any of the printing methods in order to customize the details of the printing process.
type Printer struct{}

  // HTML returns an HTML formatting of the [Doc]. See the [Printer] documentation for ways to customize the HTML output.
  func (v Printer) HTML(d *Doc) []byte

  // Markdown returns a Markdown formatting of the Doc. See the [Printer] documentation for ways to customize the Markdown output.
  func (v Printer) Markdown(d *Doc) []byte

  // HeadingLevel is the nesting level used for HTML and Markdown headings. If HeadingLevel is zero, it defaults to level 3, meaning to use <h3> and ###.
  HeadingLevel int

  // HeadingID is a function that computes the heading ID (anchor tag) to use for the heading h when generating HTML and Markdown. If HeadingID returns an empty string, then the heading ID is omitted. If HeadingID is nil, h.DefaultID is used.
  HeadingID func(h *Heading) string

  // DocLinkURL is a function that computes the URL for the given DocLink. If DocLinkURL is nil, then link.DefaultURL(p.DocLinkBaseURL) is used.
  DocLinkURL func(link *DocLink) string

  // DocLinkBaseURL is used when DocLinkURL is nil, passed to [DocLink.DefaultURL] to construct a DocLink's URL. See that method's documentation for details.
  DocLinkBaseURL string

  // TextPrefix is a prefix to print at the start of every line when generating text output using the Text method.
  TextPrefix string

  // TextCodePrefix is the prefix to print at the start of each preformatted (code block) line when generating text output, instead of (not in addition to) TextPrefix. If TextCodePrefix is the empty string, it defaults to TextPrefix+"\t".
  TextCodePrefix string

  // TextWidth is the maximum width text line to generate, measured in Unicode code points, excluding TextPrefix and the newline character. If TextWidth is zero, it defaults to 80 minus the number of code points in TextPrefix. If TextWidth is negative, there is no limit.
  TextWidth int

  // Comment returns the standard Go formatting of the [Doc], without any comment markers.
  func (v Printer) Comment(d *Doc) []byte

  // Text returns a textual formatting of the [Doc]. See the [Printer] documentation for ways to customize the text output.
  func (v Printer) Text(d *Doc) []byte

// A Doc is a parsed Go doc comment.
type Doc struct{}

  // Content is the sequence of content blocks in the comment.
  Content []Block

  // Links is the link definitions in the comment.
  Links []*LinkDef

// A LinkDef is a single link definition.
type LinkDef struct{}

  // the link text
  Text string

  // the link URL
  URL string

  // whether the comment uses the definition
  Used bool

// A Block is block-level content in a doc comment, one of [*Code], [*Heading], [*List], or [*Paragraph].
type Block struct{}

// A Heading is a doc comment heading.
type Heading struct{}

  // the heading text
  Text []Text

  // DefaultID returns the default anchor ID for the heading h.
  func (v Heading) DefaultID() string

// A List is a numbered or bullet list. Lists are always non-empty: len(Items) > 0. In a numbered list, every Items[i].Number is a non-empty string. In a bullet list, every Items[i].Number is an empty string.
type List struct{}

  // Items is the list items.
  Items []*ListItem

  // ForceBlankBefore indicates that the list must be preceded by a blank line when reformatting the comment, overriding the usual conditions. See the BlankBefore method.
  ForceBlankBefore bool

  // ForceBlankBetween indicates that list items must be separated by blank lines when reformatting the comment, overriding the usual conditions. See the BlankBetween method.
  ForceBlankBetween bool

  // BlankBefore reports whether a reformatting of the comment should include a blank line before the list. The default rule is the same as for [BlankBetween]: if the list item content contains any blank lines (meaning at least one item has multiple paragraphs) then the list itself must be preceded by a blank line. A preceding blank line can be forced by setting [List].ForceBlankBefore.
  func (v List) BlankBefore() bool

  // BlankBetween reports whether a reformatting of the comment should include a blank line between each pair of list items. The default rule is that if the list item content contains any blank lines (meaning at least one item has multiple paragraphs) then list items must themselves be separated by blank lines. Blank line separators can be forced by setting [List].ForceBlankBetween.
  func (v List) BlankBetween() bool

// A ListItem is a single item in a numbered or bullet list.
type ListItem struct{}

  // Number is a decimal string in a numbered list or an empty string in a bullet list.
  Number string

  // Content is the list content. Currently, restrictions in the parser and printer require every element of Content to be a *Paragraph.
  Content []Block

// A Paragraph is a paragraph of text.
type Paragraph struct{}

  // Text recorded by `Paragraph`. The slice preserves the order of the entries.
  Text []Text

// A Code is a preformatted code block.
type Code struct{}

  // Text is the preformatted text, ending with a newline character. It may be multiple lines, each of which ends with a newline character. It is never empty, nor does it start or end with a blank line.
  Text string

// A Text is text-level content in a doc comment, one of [Plain], [Italic], [*Link], or [*DocLink].
type Text struct{}

// A Plain is a string rendered as plain text (not italicized).
type Plain struct{}

// An Italic is a string rendered as italicized text.
type Italic struct{}

// A Link is a link to a specific URL.
type Link struct{}

  // is this an automatic (implicit) link of a literal URL?
  Auto bool

  // text of link
  Text []Text

  // target URL of link
  URL string

// A DocLink is a link to documentation for a Go package or symbol.
type DocLink struct{}

  // text of link
  Text []Text

  // ImportPath, Recv, and Name identify the Go package or symbol that is the link target. The potential combinations of non-empty fields are: - ImportPath: a link to another package - ImportPath, Name: a link to a const, func, type, or var in another package - ImportPath, Recv, Name: a link to a method in another package - Name: a link to a const, func, type, or var in this package - Recv, Name: a link to a method in this package
  ImportPath string

  // receiver type, without any pointer star, for methods
  Recv string

  // const, func, type, var, or method name
  Name string

  // DefaultURL constructs and returns the documentation URL for l, using baseURL as a prefix for links to other packages.
  func (v DocLink) DefaultURL(baseURL string) string

// A Parser is a doc comment parser. The fields in the struct can be filled in before calling [Parser.Parse] in order to customize the details of the parsing process.
type Parser struct{}

  // Words is a map of Go identifier words that should be italicized and potentially linked. If Words[w] is the empty string, then the word w is only italicized. Otherwise it is linked, using Words[w] as the link target. Words corresponds to the [go/doc.ToHTML] words parameter.
  Words map[string]string

  // LookupPackage resolves a package name to an import path.
  LookupPackage func(name string) (importPath string, ok bool)

  // LookupSym reports whether a symbol name or method name exists in the current package.
  LookupSym func(recv, name string) (ok bool)

  // Parse parses the doc comment text and returns the *[Doc] form. Comment markers (/* // and */) in the text must have already been removed.
  func (v Parser) Parse(text string) *Doc

// DefaultLookupPackage is the default package lookup function, used when [Parser.LookupPackage] is nil. It recognizes names of the packages from the standard library with single-element import paths, such as math, which would otherwise be impossible to name.
func DefaultLookupPackage(name string) (importPath string, ok bool)
