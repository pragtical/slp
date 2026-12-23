// Package types declares the data types and implements the algorithms for type-checking of Go packages.
package types // import "go/types"

// An Alias represents an alias type.
type Alias struct{}

  // Obj returns the type name for the declaration defining the alias type a. For instantiated types, this is same as the type name of the origin type.
  func (v Alias) Obj() *TypeName

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Alias) String() string

  // Underlying returns the [underlying type] of the alias type a, which is the underlying type of the aliased type. Underlying types are never Named, TypeParam, or Alias types.
  func (v Alias) Underlying() Type

  // Origin returns the generic Alias type of which a is an instance. If a is not an instance of a generic alias, Origin returns a.
  func (v Alias) Origin() *Alias

  // TypeParams returns the type parameters of the alias type a, or nil. A generic Alias and its instances have the same type parameters.
  func (v Alias) TypeParams() *TypeParamList

  // SetTypeParams sets the type parameters of the alias type a. The alias a must not have type arguments.
  func (v Alias) SetTypeParams(tparams []*TypeParam)

  // TypeArgs returns the type arguments used to instantiate the Alias type. If a is not an instance of a generic alias, the result is nil.
  func (v Alias) TypeArgs() *TypeList

  // Rhs returns the type R on the right-hand side of an alias declaration "type A = R", which may be another alias.
  func (v Alias) Rhs() Type

// NewAlias creates a new Alias type with the given type name and rhs. If rhs is nil, the alias is incomplete.
func NewAlias(obj *TypeName, rhs Type) *Alias

// Unalias returns t if it is not an alias type; otherwise it follows t's alias chain until it reaches a non-alias type which is then returned. Consequently, the result is never an alias type. Returns nil if the alias is incomplete.
func Unalias(t Type) Type

// An Error describes a type-checking error; it implements the error interface. A "soft" error is an error that still permits a valid interpretation of a package (such as "unused variable"); "hard" errors may lead to unpredictable behavior if ignored.
type Error struct{}

  // file set for interpretation of Pos
  Fset *token.FileSet

  // error position
  Pos token.Pos

  // error message
  Msg string

  // if set, error is "soft"
  Soft bool

  // Error returns an error string formatted as follows: filename:line:column: message
  func (v Error) Error() string

// An ArgumentError holds an error associated with an argument index.
type ArgumentError struct{}

  // Index recorded by `ArgumentError`. Access this field on the types package’s `ArgumentError` value.
  Index int

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ArgumentError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v ArgumentError) Unwrap() error

// An Importer resolves import paths to Packages.
type Importer struct{}

  // Import returns the imported package for the given import path. The semantics is like for ImporterFrom.ImportFrom except that dir and mode are ignored (since they are not present).
  func (v Importer) Import(path string) (*Package, error)

// ImportMode is reserved for future use.
type ImportMode struct{}

// An ImporterFrom resolves import paths to packages; it supports vendoring per https://golang.org/s/go15vendor. Use go/importer to obtain an ImporterFrom implementation.
type ImporterFrom struct{}

  // ImportFrom returns the imported package for the given import path when imported by a package file located in dir. If the import failed, besides returning an error, ImportFrom is encouraged to cache and return a package anyway, if one was created. This will reduce package inconsistencies and follow-on type checker errors due to the missing package. The mode value must be 0; it is reserved for future use. Two calls to ImportFrom with the same path and dir must return the same package.
  func (v ImporterFrom) ImportFrom(path, dir string, mode ImportMode) (*Package, error)

// A Config specifies the configuration for type checking. The zero value for Config is a ready-to-use default configuration.
type Config struct{}

  // Context is the context used for resolving global identifiers. If nil, the type checker will initialize this field with a newly created context.
  Context *Context

  // GoVersion describes the accepted Go language version. The string must start with a prefix of the form "go%d.%d" (e.g. "go1.20", "go1.21rc1", or "go1.21.0") or it must be empty; an empty string disables Go language version checks. If the format is invalid, invoking the type checker will result in an error.
  GoVersion string

  // If IgnoreFuncBodies is set, function bodies are not type-checked.
  IgnoreFuncBodies bool

  // If FakeImportC is set, `import "C"` (for packages requiring Cgo) declares an empty "C" package and errors are omitted for qualified identifiers referring to package C (which won't find an object). This feature is intended for the standard library cmd/api tool.
  FakeImportC bool

  // If Error != nil, it is called with each error found during type checking; err has dynamic type Error. Secondary errors (for instance, to enumerate all types involved in an invalid recursive type declaration) have error strings that start with a '\t' character. If Error == nil, type-checking stops with the first error found.
  Error func(err error)

  // An importer is used to import packages referred to from import declarations. If the installed importer implements ImporterFrom, the type checker calls ImportFrom instead of Import. The type checker reports an error if an importer is needed but none was installed.
  Importer Importer

  // If Sizes != nil, it provides the sizing functions for package unsafe. Otherwise SizesFor("gc", "amd64") is used instead.
  Sizes Sizes

  // If DisableUnusedImportCheck is set, packages are not checked for unused imports.
  DisableUnusedImportCheck bool

  // Check type-checks a package and returns the resulting package object and the first error if any. Additionally, if info != nil, Check populates each of the non-nil maps in the [Info] struct.
  func (v Config) Check(path string, fset *token.FileSet, files []*ast.File, info *Info) (*Package, error)

