// Package parse builds parse trees for templates as defined by text/template and html/template.
package parse // import "text/template/parse"

// A Node is an element in the parse tree. The interface is trivial. The interface contains an unexported method so that only types local to this package can satisfy it.
type Node struct{}

  // Return the node kind for dispatch when walking a parsed template.
  func (v Node) Type() NodeType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Node) String() string

  // Copy does a deep copy of the Node and all its components. To avoid type assertions, some XxxNodes also have specialized CopyXxx methods that return *XxxNode.
  func (v Node) Copy() Node

  // byte position of start of node in full original input string
  func (v Node) Position() Pos

// NodeType identifies the type of a parse tree node.
type NodeType struct{}

  // Type returns itself and provides an easy default implementation for embedding in a Node. Embedded in all non-trivial Nodes.
  func (v NodeType) Type() NodeType

// Pos represents a byte position in the original input text from which this template was parsed.
type Pos struct{}

  // Return the byte position associated with this node in the template source.
  func (v Pos) Position() Pos

// Plain text.
const NodeText NodeType

// A non-control action such as a field evaluation.
const NodeAction NodeType

// A boolean constant.
const NodeBool NodeType

// A sequence of field accesses.
const NodeChain NodeType

// An element of a pipeline.
const NodeCommand NodeType

// The cursor, dot.
const NodeDot NodeType

// A field or method name.
const NodeField NodeType

// An identifier; always a function name.
const NodeIdentifier NodeType

// An if action.
const NodeIf NodeType

// A list of Nodes.
const NodeList NodeType

// An untyped nil constant.
const NodeNil NodeType

// A numerical constant.
const NodeNumber NodeType

// A pipeline of commands.
const NodePipe NodeType

// A range action.
const NodeRange NodeType

// A string constant.
const NodeString NodeType

// A template invocation action.
const NodeTemplate NodeType

// A $ variable.
const NodeVariable NodeType

// A with action.
const NodeWith NodeType

// A comment.
const NodeComment NodeType

// A break action.
const NodeBreak NodeType

// A continue action.
const NodeContinue NodeType

// ListNode holds a sequence of nodes.
type ListNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The element nodes in lexical order.
  Nodes []Node

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ListNode) String() string

  // Copy list for `ListNode`. Returns `*ListNode`.
  func (v ListNode) CopyList() *ListNode

  // Return an independent copy of this template parse node.
  func (v ListNode) Copy() Node

// TextNode holds plain text.
type TextNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The text; may span newlines.
  Text []byte

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TextNode) String() string

  // Return an independent copy of this template parse node.
  func (v TextNode) Copy() Node

// CommentNode holds a comment.
type CommentNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Comment text.
  Text string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v CommentNode) String() string

  // Return an independent copy of this template parse node.
  func (v CommentNode) Copy() Node

// PipeNode holds a pipeline with optional declaration
type PipeNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The line number in the input. Deprecated: Kept for compatibility.
  Line int

  // The variables are being assigned, not declared.
  IsAssign bool

  // Variables in lexical order.
  Decl []*VariableNode

  // The commands in lexical order.
  Cmds []*CommandNode

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v PipeNode) String() string

  // Copy pipe for `PipeNode`. Returns `*PipeNode`.
  func (v PipeNode) CopyPipe() *PipeNode

  // Return an independent copy of this template parse node.
  func (v PipeNode) Copy() Node

// ActionNode holds an action (something bounded by delimiters). Control actions have their own nodes; ActionNode represents simple ones such as field evaluations and parenthesized pipelines.
type ActionNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The line number in the input. Deprecated: Kept for compatibility.
  Line int

  // The pipeline in the action.
  Pipe *PipeNode

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ActionNode) String() string

  // Return an independent copy of this template parse node.
  func (v ActionNode) Copy() Node

// CommandNode holds a command (a pipeline inside an evaluating action).
type CommandNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Arguments in lexical order: Identifier, field, or constant.
  Args []Node

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v CommandNode) String() string

  // Return an independent copy of this template parse node.
  func (v CommandNode) Copy() Node

