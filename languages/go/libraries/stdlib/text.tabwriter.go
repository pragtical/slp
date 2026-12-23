// Package tabwriter implements a write filter (tabwriter.Writer) that translates tabbed columns in input into properly aligned text.
package tabwriter // import "text/tabwriter"

// A Writer is a filter that inserts padding around tab-delimited columns in its input to align them in the output.
type Writer struct{}

  // A [Writer] must be initialized with a call to Init. The first parameter (output) specifies the filter output. The remaining parameters control the formatting:
  func (v Writer) Init(output io.Writer, minwidth, tabwidth, padding int, padchar byte, flags uint) *Writer

  // Flush should be called after the last call to [Writer.Write] to ensure that any data buffered in the [Writer] is written to output. Any incomplete escape sequence at the end is considered complete for formatting purposes.
  func (v Writer) Flush() error

  // Write writes buf to the writer b. The only errors returned are ones encountered while writing to the underlying output stream.
  func (v Writer) Write(buf []byte) (n int, err error)

// Ignore html tags and treat entities (starting with '&' and ending in ';') as single characters (width = 1).
const FilterHTML uint

// Strip Escape characters bracketing escaped text segments instead of passing them through unchanged with the text.
const StripEscape uint

// Force right-alignment of cell content. Default is left-alignment.
const AlignRight uint

// Handle empty columns as if they were not present in the input in the first place.
const DiscardEmptyColumns uint

// Always use tabs for indentation columns (i.e., padding of leading empty cells on the left) independent of padchar.
const TabIndent uint

// Print a vertical bar ('|') between columns (after formatting). Discarded columns appear as zero-width columns ("||").
const Debug uint

// To escape a text segment, bracket it with Escape characters. For instance, the tab in this string "Ignore this tab: \xff\t\xff" does not terminate a cell and constitutes a single character of width one for formatting purposes.
const Escape

// NewWriter allocates and initializes a new [Writer]. The parameters are the same as for the Init function.
func NewWriter(output io.Writer, minwidth, tabwidth, padding int, padchar byte, flags uint) *Writer