// Info holds result type information for a type-checked package. Only the information for which a map is provided is collected. If the package has type errors, the collected information may be incomplete.
type Info struct{}

  // Types maps expressions to their types, and for constant expressions, also their values. Invalid expressions are omitted.
  Types map[ast.Expr]TypeAndValue

  // Instances maps identifiers denoting generic types or functions to their type arguments and instantiated type.
  Instances map[*ast.Ident]Instance

  // Defs maps identifiers to the objects they define (including package names, dots "." of dot-imports, and blank "_" identifiers). For identifiers that do not denote objects (e.g., the package name in package clauses, or symbolic variables t in t := x.(type) of type switch headers), the corresponding objects are nil.
  Defs map[*ast.Ident]Object

  // Uses maps identifiers to the objects they denote.
  Uses map[*ast.Ident]Object

  // Implicits maps nodes to their implicitly declared objects, if any. The following node and object types may appear:
  Implicits map[ast.Node]Object

  // Selections maps selector expressions (excluding qualified identifiers) to their corresponding selections.
  Selections map[*ast.SelectorExpr]*Selection

  // Scopes maps ast.Nodes to the scopes they define. Package scopes are not associated with a specific node but with all files belonging to a package. Thus, the package scope can be found in the type-checked Package object. Scopes nest, with the Universe scope being the outermost scope, enclosing the package scope, which contains (one or more) files scopes, which enclose function scopes which in turn enclose statement and function literal scopes. Note that even though package-level functions are declared in the package scope, the function scopes are embedded in the file scope of the file containing the function declaration.
  Scopes map[ast.Node]*Scope

  // InitOrder is the list of package-level initializers in the order in which they must be executed. Initializers referring to variables related by an initialization dependency appear in topological order, the others appear in source order. Variables without an initialization expression do not appear in this list.
  InitOrder []*Initializer

  // FileVersions maps a file to its Go version string. If the file doesn't specify a version, the reported string is Config.GoVersion. Version strings begin with “go”, like “go1.21”, and are suitable for use with the [go/version] package.
  FileVersions map[*ast.File]string

  // TypeOf returns the type of expression e, or nil if not found. Precondition: the Types, Uses and Defs maps are populated.
  func (v Info) TypeOf(e ast.Expr) Type

  // ObjectOf returns the object denoted by the specified id, or nil if not found.
  func (v Info) ObjectOf(id *ast.Ident) Object

  // PkgNameOf returns the local package name defined by the import, or nil if not found.
  func (v Info) PkgNameOf(imp *ast.ImportSpec) *PkgName

// TypeAndValue reports the type and value (for constants) of the corresponding expression.
type TypeAndValue struct{}

  // Type recorded by `TypeAndValue`. Access this field on the types package’s `TypeAndValue` value.
  Type Type

  // Value recorded by `TypeAndValue`. Access this field on the types package’s `TypeAndValue` value.
  Value constant.Value

  // IsVoid reports whether the corresponding expression is a function call without results.
  func (v TypeAndValue) IsVoid() bool

  // IsType reports whether the corresponding expression specifies a type.
  func (v TypeAndValue) IsType() bool

  // IsBuiltin reports whether the corresponding expression denotes a (possibly parenthesized) built-in function.
  func (v TypeAndValue) IsBuiltin() bool

  // IsValue reports whether the corresponding expression is a value. Builtins are not considered values. Constant values have a non- nil Value.
  func (v TypeAndValue) IsValue() bool

  // IsNil reports whether the corresponding expression denotes the predeclared value nil.
  func (v TypeAndValue) IsNil() bool

  // Addressable reports whether the corresponding expression is addressable (https://golang.org/ref/spec#Address_operators).
  func (v TypeAndValue) Addressable() bool

  // Assignable reports whether the corresponding expression is assignable to (provided a value of the right type).
  func (v TypeAndValue) Assignable() bool

  // HasOk reports whether the corresponding expression may be used on the rhs of a comma-ok assignment.
  func (v TypeAndValue) HasOk() bool

// Instance reports the type arguments and instantiated type for type and function instantiations. For type instantiations, [Type] will be of dynamic type *[Named]. For function instantiations, [Type] will be of dynamic type *Signature.
type Instance struct{}

  // Type args recorded by `Instance`. Can be nil when the corresponding information is absent.
  TypeArgs *TypeList

  // Type recorded by `Instance`. Access this field on the types package’s `Instance` value.
  Type Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Instance) String() string

// An Initializer describes a package-level variable, or a list of variables in case of a multi-valued initialization expression, and the corresponding initialization expression.
type Initializer struct{}

  // var Lhs = Rhs
  Lhs []*Var

  // Rhs recorded by `Initializer`. Access this field on the types package’s `Initializer` value.
  Rhs ast.Expr

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Initializer) String() string

// AssertableTo reports whether a value of type V can be asserted to have type T.
func AssertableTo(V *Interface, T Type) bool

// AssignableTo reports whether a value of type V is assignable to a variable of type T.
func AssignableTo(V, T Type) bool

// ConvertibleTo reports whether a value of type V is convertible to a value of type T.
func ConvertibleTo(V, T Type) bool

// Implements reports whether type V implements interface T.
func Implements(V Type, T *Interface) bool

// Satisfies reports whether type V satisfies the constraint T.
func Satisfies(V Type, T *Interface) bool

// Identical reports whether x and y are identical types. Receivers of [Signature] types are ignored.
func Identical(x, y Type) bool

// IdenticalIgnoreTags reports whether x and y are identical types if tags are ignored. Receivers of [Signature] types are ignored.
func IdenticalIgnoreTags(x, y Type) bool

// An Array represents an array type.
type Array struct{}

  // Len returns the length of array a. A negative result indicates an unknown length.
  func (v Array) Len() int64

  // Elem returns element type of array a.
  func (v Array) Elem() Type

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Array) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Array) String() string

// NewArray returns a new array type for the given element type and length. A negative length indicates an unknown length.
func NewArray(elem Type, len int64) *Array

// BasicKind describes the kind of basic type.
type BasicKind struct{}

// type is invalid
const Invalid BasicKind

// predeclared types
const Bool BasicKind

// Value `2` of type `BasicKind`. Compare against `types.Int`.
const Int BasicKind