// IdentifierNode holds an identifier.
type IdentifierNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The identifier's name.
  Ident string

  // SetPos sets the position. [NewIdentifier] is a public method so we can't modify its signature. Chained for convenience. TODO: fix one day?
  func (v IdentifierNode) SetPos(pos Pos) *IdentifierNode

  // SetTree sets the parent tree for the node. [NewIdentifier] is a public method so we can't modify its signature. Chained for convenience. TODO: fix one day?
  func (v IdentifierNode) SetTree(t *Tree) *IdentifierNode

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v IdentifierNode) String() string

  // Return an independent copy of this template parse node.
  func (v IdentifierNode) Copy() Node

// NewIdentifier returns a new [IdentifierNode] with the given identifier name.
func NewIdentifier(ident string) *IdentifierNode

// VariableNode holds a list of variable names, possibly with chained field accesses. The dollar sign is part of the (first) name.
type VariableNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Variable name and fields in lexical order.
  Ident []string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v VariableNode) String() string

  // Return an independent copy of this template parse node.
  func (v VariableNode) Copy() Node

// DotNode holds the special identifier '.'.
type DotNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Return the node kind for dispatch when walking a parsed template.
  func (v DotNode) Type() NodeType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v DotNode) String() string

  // Return an independent copy of this template parse node.
  func (v DotNode) Copy() Node

// NilNode holds the special identifier 'nil' representing an untyped nil constant.
type NilNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Return the node kind for dispatch when walking a parsed template.
  func (v NilNode) Type() NodeType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v NilNode) String() string

  // Return an independent copy of this template parse node.
  func (v NilNode) Copy() Node

// FieldNode holds a field (identifier starting with '.'). The names may be chained ('.x.y'). The period is dropped from each ident.
type FieldNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The identifiers in lexical order.
  Ident []string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v FieldNode) String() string

  // Return an independent copy of this template parse node.
  func (v FieldNode) Copy() Node

// ChainNode holds a term followed by a chain of field accesses (identifier starting with '.'). The names may be chained ('.x.y'). The periods are dropped from each ident.
type ChainNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Node recorded by `ChainNode`. Access this field on the parse package’s `ChainNode` value.
  Node Node

  // The identifiers in lexical order.
  Field []string

  // Add adds the named field (which should start with a period) to the end of the chain.
  func (v ChainNode) Add(field string)

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ChainNode) String() string

  // Return an independent copy of this template parse node.
  func (v ChainNode) Copy() Node

// BoolNode holds a boolean constant.
type BoolNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The value of the boolean constant.
  True bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v BoolNode) String() string

  // Return an independent copy of this template parse node.
  func (v BoolNode) Copy() Node

// NumberNode holds a number: signed or unsigned integer, float, or complex. The value is parsed and stored under all the types that can represent the value. This simulates in a small amount of code the behavior of Go's ideal constants.
type NumberNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Number has an integral value.
  IsInt bool

  // Number has an unsigned integral value.
  IsUint bool

  // Number has a floating-point value.
  IsFloat bool

  // Number is complex.
  IsComplex bool

  // The signed integer value.
  Int64 int64

  // The unsigned integer value.
  Uint64 uint64

  // The floating-point value.
  Float64 float64

  // The complex value.
  Complex128 complex128

  // The original textual representation from the input.
  Text string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v NumberNode) String() string

  // Return an independent copy of this template parse node.
  func (v NumberNode) Copy() Node

// StringNode holds a string constant. The value has been "unquoted".
type StringNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The original text of the string, with quotes.
  Quoted string

  // The string, after quote processing.
  Text string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v StringNode) String() string

  // Return an independent copy of this template parse node.
  func (v StringNode) Copy() Node

