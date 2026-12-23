// Package strings implements simple functions to manipulate UTF-8 encoded strings.
package strings // import "strings"

// A Builder is used to efficiently build a string using [Builder.Write] methods. It minimizes memory copying. The zero value is ready to use. Do not copy a non-zero Builder.
type Builder struct{}

  // String returns the accumulated string.
  func (v Builder) String() string

  // Len returns the number of accumulated bytes; b.Len() == len(b.String()).
  func (v Builder) Len() int

  // Cap returns the capacity of the builder's underlying byte slice. It is the total space allocated for the string being built and includes any bytes already written.
  func (v Builder) Cap() int

  // Reset resets the [Builder] to be empty.
  func (v Builder) Reset()

  // Grow grows b's capacity, if necessary, to guarantee space for another n bytes. After Grow(n), at least n bytes can be written to b without another allocation. If n is negative, Grow panics.
  func (v Builder) Grow(n int)

  // Write appends the contents of p to b's buffer. Write always returns len(p), nil.
  func (v Builder) Write(p []byte) (int, error)

  // WriteByte appends the byte c to b's buffer. The returned error is always nil.
  func (v Builder) WriteByte(c byte) error

  // WriteRune appends the UTF-8 encoding of Unicode code point r to b's buffer. It returns the number of bytes written and a nil error.
  func (v Builder) WriteRune(r rune) (int, error)

  // WriteString appends the contents of s to b's buffer. It returns the length of s and a nil error.
  func (v Builder) WriteString(s string) (int, error)

// Clone returns a fresh copy of s. It guarantees to make a copy of s into a new allocation, which can be important when retaining only a small substring of a much larger string. Using Clone can help such programs use less memory. Of course, since using Clone makes a copy, overuse of Clone can make programs use more memory. Clone should typically be used only rarely, and only when profiling indicates that it is needed. For strings of length zero the string "" will be returned and no allocation is made.
func Clone(s string) string

// Compare returns an integer comparing two strings lexicographically. The result will be 0 if a == b, -1 if a < b, and +1 if a > b.
func Compare(a, b string) int

// Lines returns an iterator over the newline-terminated lines in the string s. The lines yielded by the iterator include their terminating newlines. If s is empty, the iterator yields no lines at all. If s does not end in a newline, the final yielded line will not end in a newline. It returns a single-use iterator.
func Lines(s string) iter.Seq[string]

// SplitSeq returns an iterator over all substrings of s separated by sep. The iterator yields the same strings that would be returned by [Split](s, sep), but without constructing the slice. It returns a single-use iterator.
func SplitSeq(s, sep string) iter.Seq[string]

// SplitAfterSeq returns an iterator over substrings of s split after each instance of sep. The iterator yields the same strings that would be returned by [SplitAfter](s, sep), but without constructing the slice. It returns a single-use iterator.
func SplitAfterSeq(s, sep string) iter.Seq[string]

// FieldsSeq returns an iterator over substrings of s split around runs of whitespace characters, as defined by [unicode.IsSpace]. The iterator yields the same strings that would be returned by [Fields](s), but without constructing the slice.
func FieldsSeq(s string) iter.Seq[string]

// FieldsFuncSeq returns an iterator over substrings of s split around runs of Unicode code points satisfying f(c). The iterator yields the same strings that would be returned by [FieldsFunc](s), but without constructing the slice.
func FieldsFuncSeq(s string, f func(rune) bool) iter.Seq[string]

// A Reader implements the [io.Reader], [io.ReaderAt], [io.ByteReader], [io.ByteScanner], [io.RuneReader], [io.RuneScanner], [io.Seeker], and [io.WriterTo] interfaces by reading from a string. The zero value for Reader operates like a Reader of an empty string.
type Reader struct{}

  // Len returns the number of bytes of the unread portion of the string.
  func (v Reader) Len() int

  // Size returns the original length of the underlying string. Size is the number of bytes available for reading via [Reader.ReadAt]. The returned value is always the same and is not affected by calls to any other method.
  func (v Reader) Size() int64

  // Read implements the [io.Reader] interface.
  func (v Reader) Read(b []byte) (n int, err error)

  // ReadAt implements the [io.ReaderAt] interface.
  func (v Reader) ReadAt(b []byte, off int64) (n int, err error)

  // ReadByte implements the [io.ByteReader] interface.
  func (v Reader) ReadByte() (byte, error)

  // UnreadByte implements the [io.ByteScanner] interface.
  func (v Reader) UnreadByte() error

  // ReadRune implements the [io.RuneReader] interface.
  func (v Reader) ReadRune() (ch rune, size int, err error)

  // UnreadRune implements the [io.RuneScanner] interface.
  func (v Reader) UnreadRune() error

  // Seek implements the [io.Seeker] interface.
  func (v Reader) Seek(offset int64, whence int) (int64, error)

  // WriteTo implements the [io.WriterTo] interface.
  func (v Reader) WriteTo(w io.Writer) (n int64, err error)

  // Reset resets the [Reader] to be reading from s.
  func (v Reader) Reset(s string)