// Value `3` of type `BasicKind`. Compare against `types.Int8`.
const Int8 BasicKind

// Value `4` of type `BasicKind`. Compare against `types.Int16`.
const Int16 BasicKind

// Value `5` of type `BasicKind`. Compare against `types.Int32`.
const Int32 BasicKind

// Value `6` of type `BasicKind`. Compare against `types.Int64`.
const Int64 BasicKind

// Value `7` of type `BasicKind`. Compare against `types.Uint`.
const Uint BasicKind

// Value `8` of type `BasicKind`. Compare against `types.Uint8`.
const Uint8 BasicKind

// Value `9` of type `BasicKind`. Compare against `types.Uint16`.
const Uint16 BasicKind

// Value `10` of type `BasicKind`. Compare against `types.Uint32`.
const Uint32 BasicKind

// Value `11` of type `BasicKind`. Compare against `types.Uint64`.
const Uint64 BasicKind

// Value `12` of type `BasicKind`. Compare against `types.Uintptr`.
const Uintptr BasicKind

// Value `13` of type `BasicKind`. Compare against `types.Float32`.
const Float32 BasicKind

// Value `14` of type `BasicKind`. Compare against `types.Float64`.
const Float64 BasicKind

// Value `15` of type `BasicKind`. Compare against `types.Complex64`.
const Complex64 BasicKind

// Value `16` of type `BasicKind`. Compare against `types.Complex128`.
const Complex128 BasicKind

// Value `17` of type `BasicKind`. Compare against `types.String`.
const String BasicKind

// Value `18` of type `BasicKind`. Compare against `types.UnsafePointer`.
const UnsafePointer BasicKind

// types for untyped values
const UntypedBool BasicKind

// Value `20` of type `BasicKind`. Compare against `types.UntypedInt`.
const UntypedInt BasicKind

// Value `21` of type `BasicKind`. Compare against `types.UntypedRune`.
const UntypedRune BasicKind

// Value `22` of type `BasicKind`. Compare against `types.UntypedFloat`.
const UntypedFloat BasicKind

// Value `23` of type `BasicKind`. Compare against `types.UntypedComplex`.
const UntypedComplex BasicKind

// Value `24` of type `BasicKind`. Compare against `types.UntypedString`.
const UntypedString BasicKind

// Value `25` of type `BasicKind`. Compare against `types.UntypedNil`.
const UntypedNil BasicKind

// aliases
const Byte

// Rune identifier in `go/types`. Refer to it as `types.Rune` in comparisons.
const Rune

// BasicInfo is a set of flags describing properties of a basic type.
type BasicInfo struct{}

// Properties of basic types.
const IsBoolean BasicInfo

// Properties of basic types.
const IsInteger BasicInfo

// Properties of basic types.
const IsUnsigned BasicInfo

// Properties of basic types.
const IsFloat BasicInfo

// Properties of basic types.
const IsComplex BasicInfo

// Properties of basic types.
const IsString BasicInfo

// Properties of basic types.
const IsUntyped BasicInfo

// Properties of basic types.
const IsOrdered

// Properties of basic types.
const IsNumeric

// Properties of basic types.
const IsConstType

// A Basic represents a basic type.
type Basic struct{}

  // Kind returns the kind of basic type b.
  func (v Basic) Kind() BasicKind

  // Info returns information about properties of basic type b.
  func (v Basic) Info() BasicInfo

  // Name returns the name of basic type b.
  func (v Basic) Name() string

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Basic) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Basic) String() string

// A Chan represents a channel type.
type Chan struct{}

  // Dir returns the direction of channel c.
  func (v Chan) Dir() ChanDir

  // Elem returns the element type of channel c.
  func (v Chan) Elem() Type

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Chan) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Chan) String() string

// A ChanDir value indicates a channel direction.
type ChanDir struct{}

// The direction of a channel is indicated by one of these constants.
const SendRecv ChanDir

// The direction of a channel is indicated by one of these constants.
const SendOnly ChanDir

// The direction of a channel is indicated by one of these constants.
const RecvOnly ChanDir

// NewChan returns a new channel type for the given direction and element type.
func NewChan(dir ChanDir, elem Type) *Chan

// A Checker maintains the state of the type checker. It must be created with [NewChecker].
type Checker struct{}

  // Embedded field `*Info`. Access it with `v.Info` to select this component explicitly.
  Info *Info

  // Files checks the provided files as part of the checker's package.
  func (v Checker) Files(files []*ast.File) (err error)

// NewChecker returns a new [Checker] instance for a given package. [Package] files may be added incrementally via checker.Files.
func NewChecker(conf *Config, fset *token.FileSet, pkg *Package, info *Info) *Checker

// A Context is an opaque type checking context. It may be used to share identical type instances across type-checked packages or calls to Instantiate. Contexts are safe for concurrent use.
type Context struct{}

// NewContext creates a new Context.
func NewContext() *Context

// Eval returns the type and, if constant, the value for the expression expr, evaluated at position pos of package pkg, which must have been derived from type-checking an AST with complete position information relative to the provided file set.
func Eval(fset *token.FileSet, pkg *Package, pos token.Pos, expr string) (_ TypeAndValue, err error)

// CheckExpr type checks the expression expr as if it had appeared at position pos of package pkg. [Type] information about the expression is recorded in info. The expression may be an identifier denoting an uninstantiated generic function or type.
func CheckExpr(fset *token.FileSet, pkg *Package, pos token.Pos, expr ast.Expr, info *Info) (err error)

// ExprString returns the (possibly shortened) string representation for x. Shortened representations are suitable for user interfaces but may not necessarily follow Go syntax.
func ExprString(x ast.Expr) string

// WriteExpr writes the (possibly shortened) string representation for x to buf. Shortened representations are suitable for user interfaces but may not necessarily follow Go syntax.
func WriteExpr(buf *bytes.Buffer, x ast.Expr)