// BranchNode is the common representation of if, range, and with.
type BranchNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The line number in the input. Deprecated: Kept for compatibility.
  Line int

  // The pipeline to be evaluated.
  Pipe *PipeNode

  // What to execute if the value is non-empty.
  List *ListNode

  // What to execute if the value is empty (nil if absent).
  ElseList *ListNode

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v BranchNode) String() string

  // Return an independent copy of this template parse node.
  func (v BranchNode) Copy() Node

// IfNode represents an {{if}} action and its commands.
type IfNode struct{}

  // Embedded field `BranchNode`. Access it with `v.BranchNode` to select this component explicitly.
  BranchNode BranchNode

  // Return an independent copy of this template parse node.
  func (v IfNode) Copy() Node

// BreakNode represents a {{break}} action.
type BreakNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Line recorded by `BreakNode`. Access this field on the parse package’s `BreakNode` value.
  Line int

  // Return an independent copy of this template parse node.
  func (v BreakNode) Copy() Node

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v BreakNode) String() string

// ContinueNode represents a {{continue}} action.
type ContinueNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // Line recorded by `ContinueNode`. Access this field on the parse package’s `ContinueNode` value.
  Line int

  // Return an independent copy of this template parse node.
  func (v ContinueNode) Copy() Node

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ContinueNode) String() string

// RangeNode represents a {{range}} action and its commands.
type RangeNode struct{}

  // Embedded field `BranchNode`. Access it with `v.BranchNode` to select this component explicitly.
  BranchNode BranchNode

  // Return an independent copy of this template parse node.
  func (v RangeNode) Copy() Node

// WithNode represents a {{with}} action and its commands.
type WithNode struct{}

  // Embedded field `BranchNode`. Access it with `v.BranchNode` to select this component explicitly.
  BranchNode BranchNode

  // Return an independent copy of this template parse node.
  func (v WithNode) Copy() Node

// TemplateNode represents a {{template}} action.
type TemplateNode struct{}

  // Embedded field `NodeType`. Access it with `v.NodeType` to select this component explicitly.
  NodeType NodeType

  // Embedded field `Pos`. Access it with `v.Pos` to select this component explicitly.
  Pos Pos

  // The line number in the input. Deprecated: Kept for compatibility.
  Line int

  // The name of the template (unquoted).
  Name string

  // The command to evaluate as dot for the template.
  Pipe *PipeNode

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TemplateNode) String() string

  // Return an independent copy of this template parse node.
  func (v TemplateNode) Copy() Node

// Tree is the representation of a single parsed template.
type Tree struct{}

  // name of the template represented by the tree.
  Name string

  // name of the top-level template during parsing, for error messages.
  ParseName string

  // top-level root of the tree.
  Root *ListNode

  // parsing mode.
  Mode Mode

  // Copy returns a copy of the [Tree]. Any parsing state is discarded.
  func (v Tree) Copy() *Tree

  // ErrorContext returns a textual representation of the location of the node in the input text. The receiver is only used when the node does not have a pointer to the tree inside, which can occur in old code.
  func (v Tree) ErrorContext(n Node) (location, context string)

  // Parse parses the template definition string to construct a representation of the template for execution. If either action delimiter string is empty, the default ("{{" or "}}") is used. Embedded template definitions are added to the treeSet map.
  func (v Tree) Parse(text, leftDelim, rightDelim string, treeSet map[string]*Tree, funcs ...map[string]any) (tree *Tree, err error)

// A Mode value is a set of flags (or 0). Modes control parser behavior.
type Mode struct{}

// parse comments and add them to AST
const ParseComments Mode

// do not check that functions are defined
const SkipFuncCheck Mode

// Parse returns a map from template name to [Tree], created by parsing the templates described in the argument string. The top-level template will be given the specified name. If an error is encountered, parsing stops and an empty map is returned with the error.
func Parse(name, text, leftDelim, rightDelim string, funcs ...map[string]any) (map[string]*Tree, error)

// New allocates a new parse tree with the given name.
func New(name string, funcs ...map[string]any) *Tree

// IsEmptyTree reports whether this tree (node) is empty of everything but space or comments.
func IsEmptyTree(n Node) bool
