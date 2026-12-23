// Package syntax parses regular expressions into parse trees and compiles parse trees into programs.
package syntax // import "regexp/syntax"

// Compile compiles the regexp into a program to be executed. The regexp should have been simplified already (returned from re.Simplify).
func Compile(re *Regexp) (*Prog, error)

// An Op is a single regular expression operator.
type Op struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Op) String() string

// An Error describes a failure to parse a regular expression and gives the offending expression.
type Error struct{}

  // Code recorded by `Error`. Access this field on the syntax package’s `Error` value.
  Code ErrorCode

  // Expr recorded by `Error`. Access this field on the syntax package’s `Error` value.
  Expr string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v Error) Error() string

// An ErrorCode describes a failure to parse a regular expression.
type ErrorCode struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ErrorCode) String() string

// Unexpected error
const ErrInternalError ErrorCode

// Parse errors
const ErrInvalidCharClass ErrorCode

// Value `"invalid character class range"` of type `ErrorCode`. Compare against `syntax.ErrInvalidCharRange`.
const ErrInvalidCharRange ErrorCode

// Value `"invalid escape sequence"` of type `ErrorCode`. Compare against `syntax.ErrInvalidEscape`.
const ErrInvalidEscape ErrorCode

// Value `"invalid named capture"` of type `ErrorCode`. Compare against `syntax.ErrInvalidNamedCapture`.
const ErrInvalidNamedCapture ErrorCode

// Value `"invalid or unsupported Perl syntax"` of type `ErrorCode`. Compare against `syntax.ErrInvalidPerlOp`.
const ErrInvalidPerlOp ErrorCode

// Value `"invalid nested repetition operator"` of type `ErrorCode`. Compare against `syntax.ErrInvalidRepeatOp`.
const ErrInvalidRepeatOp ErrorCode

// Value `"invalid repeat count"` of type `ErrorCode`. Compare against `syntax.ErrInvalidRepeatSize`.
const ErrInvalidRepeatSize ErrorCode

// Value `"invalid UTF-8"` of type `ErrorCode`. Compare against `syntax.ErrInvalidUTF8`.
const ErrInvalidUTF8 ErrorCode

// Value `"missing closing ]"` of type `ErrorCode`. Compare against `syntax.ErrMissingBracket`.
const ErrMissingBracket ErrorCode

// Value `"missing closing )"` of type `ErrorCode`. Compare against `syntax.ErrMissingParen`.
const ErrMissingParen ErrorCode

// Value `"missing argument to repetition operator"` of type `ErrorCode`. Compare against `syntax.ErrMissingRepeatArgument`.
const ErrMissingRepeatArgument ErrorCode

// Value `"trailing backslash at end of expression"` of type `ErrorCode`. Compare against `syntax.ErrTrailingBackslash`.
const ErrTrailingBackslash ErrorCode

// Value `"unexpected )"` of type `ErrorCode`. Compare against `syntax.ErrUnexpectedParen`.
const ErrUnexpectedParen ErrorCode

// Value `"expression nests too deeply"` of type `ErrorCode`. Compare against `syntax.ErrNestingDepth`.
const ErrNestingDepth ErrorCode

// Value `"expression too large"` of type `ErrorCode`. Compare against `syntax.ErrLarge`.
const ErrLarge ErrorCode

// Flags control the behavior of the parser and record information about regexp context.
type Flags struct{}

// case-insensitive match
const FoldCase Flags

// treat pattern as literal string
const Literal Flags

// allow character classes like [^a-z] and [[:space:]] to match newline
const ClassNL Flags

// allow . to match newline
const DotNL Flags

// treat ^ and $ as only matching at beginning and end of text
const OneLine Flags

// make repetition operators default to non-greedy
const NonGreedy Flags

// allow Perl extensions
const PerlX Flags

// allow \p{Han}, \P{Han} for Unicode group and negation
const UnicodeGroups Flags

// regexp OpEndText was $, not \z
const WasDollar Flags

// regexp contains no counted repetition
const Simple Flags

// Match nl identifier in `regexp/syntax`. Refer to it as `syntax.MatchNL` in comparisons.
const MatchNL

// as close to Perl as possible
const Perl

// POSIX syntax
const POSIX Flags

// Parse parses a regular expression string s, controlled by the specified Flags, and returns a regular expression parse tree. The syntax is described in the top-level comment.
func Parse(s string, flags Flags) (*Regexp, error)

// A Prog is a compiled regular expression program.
type Prog struct{}

  // Inst recorded by `Prog`. The slice preserves the order of the entries.
  Inst []Inst

  // index of start instruction
  Start int

  // number of InstCapture insts in re
  NumCap int

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Prog) String() string

  // Prefix returns a literal string that all matches for the regexp must start with. Complete is true if the prefix is the entire match.
  func (v Prog) Prefix() (prefix string, complete bool)

  // StartCond returns the leading empty-width conditions that must be true in any match. It returns ^EmptyOp(0) if no matches are possible.
  func (v Prog) StartCond() EmptyOp

// An InstOp is an instruction opcode.
type InstOp struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v InstOp) String() string

// Value `0` of type `InstOp`. Compare against `syntax.InstAlt`.
const InstAlt InstOp

// Value `1` of type `InstOp`. Compare against `syntax.InstAltMatch`.
const InstAltMatch InstOp

// Value `2` of type `InstOp`. Compare against `syntax.InstCapture`.
const InstCapture InstOp

// Value `3` of type `InstOp`. Compare against `syntax.InstEmptyWidth`.
const InstEmptyWidth InstOp

// Value `4` of type `InstOp`. Compare against `syntax.InstMatch`.
const InstMatch InstOp

// Value `5` of type `InstOp`. Compare against `syntax.InstFail`.
const InstFail InstOp