// Hasher defines a hash function and equivalence relation for [Types] that is consistent with [Identical]. Hashers are stateless.
type Hasher struct{}

  // Hash for `Hasher`. See [the package reference](https://pkg.go.dev/go/types#Hasher.Hash).
  func (v Hasher) Hash(h *maphash.Hash, t Type)

  // Returns `Identical(x, y)`.
  func (v Hasher) Equal(x, y Type) bool

// HasherIgnoreTags is a variant of [Hasher] that is consistent with [IdenticalIgnoreTags].
type HasherIgnoreTags struct{}

  // Hash for `HasherIgnoreTags`. See [the package reference](https://pkg.go.dev/go/types#HasherIgnoreTags.Hash).
  func (v HasherIgnoreTags) Hash(h *maphash.Hash, t Type)

  // Returns `IdenticalIgnoreTags(x, y)`.
  func (v HasherIgnoreTags) Equal(x, y Type) bool

// Instantiate instantiates the type orig with the given type arguments targs. orig must be a generic *Alias, *Named, or *Signature type. If there is no error, the resulting Type is an instantiated type of the same kind (*Alias, *Named or *Signature, respectively).
func Instantiate(ctxt *Context, orig Type, targs []Type, validate bool) (Type, error)

// An Interface represents an interface type.
type Interface struct{}

  // MarkImplicit marks the interface t as implicit, meaning this interface corresponds to a constraint literal such as ~T or A|B without explicit interface embedding. MarkImplicit should be called before any concurrent use of implicit interfaces.
  func (v Interface) MarkImplicit()

  // NumExplicitMethods returns the number of explicitly declared methods of interface t.
  func (v Interface) NumExplicitMethods() int

  // ExplicitMethod returns the i'th explicitly declared method of interface t for 0 <= i < t.NumExplicitMethods(). The methods are ordered by their unique [Id].
  func (v Interface) ExplicitMethod(i int) *Func

  // NumEmbeddeds returns the number of embedded types in interface t.
  func (v Interface) NumEmbeddeds() int

  // Embedded returns the i'th embedded defined (*[Named]) type of interface t for 0 <= i < t.NumEmbeddeds(). The result is nil if the i'th embedded type is not a defined type.
  func (v Interface) Embedded(i int) *Named

  // EmbeddedType returns the i'th embedded type of interface t for 0 <= i < t.NumEmbeddeds().
  func (v Interface) EmbeddedType(i int) Type

  // NumMethods returns the total number of methods of interface t.
  func (v Interface) NumMethods() int

  // Method returns the i'th method of interface t for 0 <= i < t.NumMethods(). The methods are ordered by their unique Id.
  func (v Interface) Method(i int) *Func

  // Empty reports whether t is the empty interface.
  func (v Interface) Empty() bool

  // IsComparable reports whether each type in interface t's type set is comparable.
  func (v Interface) IsComparable() bool

  // IsMethodSet reports whether the interface t is fully described by its method set.
  func (v Interface) IsMethodSet() bool

  // IsImplicit reports whether the interface t is a wrapper for a type set literal.
  func (v Interface) IsImplicit() bool

  // Complete computes the interface's type set. It must be called by users of [NewInterfaceType] and [NewInterface] after the interface's embedded types are fully defined and before using the interface type in any way other than to form other types. The interface must not contain duplicate methods or a panic occurs. Complete returns the receiver.
  func (v Interface) Complete() *Interface

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Interface) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Interface) String() string

  // Methods returns a go1.23 iterator over all the methods of an interface, ordered by Id.
  func (v Interface) Methods() iter.Seq[*Func]

  // ExplicitMethods returns a go1.23 iterator over the explicit methods of an interface, ordered by Id.
  func (v Interface) ExplicitMethods() iter.Seq[*Func]

  // EmbeddedTypes returns a go1.23 iterator over the types embedded within an interface.
  func (v Interface) EmbeddedTypes() iter.Seq[Type]

// NewInterface returns a new interface for the given methods and embedded types. NewInterface takes ownership of the provided methods and may modify their types by setting missing receivers.
func NewInterface(methods []*Func, embeddeds []*Named) *Interface

// NewInterfaceType returns a new interface for the given methods and embedded types. NewInterfaceType takes ownership of the provided methods and may modify their types by setting missing receivers.
func NewInterfaceType(methods []*Func, embeddeds []Type) *Interface

// A Named represents a named (defined) type.
type Named struct{}

  // Methods returns a go1.23 iterator over the declared methods of a named type.
  func (v Named) Methods() iter.Seq[*Func]

  // Obj returns the type name for the declaration defining the named type t. For instantiated types, this is same as the type name of the origin type.
  func (v Named) Obj() *TypeName

  // Origin returns the generic type from which the named type t is instantiated. If t is not an instantiated type, the result is t.
  func (v Named) Origin() *Named

  // TypeParams returns the type parameters of the named type t, or nil. The result is non-nil for an (originally) generic type even if it is instantiated.
  func (v Named) TypeParams() *TypeParamList

  // SetTypeParams sets the type parameters of the named type t. t must not have type arguments.
  func (v Named) SetTypeParams(tparams []*TypeParam)

  // TypeArgs returns the type arguments used to instantiate the named type t.
  func (v Named) TypeArgs() *TypeList

  // NumMethods returns the number of explicit methods defined for t.
  func (v Named) NumMethods() int

  // Method returns the i'th method of named type t for 0 <= i < t.NumMethods().
  func (v Named) Method(i int) *Func

  // SetUnderlying sets the underlying type and marks t as complete. t must not have type arguments.
  func (v Named) SetUnderlying(u Type)

  // AddMethod adds method m unless it is already in the method list. The method must be in the same package as t, and t must not have type arguments.
  func (v Named) AddMethod(m *Func)

  // Underlying returns the [underlying type] of the named type t, resolving all forwarding declarations. Underlying types are never Named, TypeParam, or Alias types.
  func (v Named) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Named) String() string