// NewReader returns a new [Reader] reading from s. It is similar to [bytes.NewBufferString] but more efficient and non-writable.
func NewReader(s string) *Reader

// Replacer replaces a list of strings with replacements. It is safe for concurrent use by multiple goroutines.
type Replacer struct{}

  // Replace returns a copy of s with all replacements performed.
  func (v Replacer) Replace(s string) string

  // WriteString writes s to w with all replacements performed.
  func (v Replacer) WriteString(w io.Writer, s string) (n int, err error)

// NewReplacer returns a new [Replacer] from a list of old, new string pairs. Replacements are performed in the order they appear in the target string, without overlapping matches. The old string comparisons are done in argument order.
func NewReplacer(oldnew ...string) *Replacer

// Count counts the number of non-overlapping instances of substr in s. If substr is an empty string, Count returns 1 + the number of Unicode code points in s.
func Count(s, substr string) int

// Contains reports whether substr is within s.
func Contains(s, substr string) bool

// ContainsAny reports whether any Unicode code points in chars are within s.
func ContainsAny(s, chars string) bool

// ContainsRune reports whether the Unicode code point r is within s.
func ContainsRune(s string, r rune) bool

// ContainsFunc reports whether any Unicode code points r within s satisfy f(r). It stops as soon as a call to f returns true.
func ContainsFunc(s string, f func(rune) bool) bool

// LastIndex returns the index of the last instance of substr in s, or -1 if substr is not present in s.
func LastIndex(s, substr string) int

// IndexByte returns the index of the first instance of c in s, or -1 if c is not present in s.
func IndexByte(s string, c byte) int

// IndexRune returns the index of the first instance of the Unicode code point r, or -1 if rune is not present in s. If r is [utf8.RuneError], it returns the first instance of any invalid UTF-8 byte sequence.
func IndexRune(s string, r rune) int

// IndexAny returns the index of the first instance of any Unicode code point from chars in s, or -1 if no Unicode code point from chars is present in s.
func IndexAny(s, chars string) int

// LastIndexAny returns the index of the last instance of any Unicode code point from chars in s, or -1 if no Unicode code point from chars is present in s.
func LastIndexAny(s, chars string) int

// LastIndexByte returns the index of the last instance of c in s, or -1 if c is not present in s.
func LastIndexByte(s string, c byte) int

// SplitN slices s into substrings separated by sep and returns a slice of the substrings between those separators.
func SplitN(s, sep string, n int) []string

// SplitAfterN slices s into substrings after each instance of sep and returns a slice of those substrings.
func SplitAfterN(s, sep string, n int) []string

// Split slices s into all substrings separated by sep and returns a slice of the substrings between those separators.
func Split(s, sep string) []string

// SplitAfter slices s into all substrings after each instance of sep and returns a slice of those substrings.
func SplitAfter(s, sep string) []string

// Fields splits the string s around each instance of one or more consecutive white space characters, as defined by [unicode.IsSpace], returning a slice of substrings of s or an empty slice if s contains only white space. Every element of the returned slice is non-empty. Unlike [Split], leading and trailing runs of white space characters are discarded.
func Fields(s string) []string

// FieldsFunc splits the string s at each run of Unicode code points c satisfying f(c) and returns an array of slices of s. If all code points in s satisfy f(c) or the string is empty, an empty slice is returned. Every element of the returned slice is non-empty. Unlike [Split], leading and trailing runs of code points satisfying f(c) are discarded.
func FieldsFunc(s string, f func(rune) bool) []string

// Join concatenates the elements of its first argument to create a single string. The separator string sep is placed between elements in the resulting string.
func Join(elems []string, sep string) string

// HasPrefix reports whether the string s begins with prefix.
func HasPrefix(s, prefix string) bool

// HasSuffix reports whether the string s ends with suffix.
func HasSuffix(s, suffix string) bool

// Map returns a copy of the string s with all its characters modified according to the mapping function. If mapping returns a negative value, the character is dropped from the string with no replacement.
func Map(mapping func(rune) rune, s string) string

// Repeat returns a new string consisting of count copies of the string s.
func Repeat(s string, count int) string

// ToUpper returns s with all Unicode letters mapped to their upper case.
func ToUpper(s string) string