// Value `6` of type `InstOp`. Compare against `syntax.InstNop`.
const InstNop InstOp

// Value `7` of type `InstOp`. Compare against `syntax.InstRune`.
const InstRune InstOp

// Value `8` of type `InstOp`. Compare against `syntax.InstRune1`.
const InstRune1 InstOp

// Value `9` of type `InstOp`. Compare against `syntax.InstRuneAny`.
const InstRuneAny InstOp

// Value `10` of type `InstOp`. Compare against `syntax.InstRuneAnyNotNL`.
const InstRuneAnyNotNL InstOp

// An EmptyOp specifies a kind or mixture of zero-width assertions.
type EmptyOp struct{}

// Value `1 << 0` of type `EmptyOp`. Compare against `syntax.EmptyBeginLine`.
const EmptyBeginLine EmptyOp

// Value `1 << 1` of type `EmptyOp`. Compare against `syntax.EmptyEndLine`.
const EmptyEndLine EmptyOp

// Value `1 << 2` of type `EmptyOp`. Compare against `syntax.EmptyBeginText`.
const EmptyBeginText EmptyOp

// Value `1 << 3` of type `EmptyOp`. Compare against `syntax.EmptyEndText`.
const EmptyEndText EmptyOp

// Value `1 << 4` of type `EmptyOp`. Compare against `syntax.EmptyWordBoundary`.
const EmptyWordBoundary EmptyOp

// Value `1 << 5` of type `EmptyOp`. Compare against `syntax.EmptyNoWordBoundary`.
const EmptyNoWordBoundary EmptyOp

// EmptyOpContext returns the zero-width assertions satisfied at the position between the runes r1 and r2. Passing r1 == -1 indicates that the position is at the beginning of the text. Passing r2 == -1 indicates that the position is at the end of the text.
func EmptyOpContext(r1, r2 rune) EmptyOp

// IsWordChar reports whether r is considered a “word character” during the evaluation of the \b and \B zero-width assertions. These assertions are ASCII-only: the word characters are [A-Za-z0-9_].
func IsWordChar(r rune) bool

// An Inst is a single instruction in a regular expression program.
type Inst struct{}

  // Op recorded by `Inst`. Access this field on the syntax package’s `Inst` value.
  Op InstOp

  // all but InstMatch, InstFail
  Out uint32

  // InstAlt, InstAltMatch, InstCapture, InstEmptyWidth
  Arg uint32

  // Rune recorded by `Inst`. The slice preserves the order of the entries.
  Rune []rune

  // MatchRune reports whether the instruction matches (and consumes) r. It should only be called when i.Op == [InstRune].
  func (v Inst) MatchRune(r rune) bool

  // MatchRunePos checks whether the instruction matches (and consumes) r. If so, MatchRunePos returns the index of the matching rune pair (or, when len(i.Rune) == 1, rune singleton). If not, MatchRunePos returns -1. MatchRunePos should only be called when i.Op == [InstRune].
  func (v Inst) MatchRunePos(r rune) int

  // MatchEmptyWidth reports whether the instruction matches an empty string between the runes before and after. It should only be called when i.Op == [InstEmptyWidth].
  func (v Inst) MatchEmptyWidth(before rune, after rune) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Inst) String() string

// A Regexp is a node in a regular expression syntax tree.
type Regexp struct{}

  // operator
  Op Op

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags Flags

  // subexpressions, if any
  Sub []*Regexp

  // storage for short Sub
  Sub0 [1]*Regexp

  // matched runes, for OpLiteral, OpCharClass
  Rune []rune

  // storage for short Rune
  Rune0 [2]rune

  // min, max for OpRepeat
  Min int

  // min, max for OpRepeat
  Max int

  // capturing index, for OpCapture
  Cap int

  // capturing name, for OpCapture
  Name string

  // Equal reports whether x and y have identical structure.
  func (v Regexp) Equal(y *Regexp) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Regexp) String() string

  // MaxCap walks the regexp to find the maximum capture index.
  func (v Regexp) MaxCap() int

  // CapNames walks the regexp to find the names of capturing groups.
  func (v Regexp) CapNames() []string

  // Simplify returns a regexp equivalent to re but without counted repetitions and with various other simplifications, such as rewriting /(?:a+)+/ to /a+/. The resulting regexp will execute correctly but its string representation will not produce the same parse tree, because capturing parentheses may have been duplicated or removed. For example, the simplified form for /(x){1,2}/ is /(x)(x)?/ but both parentheses capture as $1. The returned regexp may share structure with or be the original.
  func (v Regexp) Simplify() *Regexp

// matches no strings
const OpNoMatch Op

// matches empty string
const OpEmptyMatch Op

// matches Runes sequence
const OpLiteral Op

// matches Runes interpreted as range pair list
const OpCharClass Op

// matches any character except newline
const OpAnyCharNotNL Op

// matches any character
const OpAnyChar Op

// matches empty string at beginning of line
const OpBeginLine Op

// matches empty string at end of line
const OpEndLine Op

// matches empty string at beginning of text
const OpBeginText Op

// matches empty string at end of text
const OpEndText Op

// matches word boundary `\b`
const OpWordBoundary Op

// matches word non-boundary `\B`
const OpNoWordBoundary Op

// capturing subexpression with index Cap, optional name Name
const OpCapture Op

// matches Sub[0] zero or more times
const OpStar Op

// matches Sub[0] one or more times
const OpPlus Op

// matches Sub[0] zero or one times
const OpQuest Op

// matches Sub[0] at least Min times, at most Max (Max == -1 is no limit)
const OpRepeat Op

// matches concatenation of Subs
const OpConcat Op

// matches alternation of Subs
const OpAlternate Op