// A Scope maintains a set of objects and links to its containing (parent) and contained (children) scopes. Objects may be inserted and looked up by name. The zero value for Scope is a ready-to-use empty scope.
type Scope struct{}

  // Children returns a go1.23 iterator over the child scopes nested within scope s.
  func (v Scope) Children() iter.Seq[*Scope]

  // Parent returns the scope's containing (parent) scope.
  func (v Scope) Parent() *Scope

  // Len returns the number of scope elements.
  func (v Scope) Len() int

  // Names returns the scope's element names in sorted order.
  func (v Scope) Names() []string

  // NumChildren returns the number of scopes nested in s.
  func (v Scope) NumChildren() int

  // Child returns the i'th child scope for 0 <= i < NumChildren().
  func (v Scope) Child(i int) *Scope

  // Lookup returns the object in scope s with the given name if such an object exists; otherwise the result is nil.
  func (v Scope) Lookup(name string) Object

  // Insert attempts to insert an object obj into scope s. If s already contains an alternative object alt with the same name, Insert leaves s unchanged and returns alt. Otherwise it inserts obj, sets the object's parent scope if not already set, and returns nil.
  func (v Scope) Insert(obj Object) Object

  // WriteTo writes a string representation of the scope to w, with the scope elements sorted by name. The level of indentation is controlled by n >= 0, with n == 0 for no indentation. If recurse is set, it also writes nested (children) scopes.
  func (v Scope) WriteTo(w io.Writer, n int, recurse bool)

  // String returns a string representation of the scope, for debugging.
  func (v Scope) String() string

  // LookupParent follows the parent chain of scopes starting with s until it finds a scope where Lookup(name) returns a non-nil object, and then returns that scope and object. If a valid position pos is provided, only objects that were declared at or before pos are considered. If no such scope and object exists, the result is (nil, nil). The results are guaranteed to be valid only if the type-checked AST has complete position information.
  func (v Scope) LookupParent(name string, pos token.Pos) (*Scope, Object)

  // Pos and End describe the scope's source code extent [pos, end). The results are guaranteed to be valid only if the type-checked AST has complete position information. The extent is undefined for Universe and package scopes.
  func (v Scope) Pos() token.Pos

  // Return the upper boundary of the source scope.
  func (v Scope) End() token.Pos

  // Contains reports whether pos is within the scope's extent. The result is guaranteed to be valid only if the type-checked AST has complete position information.
  func (v Scope) Contains(pos token.Pos) bool

  // Innermost returns the innermost (child) scope containing pos. If pos is not within any scope, the result is nil. The result is also nil for the Universe scope. The result is guaranteed to be valid only if the type-checked AST has complete position information.
  func (v Scope) Innermost(pos token.Pos) *Scope

// A Struct represents a struct type.
type Struct struct{}

  // Fields returns a go1.23 iterator over the fields of a struct type.
  func (v Struct) Fields() iter.Seq[*Var]

  // NumFields returns the number of fields in the struct (including blank and embedded fields).
  func (v Struct) NumFields() int

  // Field returns the i'th field for 0 <= i < NumFields().
  func (v Struct) Field(i int) *Var

  // Tag returns the i'th field tag for 0 <= i < NumFields().
  func (v Struct) Tag(i int) string

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Struct) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Struct) String() string

// A Tuple represents an ordered list of variables; a nil *Tuple is a valid (empty) tuple. Tuples are used as components of signatures and to represent the type of multiple assignments; they are not first class types of Go.
type Tuple struct{}

  // Variables returns a go1.23 iterator over the variables of a tuple type.
  func (v Tuple) Variables() iter.Seq[*Var]

  // Len returns the number variables of tuple t.
  func (v Tuple) Len() int

  // At returns the i'th variable of tuple t.
  func (v Tuple) At(i int) *Var

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Tuple) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Tuple) String() string

// A MethodSet is an ordered set of concrete or abstract (interface) methods; a method is a [MethodVal] selection, and they are ordered by ascending m.Obj().Id(). The zero value for a MethodSet is a ready-to-use empty method set.
type MethodSet struct{}

  // Methods returns a go1.23 iterator over the methods of a method set.
  func (v MethodSet) Methods() iter.Seq[*Selection]

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v MethodSet) String() string

  // Len returns the number of methods in s.
  func (v MethodSet) Len() int

  // At returns the i'th method in s for 0 <= i < s.Len().
  func (v MethodSet) At(i int) *Selection

  // Lookup returns the method with matching package and name, or nil if not found.
  func (v MethodSet) Lookup(pkg *Package, name string) *Selection

// A Union represents a union of terms embedded in an interface.
type Union struct{}

  // Terms returns a go1.23 iterator over the terms of a union.
  func (v Union) Terms() iter.Seq[*Term]

  // Returns `len(u.terms)`.
  func (v Union) Len() int

  // Returns `u.terms[i]`.
  func (v Union) Term(i int) *Term

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Union) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Union) String() string

// TypeParamList holds a list of type parameters.
type TypeParamList struct{}

  // TypeParams returns a go1.23 iterator over a list of type parameters.
  func (v TypeParamList) TypeParams() iter.Seq[*TypeParam]

  // Len returns the number of type parameters in the list. It is safe to call on a nil receiver.
  func (v TypeParamList) Len() int

  // At returns the i'th type parameter in the list.
  func (v TypeParamList) At(i int) *TypeParam

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TypeParamList) String() string