// ToLower returns s with all Unicode letters mapped to their lower case.
func ToLower(s string) string

// ToTitle returns a copy of the string s with all Unicode letters mapped to their Unicode title case.
func ToTitle(s string) string

// ToUpperSpecial returns a copy of the string s with all Unicode letters mapped to their upper case using the case mapping specified by c.
func ToUpperSpecial(c unicode.SpecialCase, s string) string

// ToLowerSpecial returns a copy of the string s with all Unicode letters mapped to their lower case using the case mapping specified by c.
func ToLowerSpecial(c unicode.SpecialCase, s string) string

// ToTitleSpecial returns a copy of the string s with all Unicode letters mapped to their Unicode title case, giving priority to the special casing rules.
func ToTitleSpecial(c unicode.SpecialCase, s string) string

// ToValidUTF8 returns a copy of the string s with each run of invalid UTF-8 byte sequences replaced by the replacement string, which may be empty.
func ToValidUTF8(s, replacement string) string

// Title returns a copy of the string s with all Unicode letters that begin words mapped to their Unicode title case.
func Title(s string) string

// TrimLeftFunc returns a slice of the string s with all leading Unicode code points c satisfying f(c) removed.
func TrimLeftFunc(s string, f func(rune) bool) string

// TrimRightFunc returns a slice of the string s with all trailing Unicode code points c satisfying f(c) removed.
func TrimRightFunc(s string, f func(rune) bool) string

// TrimFunc returns a slice of the string s with all leading and trailing Unicode code points c satisfying f(c) removed.
func TrimFunc(s string, f func(rune) bool) string

// IndexFunc returns the index into s of the first Unicode code point satisfying f(c), or -1 if none do.
func IndexFunc(s string, f func(rune) bool) int

// LastIndexFunc returns the index into s of the last Unicode code point satisfying f(c), or -1 if none do.
func LastIndexFunc(s string, f func(rune) bool) int

// Trim returns a slice of the string s with all leading and trailing Unicode code points contained in cutset removed.
func Trim(s, cutset string) string

// TrimLeft returns a slice of the string s with all leading Unicode code points contained in cutset removed.
func TrimLeft(s, cutset string) string

// TrimRight returns a slice of the string s, with all trailing Unicode code points contained in cutset removed.
func TrimRight(s, cutset string) string

// TrimSpace returns a slice (substring) of the string s, with all leading and trailing white space removed, as defined by Unicode.
func TrimSpace(s string) string

// TrimPrefix returns s without the provided leading prefix string. If s doesn't start with prefix, s is returned unchanged.
func TrimPrefix(s, prefix string) string

// TrimSuffix returns s without the provided trailing suffix string. If s doesn't end with suffix, s is returned unchanged.
func TrimSuffix(s, suffix string) string

// Replace returns a copy of the string s with the first n non-overlapping instances of old replaced by new. If old is empty, it matches at the beginning of the string and after each UTF-8 sequence, yielding up to k+1 replacements for a k-rune string. If n < 0, there is no limit on the number of replacements.
func Replace(s, old, new string, n int) string

// ReplaceAll returns a copy of the string s with all non-overlapping instances of old replaced by new. If old is empty, it matches at the beginning of the string and after each UTF-8 sequence, yielding up to k+1 replacements for a k-rune string.
func ReplaceAll(s, old, new string) string

// EqualFold reports whether s and t, interpreted as UTF-8 strings, are equal under simple Unicode case-folding, which is a more general form of case-insensitivity.
func EqualFold(s, t string) bool

// Index returns the index of the first instance of substr in s, or -1 if substr is not present in s.
func Index(s, substr string) int

// Cut slices s around the first instance of sep, returning the text before and after sep. The found result reports whether sep appears in s. If sep does not appear in s, cut returns s, "", false.
func Cut(s, sep string) (before, after string, found bool)

// CutPrefix returns s without the provided leading prefix string and reports whether it found the prefix. If s doesn't start with prefix, CutPrefix returns s, false. If prefix is the empty string, CutPrefix returns s, true.
func CutPrefix(s, prefix string) (after string, found bool)

// CutSuffix returns s without the provided ending suffix string and reports whether it found the suffix. If s doesn't end with suffix, CutSuffix returns s, false. If suffix is the empty string, CutSuffix returns s, true.
func CutSuffix(s, suffix string) (before string, found bool)

// CutLast slices s around the last instance of sep, returning the text before and after sep. The found result reports whether sep appears in s. If sep does not appear in s, CutLast returns s, "", false.
func CutLast(s, sep string) (before, after string, found bool)
