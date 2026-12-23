// Package regexp implements regular expression search.
package regexp // import "regexp"

// Regexp is the representation of a compiled regular expression. A Regexp is safe for concurrent use by multiple goroutines, except for configuration methods, such as [Regexp.Longest].
type Regexp struct{}

  // String returns the source text used to compile the regular expression.
  func (v Regexp) String() string

  // Copy returns a new [Regexp] object copied from re. Calling [Regexp.Longest] on one copy does not affect another.
  func (v Regexp) Copy() *Regexp

  // Longest makes future searches prefer the leftmost-longest match. That is, when matching against text, the regexp returns a match that begins as early as possible in the input (leftmost), and among those it chooses a match that is as long as possible. This method modifies the [Regexp] and may not be called concurrently with any other methods.
  func (v Regexp) Longest()

  // NumSubexp returns the number of parenthesized subexpressions in this [Regexp].
  func (v Regexp) NumSubexp() int

  // SubexpNames returns the names of the parenthesized subexpressions in this [Regexp]. The name for the first sub-expression is names[1], so that if m is a match slice, the name for m[i] is SubexpNames()[i]. Since the Regexp as a whole cannot be named, names[0] is always the empty string. The slice should not be modified.
  func (v Regexp) SubexpNames() []string

  // SubexpIndex returns the index of the first subexpression with the given name, or -1 if there is no subexpression with that name.
  func (v Regexp) SubexpIndex(name string) int

  // LiteralPrefix returns a literal string that must begin any match of the regular expression re. It returns the boolean true if the literal string comprises the entire regular expression.
  func (v Regexp) LiteralPrefix() (prefix string, complete bool)

  // MatchReader reports whether the text returned by the [io.RuneReader] contains any match of the regular expression re.
  func (v Regexp) MatchReader(r io.RuneReader) bool

  // MatchString reports whether the string s contains any match of the regular expression re.
  func (v Regexp) MatchString(s string) bool

  // Match reports whether the byte slice b contains any match of the regular expression re.
  func (v Regexp) Match(b []byte) bool

  // ReplaceAllString returns a copy of src, replacing matches of the [Regexp] with the replacement string repl. Inside repl, $ signs are interpreted as in [Regexp.Expand].
  func (v Regexp) ReplaceAllString(src, repl string) string

  // ReplaceAllLiteralString returns a copy of src, replacing matches of the [Regexp] with the replacement string repl. The replacement repl is substituted directly, without using [Regexp.Expand].
  func (v Regexp) ReplaceAllLiteralString(src, repl string) string

  // ReplaceAllStringFunc returns a copy of src in which all matches of the [Regexp] have been replaced by the return value of function repl applied to the matched substring. The replacement returned by repl is substituted directly, without using [Regexp.Expand].
  func (v Regexp) ReplaceAllStringFunc(src string, repl func(string) string) string

  // ReplaceAll returns a copy of src, replacing matches of the [Regexp] with the replacement text repl. Inside repl, $ signs are interpreted as in [Regexp.Expand].
  func (v Regexp) ReplaceAll(src, repl []byte) []byte

  // ReplaceAllLiteral returns a copy of src, replacing matches of the [Regexp] with the replacement bytes repl. The replacement repl is substituted directly, without using [Regexp.Expand].
  func (v Regexp) ReplaceAllLiteral(src, repl []byte) []byte

  // ReplaceAllFunc returns a copy of src in which all matches of the [Regexp] have been replaced by the return value of function repl applied to the matched byte slice. The replacement returned by repl is substituted directly, without using [Regexp.Expand].
  func (v Regexp) ReplaceAllFunc(src []byte, repl func([]byte) []byte) []byte

  // Find returns the text of the leftmost match for re in b. The return value is nil for no match.
  func (v Regexp) Find(b []byte) []byte

  // FindString returns the text of the leftmost match for re in s. The return value is the empty string both for an empty match and for no match. To distinguish those two cases, use [Regexp.FindStringIndex] or [Regexp.FindStringSubmatch].
  func (v Regexp) FindString(s string) string

  // FindIndex returns the location of the leftmost match for re in b. The match itself is at b[m[0]:m[1]]. The return value is nil for no match.
  func (v Regexp) FindIndex(b []byte) (m []int)

  // FindStringIndex returns the location of the leftmost match for re in s. The match itself is at s[m[0]:m[1]]. The return value is nil for no match.
  func (v Regexp) FindStringIndex(s string) (m []int)

  // FindReaderIndex returns the location of the leftmost match for re in r. The match starts at byte index m[0] and ends just before byte index m[1]. The return value is nil for no match.
  func (v Regexp) FindReaderIndex(r io.RuneReader) (m []int)

  // FindSubmatch returns the first match for re in b, including submatches. The overall match is m[0], the first submatch is m[1], and so on. The return value is nil for no match.
  func (v Regexp) FindSubmatch(b []byte) [][]byte

  // FindStringSubmatch returns the first match for re in s, including submatches. The overall match is s[0], the first submatch is s[1], and so on. The return value is nil for no match.
  func (v Regexp) FindStringSubmatch(s string) []string

  // FindSubmatchIndex returns the first match for re in b, including submatches. The overall match is b[m[0]:m[1]], the first submatch is b[m[2]:m[3]], and so on. The return value is nil for no match.
  func (v Regexp) FindSubmatchIndex(b []byte) []int

  // FindStringSubmatchIndex returns the first match for re in s, including submatches. The overall match is s[m[0]:m[1]], the first submatch is s[m[2]:m[3]], and so on. The return value is nil for no match.
  func (v Regexp) FindStringSubmatchIndex(s string) []int

  // FindReaderSubmatchIndex returns the first match for re in r, including submatches. The overall match is at byte index m[0] up to m[1], the first submatch is at byte index m[2] up to m[3], and so on. The return value is nil for no match.
  func (v Regexp) FindReaderSubmatchIndex(r io.RuneReader) []int

  // FindAll returns all the matches for re in b. If n >= 0, FindAll returns no more than n matches. See [Regexp.All] for the equivalent iterator form.
  func (v Regexp) FindAll(b []byte, n int) [][]byte

  // FindAllString returns all the matches for re in s. If n >= 0, FindAllString returns no more than n matches. See [Regexp.AllString] for the equivalent iterator form.
  func (v Regexp) FindAllString(s string, n int) []string

  // FindAllIndex returns the locations of all matches for re in b. If n >= 0, FindAllIndex returns no more than n matches. See [Regexp.AllIndex] for the equivalent iterator form.
  func (v Regexp) FindAllIndex(b []byte, n int) [][]int

  // FindAllStringIndex returns the locations of all matches for re in s. If n >= 0, FindAllStringIndex returns no more than n matches. See [Regexp.AllStringIndex] for the equivalent iterator form.
  func (v Regexp) FindAllStringIndex(s string, n int) [][]int

  // FindAllSubmatch returns the locations of all matches for re in b, including submatch locations. In each returned match m, the overall match is m[0], the first submatch is m[1], and so on. If n >= 0, FindAllSubmatch returns no more than n matches. See [Regexp.AllSubmatch] for the equivalent iterator form.
  func (v Regexp) FindAllSubmatch(b []byte, n int) [][][]byte

  // FindAllStringSubmatch returns the locations of all matches for re in s, including submatch locations. In each returned match m, m[0] is the overall match, m[1] is the first submatch, and so on. If n >= 0, FindAllStringSubmatch returns no more than n matches. See [Regexp.AllStringSubmatch] for the equivalent iterator form.
  func (v Regexp) FindAllStringSubmatch(s string, n int) [][]string

  // FindAllSubmatchIndex returns the locations of all matches for re in b, including submatch locations. In each returned match m, the overall match is b[m[0]:m[1]], the first submatch is b[m[2]:m[3]], and so on. If n >= 0, FindAllSubmatchIndex returns no more than n matches. See [Regexp.AllSubmatchIndex] for the equivalent iterator form.
  func (v Regexp) FindAllSubmatchIndex(b []byte, n int) [][]int

  // FindAllStringSubmatchIndex returns the locations of all matches for re in s, including submatch locations. In each returned match m, the overall match is s[m[0]:m[1]], the first submatch is s[m[2]:m[3]], and so on. If n >= 0, FindAllStringSubmatchIndex returns no more than n matches. See [Regexp.AllStringSubmatchIndex] for the equivalent iterator form.
  func (v Regexp) FindAllStringSubmatchIndex(s string, n int) [][]int

  // Expand appends template to dst and returns the result; during the append, Expand replaces variables in the template with corresponding matches drawn from src. The match slice should have been returned by [Regexp.FindSubmatchIndex].
  func (v Regexp) Expand(dst []byte, template []byte, src []byte, match []int) []byte

  // ExpandString is like [Regexp.Expand] but the template and source are strings. It appends to and returns a byte slice in order to give the calling code control over allocation.
  func (v Regexp) ExpandString(dst []byte, template string, src string, match []int) []byte

  // Split slices s into substrings separated by the expression and returns a slice of the substrings between those expression matches.
  func (v Regexp) Split(s string, n int) []string

  // AppendText implements [encoding.TextAppender]. The output matches that of calling the [Regexp.String] method.
  func (v Regexp) AppendText(b []byte) ([]byte, error)

  // MarshalText implements [encoding.TextMarshaler]. The output matches that of calling the [Regexp.AppendText] method.
  func (v Regexp) MarshalText() ([]byte, error)

  // UnmarshalText implements [encoding.TextUnmarshaler] by calling [Compile] on the encoded value.
  func (v Regexp) UnmarshalText(text []byte) error