// TypeList holds a list of types.
type TypeList struct{}

  // Types returns a go1.23 iterator over the elements of a list of types.
  func (v TypeList) Types() iter.Seq[Type]

  // Len returns the number of types in the list. It is safe to call on a nil receiver.
  func (v TypeList) Len() int

  // At returns the i'th type in the list.
  func (v TypeList) At(i int) Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TypeList) String() string

// LookupSelection selects the field or method whose ID is Id(pkg, name), on a value of type T. If addressable is set, T is the type of an addressable variable (this matters only for method lookups). T must not be nil.
func LookupSelection(T Type, addressable bool, pkg *Package, name string) (Selection, bool)

// LookupFieldOrMethod looks up a field or method with given package and name in T and returns the corresponding *Var or *Func, an index sequence, and a bool indicating if there were any pointer indirections on the path to the field or method. If addressable is set, T is the type of an addressable variable (only matters for method lookups). T must not be nil.
func LookupFieldOrMethod(T Type, addressable bool, pkg *Package, name string) (obj Object, index []int, indirect bool)

// MissingMethod returns (nil, false) if V implements T, otherwise it returns a missing method required by T and whether it is missing or just has the wrong type: either a pointer receiver or wrong signature.
func MissingMethod(V Type, T *Interface, static bool) (method *Func, wrongType bool)

// A Map represents a map type.
type Map struct{}

  // Key returns the key type of map m.
  func (v Map) Key() Type

  // Elem returns the element type of map m.
  func (v Map) Elem() Type

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Map) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Map) String() string

// NewMap returns a new map for the given key and element types.
func NewMap(key, elem Type) *Map

// NewMethodSet returns the method set for the given type T. It always returns a non-nil method set, even if it is empty.
func NewMethodSet(T Type) *MethodSet

// NewNamed returns a new named type for the given type name, underlying type, and associated methods. If the given type name obj doesn't have a type yet, its type is set to the returned named type. The underlying type must not be a *Named.
func NewNamed(obj *TypeName, underlying Type, methods []*Func) *Named

// An Object is a named language entity. An Object may be a constant ([Const]), type name ([TypeName]), variable or struct field ([Var]), function or method ([Func]), imported package ([PkgName]), label ([Label]), built-in function ([Builtin]), or the predeclared identifier 'nil' ([Nil]).
type Object struct{}

  // scope in which this object is declared; nil for methods and struct fields
  func (v Object) Parent() *Scope

  // position of object identifier in declaration
  func (v Object) Pos() token.Pos

  // package to which this object belongs; nil for labels and objects in the Universe scope
  func (v Object) Pkg() *Package

  // package local object name
  func (v Object) Name() string

  // Type for `Object`. Returns `Type`.
  func (v Object) Type() Type

  // reports whether the name starts with a capital letter
  func (v Object) Exported() bool

  // object name if exported, qualified name if not exported (see func Id)
  func (v Object) Id() string

  // String returns a human-readable string of the object. Use [ObjectString] to control how package names are formatted in the string.
  func (v Object) String() string

// Id returns name if it is exported, otherwise it returns the name qualified with the package path.
func Id(pkg *Package, name string) string

// A PkgName represents an imported Go package. PkgNames don't have a type.
type PkgName struct{}

  // Imported returns the package that was imported. It is distinct from Pkg(), which is the package containing the import statement.
  func (v PkgName) Imported() *Package

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v PkgName) String() string

// NewPkgName returns a new PkgName object representing an imported package. The remaining arguments set the attributes found with all Objects.
func NewPkgName(pos token.Pos, pkg *Package, name string, imported *Package) *PkgName

// A Const represents a declared constant.
type Const struct{}

  // Val returns the constant's value.
  func (v Const) Val() constant.Value

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Const) String() string

// NewConst returns a new constant with value val. The remaining arguments set the attributes found with all Objects.
func NewConst(pos token.Pos, pkg *Package, name string, typ Type, val constant.Value) *Const

// A TypeName is an [Object] that represents a type with a name: a defined type ([Named]), an alias type ([Alias]), a type parameter ([TypeParam]), or a predeclared type such as int or error.
type TypeName struct{}

  // IsAlias reports whether obj is an alias name for a type.
  func (v TypeName) IsAlias() bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TypeName) String() string

// NewTypeName returns a new type name denoting the given typ. The remaining arguments set the attributes found with all Objects.
func NewTypeName(pos token.Pos, pkg *Package, name string, typ Type) *TypeName

// A Var represents a declared variable (including function parameters and results, and struct fields).
type Var struct{}

  // Kind reports what kind of variable v is.
  func (v Var) Kind() VarKind

  // SetKind sets the kind of the variable. It should be used only immediately after [NewVar] or [NewParam].
  func (v Var) SetKind(kind VarKind)

  // Anonymous reports whether the variable is an embedded field. Same as Embedded; only present for backward-compatibility.
  func (v Var) Anonymous() bool

  // Embedded reports whether the variable is an embedded field.
  func (v Var) Embedded() bool

  // IsField reports whether the variable is a struct field.
  func (v Var) IsField() bool

  // Origin returns the canonical Var for its receiver, i.e. the Var object recorded in Info.Defs.
  func (v Var) Origin() *Var

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Var) String() string

// A VarKind discriminates the various kinds of variables.
type VarKind struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v VarKind) String() string

// a package-level variable
const PackageVar VarKind

// a local variable
const LocalVar VarKind

// a method receiver variable
const RecvVar VarKind

// a function parameter variable
const ParamVar VarKind

// a function result variable
const ResultVar VarKind

// a struct field
const FieldVar VarKind

// NewVar returns a new variable. The arguments set the attributes found with all Objects.
func NewVar(pos token.Pos, pkg *Package, name string, typ Type) *Var

// NewParam returns a new variable representing a function parameter.
func NewParam(pos token.Pos, pkg *Package, name string, typ Type) *Var