// Compile parses a regular expression and returns, if successful, a [Regexp] object that can be used to match against text.
func Compile(expr string) (*Regexp, error)

// CompilePOSIX is like [Compile] but restricts the regular expression to POSIX ERE (egrep) syntax and changes the match semantics to leftmost-longest.
func CompilePOSIX(expr string) (*Regexp, error)

// MustCompile is like [Compile] but panics if the expression cannot be parsed. It simplifies safe initialization of global variables holding compiled regular expressions.
func MustCompile(str string) *Regexp

// MustCompilePOSIX is like [CompilePOSIX] but panics if the expression cannot be parsed. It simplifies safe initialization of global variables holding compiled regular expressions.
func MustCompilePOSIX(str string) *Regexp

// MatchReader reports whether the text returned by the [io.RuneReader] contains any match of the regular expression pattern. More complicated queries need to use [Compile] and the full [Regexp] interface.
func MatchReader(pattern string, r io.RuneReader) (matched bool, err error)

// MatchString reports whether the string s contains any match of the regular expression pattern. More complicated queries need to use [Compile] and the full [Regexp] interface.
func MatchString(pattern string, s string) (matched bool, err error)

// Match reports whether the byte slice b contains any match of the regular expression pattern. More complicated queries need to use [Compile] and the full [Regexp] interface.
func Match(pattern string, b []byte) (matched bool, err error)

// QuoteMeta returns a string that escapes all regular expression metacharacters inside the argument text; the returned string is a regular expression matching the literal text.
func QuoteMeta(s string) string