// NewField returns a new variable representing a struct field. For embedded fields, the name is the unqualified type name under which the field is accessible.
func NewField(pos token.Pos, pkg *Package, name string, typ Type, embedded bool) *Var

// A Func represents a declared function, concrete method, or abstract (interface) method. Its Type() is always a *Signature. An abstract method may belong to many interfaces due to embedding.
type Func struct{}

  // Signature returns the signature (type) of the function or method.
  func (v Func) Signature() *Signature

  // FullName returns the package- or receiver-type-qualified name of function or method obj.
  func (v Func) FullName() string

  // Scope returns the scope of the function's body block. The result is nil for imported or instantiated functions and methods (but there is also no mechanism to get to an instantiated function).
  func (v Func) Scope() *Scope

  // Origin returns the canonical Func for its receiver, i.e. the Func object recorded in Info.Defs.
  func (v Func) Origin() *Func

  // Pkg returns the package to which the function belongs.
  func (v Func) Pkg() *Package

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Func) String() string

// NewFunc returns a new function with the given signature, representing the function's type.
func NewFunc(pos token.Pos, pkg *Package, name string, sig *Signature) *Func

// A Label represents a declared label. Labels don't have a type.
type Label struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Label) String() string

// NewLabel returns a new label.
func NewLabel(pos token.Pos, pkg *Package, name string) *Label

// A Builtin represents a built-in function. Builtins don't have a valid type.
type Builtin struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Builtin) String() string

// Nil represents the predeclared value nil.
type Nil struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Nil) String() string

// ObjectString returns the string form of obj. The Qualifier controls the printing of package-level objects, and may be nil.
func ObjectString(obj Object, qf Qualifier) string

// A Package describes a Go package.
type Package struct{}

  // Path returns the package path.
  func (v Package) Path() string

  // Name returns the package name.
  func (v Package) Name() string

  // SetName sets the package name.
  func (v Package) SetName(name string)

  // GoVersion returns the minimum Go version required by this package. If the minimum version is unknown, GoVersion returns the empty string. Individual source files may specify a different minimum Go version, as reported in the [go/ast.File.GoVersion] field.
  func (v Package) GoVersion() string

  // Scope returns the (complete or incomplete) package scope holding the objects declared at package level (TypeNames, Consts, Vars, and Funcs). For a nil pkg receiver, Scope returns the Universe scope.
  func (v Package) Scope() *Scope

  // A package is complete if its scope contains (at least) all exported objects; otherwise it is incomplete.
  func (v Package) Complete() bool

  // MarkComplete marks a package as complete.
  func (v Package) MarkComplete()

  // Imports returns the list of packages directly imported by pkg; the list is in source order.
  func (v Package) Imports() []*Package

  // SetImports sets the list of explicitly imported packages to list. It is the caller's responsibility to make sure list elements are unique.
  func (v Package) SetImports(list []*Package)

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Package) String() string

// NewPackage returns a new Package for the given package path and name. The package is not complete and contains no explicit imports.
func NewPackage(path, name string) *Package

// A Pointer represents a pointer type.
type Pointer struct{}

  // Elem returns the element type for the given pointer p.
  func (v Pointer) Elem() Type

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Pointer) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Pointer) String() string

// NewPointer returns a new pointer type for the given element (base) type.
func NewPointer(elem Type) *Pointer

// IsInterface reports whether t is an interface type.
func IsInterface(t Type) bool

// Comparable reports whether values of type T are comparable.
func Comparable(T Type) bool

// Default returns the default "typed" type for an "untyped" type; it returns the incoming type for all other types. The default type for untyped nil is untyped nil.
func Default(t Type) Type

// NewScope returns a new, empty scope contained in the given parent scope, if any. The comment is for debugging only.
func NewScope(parent *Scope, pos, end token.Pos, comment string) *Scope

// SelectionKind describes the kind of a selector expression x.f (excluding qualified identifiers).
type SelectionKind struct{}

// x.f is a struct field selector
const FieldVal SelectionKind

// x.f is a method selector
const MethodVal SelectionKind

// x.f is a method expression
const MethodExpr SelectionKind

// A Selection describes a selector expression x.f. For the declarations:
type Selection struct{}

  // Kind returns the selection kind.
  func (v Selection) Kind() SelectionKind

  // Recv returns the type of x in x.f.
  func (v Selection) Recv() Type

  // Obj returns the object denoted by x.f; a *Var for a field selection, and a *Func in all other cases.
  func (v Selection) Obj() Object

  // Type returns the type of x.f, which may be different from the type of f. See Selection for more information.
  func (v Selection) Type() Type

  // Index describes the path from x to f in x.f. The last index entry is the field or method index of the type declaring f; either:
  func (v Selection) Index() []int

  // Indirect reports whether any pointer indirection was required to get from x to f in x.f.
  func (v Selection) Indirect() bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Selection) String() string

// SelectionString returns the string form of s. The Qualifier controls the printing of package-level objects, and may be nil.
func SelectionString(s *Selection, qf Qualifier) string

// A Signature represents a (non-builtin) function or method type. The receiver is ignored when comparing signatures for identity.
type Signature struct{}

  // Recv returns the receiver of signature s (if a method), or nil if a function. It is ignored when comparing signatures for identity.
  func (v Signature) Recv() *Var

  // TypeParams returns the type parameters of signature s, or nil.
  func (v Signature) TypeParams() *TypeParamList

  // RecvTypeParams returns the receiver type parameters of signature s, or nil.
  func (v Signature) RecvTypeParams() *TypeParamList

  // Params returns the parameters of signature s, or nil. See [NewSignatureType] for details of variadic functions.
  func (v Signature) Params() *Tuple

  // Results returns the results of signature s, or nil.
  func (v Signature) Results() *Tuple

  // Variadic reports whether the signature s is variadic.
  func (v Signature) Variadic() bool

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Signature) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Signature) String() string

// NewSignature returns a new function type for the given receiver, parameters, and results, either of which may be nil. If variadic is set, the function is variadic, it must have at least one parameter, and the last parameter must be of unnamed slice type.
func NewSignature(recv *Var, params, results *Tuple, variadic bool) *Signature

// NewSignatureType creates a new function type for the given receiver, receiver type parameters, type parameters, parameters, and results.
func NewSignatureType(recv *Var, recvTypeParams, typeParams []*TypeParam, params, results *Tuple, variadic bool) *Signature

// Sizes defines the sizing functions for package unsafe.
type Sizes struct{}

  // Alignof returns the alignment of a variable of type T. Alignof must implement the alignment guarantees required by the spec. The result must be >= 1.
  func (v Sizes) Alignof(T Type) int64

  // Offsetsof returns the offsets of the given struct fields, in bytes. Offsetsof must implement the offset guarantees required by the spec. A negative entry in the result indicates that the struct is too large.
  func (v Sizes) Offsetsof(fields []*Var) []int64

  // Sizeof returns the size of a variable of type T. Sizeof must implement the size guarantees required by the spec. A negative result indicates that T is too large.
  func (v Sizes) Sizeof(T Type) int64

// StdSizes is a convenience type for creating commonly used Sizes. It makes the following simplifying assumptions:
type StdSizes struct{}

  // word size in bytes - must be >= 4 (32bits)
  WordSize int64

  // maximum alignment in bytes - must be >= 1
  MaxAlign int64

  // Alignof for `StdSizes`. Returns `(result int64)`.
  func (v StdSizes) Alignof(T Type) (result int64)

  // Offsetsof for `StdSizes`. Returns `[]int64`.
  func (v StdSizes) Offsetsof(fields []*Var) []int64

  // Sizeof for `StdSizes`. Returns `int64`.
  func (v StdSizes) Sizeof(T Type) int64

// SizesFor returns the Sizes used by a compiler for an architecture. The result is nil if a compiler/architecture pair is not known.
func SizesFor(compiler, arch string) Sizes

// A Slice represents a slice type.
type Slice struct{}

  // Elem returns the element type of slice s.
  func (v Slice) Elem() Type

  // Return the underlying type. Named types are followed to the type that determines their representation.
  func (v Slice) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Slice) String() string

// NewSlice returns a new slice type for the given element type.
func NewSlice(elem Type) *Slice

// NewStruct returns a new struct with the given fields and corresponding field tags. If a field with index i has a tag, tags[i] must be that tag, but len(tags) may be only as long as required to hold the tag with the largest index i. Consequently, if no field has a tag, tags may be nil.
func NewStruct(fields []*Var, tags []string) *Struct

// NewTuple returns a new tuple for the given variables.
func NewTuple(x ...*Var) *Tuple

// A Type represents a type of Go. All types implement the Type interface.
type Type struct{}

  // Underlying returns the underlying type of a type. Underlying types are never Named, TypeParam, or Alias types.
  func (v Type) Underlying() Type

  // String returns a string representation of a type.
  func (v Type) String() string

// A TypeParam represents the type of a type parameter in a generic declaration.
type TypeParam struct{}

  // Obj returns the type name for the type parameter t.
  func (v TypeParam) Obj() *TypeName

  // Index returns the index of the type param within its param list, or -1 if the type parameter has not yet been bound to a type.
  func (v TypeParam) Index() int

  // Constraint returns the type constraint specified for t.
  func (v TypeParam) Constraint() Type

  // SetConstraint sets the type constraint for t.
  func (v TypeParam) SetConstraint(bound Type)

  // Underlying returns the [underlying type] of the type parameter t, which is the underlying type of its constraint. This type is always an interface.
  func (v TypeParam) Underlying() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TypeParam) String() string

// NewTypeParam returns a new TypeParam. Type parameters may be set on a Named type by calling SetTypeParams. Setting a type parameter on more than one type will result in a panic.
func NewTypeParam(obj *TypeName, constraint Type) *TypeParam

// A Qualifier controls how named package-level objects are printed in calls to [TypeString], [ObjectString], and [SelectionString].
type Qualifier struct{}

// RelativeTo returns a [Qualifier] that fully qualifies members of all packages other than pkg.
func RelativeTo(pkg *Package) Qualifier

// TypeString returns the string representation of typ. The [Qualifier] controls the printing of package-level objects, and may be nil.
func TypeString(typ Type, qf Qualifier) string

// WriteType writes the string representation of typ to buf. The [Qualifier] controls the printing of package-level objects, and may be nil.
func WriteType(buf *bytes.Buffer, typ Type, qf Qualifier)

// WriteSignature writes the representation of the signature sig to buf, without a leading "func" keyword. The [Qualifier] controls the printing of package-level objects, and may be nil.
func WriteSignature(buf *bytes.Buffer, sig *Signature, qf Qualifier)

// NewUnion returns a new [Union] type with the given terms. It is an error to create an empty union; they are syntactically not possible.
func NewUnion(terms []*Term) *Union

// A Term represents a term in a [Union].
type Term struct{}

  // Returns `t.tilde`.
  func (v Term) Tilde() bool

  // Return the Go type represented by this term.
  func (v Term) Type() Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Term) String() string

// NewTerm returns a new union term.
func NewTerm(tilde bool, typ Type) *Term

// The Universe scope contains all predeclared objects of Go. It is the outermost scope of any chain of nested scopes.
var Universe *Scope

// The Unsafe package is the package returned by an importer for the import path "unsafe".
var Unsafe *Package

// Typ contains the predeclared *Basic types indexed by their corresponding BasicKind.
var Typ

// DefPredeclaredTestFuncs defines the assert and trace built-ins. These built-ins are intended for debugging and testing of this package only.
func DefPredeclaredTestFuncs()
