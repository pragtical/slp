import std/macros
## Use `import std/macros` for macros support. The module provides `toNimIdent`, `sameType`, `len` and `add`.
module macros
  ## Constructs an identifier from the string `s`.
  proc toNimIdent*(s: string): NimIdent

  ## Compares two Nim nodes' types. Return true if the types are the same, e.g. true when comparing alias with original type.
  proc sameType*(a, b: NimNode): bool

  ## Returns the number of children of `n`.
  proc len*(n: NimNode): int
  ## Adds the `child` to the `father` node. Returns the father node so that calls can be nested.
  proc add*(father, child: NimNode): NimNode
  ## Adds the `child` to the `father` node. Returns the father node so that calls can be nested.
  proc add*(father: NimNode, children: varargs[NimNode]): NimNode

  ## Deletes `n` children of `father` starting at index `idx`.
  proc del*(father: NimNode, idx = 0, n = 1)

  ## Returns the `kind` of the node `n`.
  proc kind*(n: NimNode): NimNodeKind

  ## Returns an integer value from any integer literal or enum field symbol.
  proc intVal*(n: NimNode): BiggestInt

  ## Returns a float from any floating point literal.
  proc floatVal*(n: NimNode): BiggestFloat
  ## Read the compiler symbol category of a bound syntax node.
  proc symKind*(symbol: NimNode): NimSymKind

  ## Returns the string value of an identifier, symbol, comment, or string literal.
  proc strVal*(n: NimNode): string
  ## Create a new ident node from a string.
  proc ident*(n: NimNode): NimIdent
  ## Retrieve the symbol attached to a bound identifier in a typed syntax tree.
  proc symbol*(n: NimNode): NimSym
  ## Returns a copy of the declaration of a symbol or `nil`.
  proc getImpl*(s: NimSym): NimNode

  ## Accepts a node of kind `nnkSym` and returns its owner's symbol. The meaning of 'owner' depends on `sym`'s `NimSymKind` and declaration context. For top level declarations this is an `nskModule` symbol, for proc local variables an `nskProc` symbol, for enum/object fields an `nskType` symbol, etc. For symbols without an owner, `nil` is returned.
  proc owner*(sym: NimNode): NimNode

  ## Checks if a proc symbol is an instance of the generic proc symbol. Useful to check proc symbols against generic symbols returned by `bindSym`.
  proc isInstantiationOf*(instanceProcSym, genProcSym: NimNode): bool

  ## With 'getType' you can access the node's `type`:idx:. A Nim type is mapped to a Nim AST too, so it's slightly confusing but it means the same API can be used to traverse types. Recursive types are flattened for you so there is no danger of infinite recursions during traversal. To resolve recursive types, you have to call 'getType' again. To see what kind of type it is, call `typeKind` on getType's result.
  proc getType*(n: NimNode): NimNode

  ## Version of `getType` which takes a `typedesc`.
  proc getType*(n: typedesc): NimNode

  ## Returns the type kind of the node 'n' that should represent a type, that means the node should have been obtained via `getType`.
  proc typeKind*(n: NimNode): NimTypeKind

  ## Returns the `type`:idx: of a node in a form matching the way the type instance was declared in the code.
  proc getTypeInst*(n: NimNode): NimNode

  ## Version of `getTypeInst` which takes a `typedesc`.
  proc getTypeInst*(n: typedesc): NimNode

  ## Returns the `type`:idx: of a node in a form matching the implementation of the type. Any intermediate aliases are expanded to arrive at the final type implementation. You can instead use `getImpl` on a symbol if you want to find the intermediate aliases.
  proc getTypeImpl*(n: NimNode): NimNode

  ## Returns a stable identifier derived from the signature of a symbol. The signature combines many factors such as the type of the symbol, the owning module of the symbol and others. The same identifier is used in the back-end to produce the mangled symbol name.
  proc signatureHash*(n: NimNode): string

  ## Returns a stable digest for symbols derived not only from type signature and owning module, but also implementation body. All procs/variables used in the implementation of this symbol are hashed recursively as well, including magics from system module.
  proc symBodyHash*(s: NimNode): string

  ## Version of `getTypeImpl` which takes a `typedesc`.
  proc getTypeImpl*(n: typedesc): NimNode

  ## Creates a new AST node by copying the node `n`. Note that unlike `copyNimTree`, child nodes of `n` are not copied.
  proc copyNimNode*(n: NimNode): NimNode

  ## Creates a new AST node by recursively copying the node `n`. Note that unlike `copyNimNode`, this copies `n`, the children of `n`, etc.
  proc copyNimTree*(n: NimNode): NimNode

  ## Writes an error message at compile time. The optional `n: NimNode` parameter is used as the source for file and line number information in the compilation error message.
  proc error*(msg: string, n: NimNode = nil)

  ## Writes a warning message at compile time.
  proc warning*(msg: string, n: NimNode = nil)

  ## Writes a hint message at compile time.
  proc hint*(msg: string, n: NimNode = nil)

  ## Creates a string literal node from `s`.
  proc newStrLitNode*(s: string): NimNode

  ## Creates a comment statement node.
  proc newCommentStmtNode*(s: string): NimNode

  ## Creates an int literal node from `i`.
  proc newIntLitNode*(i: BiggestInt): NimNode

  ## Creates a float literal node from `f`.
  proc newFloatLitNode*(f: BiggestFloat): NimNode

  ## Creates an identifier node from `i`.
  proc newIdentNode*(i: NimIdent): NimNode

  ## Creates an identifier node from `i`. It is simply an alias for `ident(string)`. Use that, it's shorter.
  proc newIdentNode*(i: string): NimNode

  ## Create a new ident node from a string.
  proc ident*(name: string): NimNode
  ## Creates a node that binds `ident` to a symbol node. The bound symbol may be an overloaded symbol. if `ident` is a NimNode, it must have `nnkIdent` kind. If `rule == brClosed` either an `nnkClosedSymChoice` tree is returned or `nnkSym` if the symbol is not ambiguous. If `rule == brOpen` either an `nnkOpenSymChoice` tree is returned or `nnkSym` if the symbol is not ambiguous.
  proc bindSym*(ident: string | NimNode, rule: BindSymRule = brClosed): NimNode
  ## Generates a fresh symbol that is guaranteed to be unique. The symbol needs to occur in a declaration context.
  proc genSym*(kind: NimSymKind = nskLet; ident = ""): NimNode
  ## Returns the AST of the invocation expression that invoked this macro.
  proc callsite*(): NimNode

  ## Converts the AST `n` to the concrete Nim code and wraps that in a string literal node.
  proc toStrLit*(n: NimNode): NimNode

  ## Copy lineinfo from `info`.
  proc copyLineInfo*(arg: NimNode, info: NimNode)

  ## Sets the line info on the NimNode. The file needs to exists, but can be a relative path. If you want to attach line info to a block using `quote` you'll need to add the line information after the quote block.
  proc setLineInfo*(arg: NimNode, file: string, line: int, column: int)

  ## See `setLineInfo proc<#setLineInfo,NimNode,string,int,int>`_
  proc setLineInfo*(arg: NimNode, lineInfo: LineInfo)

  ## Returns `LineInfo` of `n`, using absolute path for `filename`.
  proc lineInfoObj*(n: NimNode): LineInfo

  ## Return line info in the form `filepath(line, column)`.
  proc lineInfo*(arg: NimNode): string

  ## Some builtins set an error flag. This is then turned into a proper exception. **Note**: Ordinary application code should not call this.
  proc internalErrorFlag*(): string

  ## Compiles the passed string to its AST representation. Expects a single expression. Raises `ValueError` for parsing errors. A filename can be given for more informative errors.
  proc parseExpr*(s: string; filename: string = ""): NimNode

  ## Compiles the passed string to its AST representation. Expects one or more statements. Raises `ValueError` for parsing errors. A filename can be given for more informative errors.
  proc parseStmt*(s: string; filename: string = ""): NimNode

  ## Obtains the AST nodes returned from a macro or template invocation. See also `genasts.genAst`. Example: ```nim macro FooMacro() = var ast = getAst(BarTemplate())
  proc getAst*(macroOrTemplate: untyped): NimNode

  ## Quasi-quoting operator. Accepts an expression or a block and returns the AST that represents it. Within the quoted AST, you are able to interpolate NimNode expressions from the surrounding scope. If no operator is given, quoting is done using backticks. Otherwise, the given operator must be used as a prefix operator for any interpolated expression. The original meaning of the interpolation
  proc quote*(bl: typed, op = "``"): NimNode

  ## Checks that `n` is of kind `k`. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check the AST that is passed to them.
  proc expectKind*(n: NimNode, k: NimNodeKind)

  ## Checks that `n` has at least `min` children. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check its number of arguments.
  proc expectMinLen*(n: NimNode, min: int)

  ## Checks that `n` has exactly `len` children. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check its number of arguments.
  proc expectLen*(n: NimNode, len: int)

  ## Checks that `n` has a number of children in the range `min..max`. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check its number of arguments.
  proc expectLen*(n: NimNode, min, max: int)

  ## Produces a new call node. `theProc` is the proc that is called with the arguments `args[0..]`.
  proc newCall*(theProc: NimNode, args: varargs[NimNode]): NimNode
  ## Produces a new call node. `theProc` is the proc that is called with the arguments `args[0..]`.
  proc newCall*(theProc: NimIdent, args: varargs[NimNode]): NimNode

  ## Produces a new character literal node.
  proc newLit*(c: char): NimNode

  ## Produces a new integer literal node.
  proc newLit*(i: int): NimNode

  ## Produces a new integer literal node.
  proc newLit*(i: int8): NimNode

  ## Produces a new integer literal node.
  proc newLit*(i: int16): NimNode

  ## Produces a new integer literal node.
  proc newLit*(i: int32): NimNode

  ## Produces a new integer literal node.
  proc newLit*(i: int64): NimNode

  ## Produces a new unsigned integer literal node.
  proc newLit*(i: uint): NimNode

  ## Produces a new unsigned integer literal node.
  proc newLit*(i: uint8): NimNode

  ## Produces a new unsigned integer literal node.
  proc newLit*(i: uint16): NimNode

  ## Produces a new unsigned integer literal node.
  proc newLit*(i: uint32): NimNode

  ## Produces a new unsigned integer literal node.
  proc newLit*(i: uint64): NimNode

  ## Produces a new boolean literal node.
  proc newLit*(b: bool): NimNode

  ## Produces a new string literal node.
  proc newLit*(s: string): NimNode

  ## Produces a new float literal node.
  proc newLit*(f: float32): NimNode

  ## Produces a new float literal node.
  proc newLit*(f: float64): NimNode
  ## Produces a new character literal node.
  proc newLit*(arg: enum): NimNode
  ## Produces a new character literal node.
  proc newLit*(arg: array[N,T]): NimNode
  ## Produces a new character literal node.
  proc newLit*(s: set[T]): NimNode
  ## Produces a new character literal node.
  proc newLit*(arg: object): NimNode

  ## produces a new ref type literal node.
  proc newLit*(arg: ref object): NimNode
  ## Produces a new character literal node.
  proc newLit*(arg: array[N,T]): NimNode
  ## Produces a new character literal node.
  proc newLit*(arg: seq[T]): NimNode
  ## Produces a new character literal node.
  proc newLit*(s: set[T]): NimNode

  ## use -d:nimHasWorkaround14720 to restore behavior prior to PR, forcing a named tuple even when `arg` is unnamed.
  proc newLit*(arg: T): NimNode

  ## Nests the list `pack` into a tree of call expressions: `[a, b, c]` is transformed into `op(a, op(c, d))`. This is also known as fold expression.
  proc nestList*(op: NimNode; pack: NimNode): NimNode

  ## Nests the list `pack` into a tree of call expressions: `[a, b, c]` is transformed into `op(a, op(c, d))`. This is also known as fold expression.
  proc nestList*(op: NimNode; pack: NimNode; init: NimNode): NimNode

  ## Style insensitive comparison.
  proc eqIdent*(a: string; b: string): bool

  ## Style insensitive comparison.  `a` can be an identifier or a symbol. `a` may be wrapped in an export marker (`nnkPostfix`) or quoted with backticks (`nnkAccQuoted`), these nodes will be unwrapped.
  proc eqIdent*(a: NimNode; b: string): bool

  ## Style insensitive comparison.  `b` can be an identifier or a symbol. `b` may be wrapped in an export marker (`nnkPostfix`) or quoted with backticks (`nnkAccQuoted`), these nodes will be unwrapped.
  proc eqIdent*(a: string; b: NimNode): bool

  ## Style insensitive comparison.  `a` and `b` can be an identifier or a symbol. Both may be wrapped in an export marker (`nnkPostfix`) or quoted with backticks (`nnkAccQuoted`), these nodes will be unwrapped.
  proc eqIdent*(a: NimNode; b: NimNode): bool

  ## Convert the AST `n` to a human-readable tree-like string.
  proc treeRepr*(n: NimNode): string

  ## Convert the AST `n` to a human-readable lisp-like string.
  proc lispRepr*(n: NimNode; indented = false): string

  ## Convert the AST `n` to the code required to generate that AST.
  proc astGenRepr*(n: NimNode): string

  ## Accepts a block of nim code and prints the parsed abstract syntax tree using the `treeRepr` proc. Printing is done *at compile time*.
  macro dumpTree*(s: untyped): untyped

  ## Accepts a block of nim code and prints the parsed abstract syntax tree using the `lispRepr` proc. Printing is done *at compile time*.
  macro dumpLisp*(s: untyped): untyped

  ## Accepts a block of nim code and prints the parsed abstract syntax tree using the `astGenRepr` proc. Printing is done *at compile time*.
  macro dumpAstGen*(s: untyped): untyped

  ## Create a new empty node.
  proc newEmptyNode*(): NimNode

  ## Create a new statement list.
  proc newStmtList*(stmts: varargs[NimNode]): NimNode

  ## Create a new parentheses-enclosed expression.
  proc newPar*(exprs: NimNode): NimNode
  ## Create a new parentheses-enclosed expression.
  proc newPar*(exprs: varargs[NimNode]): NimNode

  ## Create a new block statement with label.
  proc newBlockStmt*(label, body: NimNode): NimNode

  ## Create a new block: stmt.
  proc newBlockStmt*(body: NimNode): NimNode

  ## Create a new var stmt.
  proc newVarStmt*(name, value: NimNode): NimNode

  ## Create a new let stmt.
  proc newLetStmt*(name, value: NimNode): NimNode

  ## Create a new const stmt.
  proc newConstStmt*(name, value: NimNode): NimNode
  ## Construct an assignment node from its left and right operands for use in generated code.
  proc newAssignment*(lhs, rhs: NimNode): NimNode

  ## Create new dot expression. a.dot(b) -> `a.b`
  proc newDotExpr*(a, b: NimNode): NimNode

  ## Create new colon expression. newColonExpr(a, b) -> `a: b`
  proc newColonExpr*(a, b: NimNode): NimNode

  ## New nil literal shortcut.
  proc newNilLit*(): NimNode

  ## Return the last item in nodes children. Same as `node[^1]`.
  proc last*(node: NimNode): NimNode

  ## Checks that `n` is of kind `k`. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check the AST that is passed to them.
  proc expectKind*(n: NimNode; k: set[NimNodeKind])

  ## Constructor for `if` statements. ```nim newIfStmt( (Ident, StmtList), ... )
  proc newIfStmt*(branches: varargs[tuple[cond, body: NimNode]]): NimNode

  ## Copy all children from `src` to `dest`.
  proc copyChildrenTo*(src, dest: NimNode)
  ## Access the corresponding part of a routine declaration in a macro’s syntax tree.
  proc name*(someProc: NimNode): NimNode
  ## Access the corresponding part of a routine declaration in a macro’s syntax tree.
  proc params*(someProc: NimNode): NimNode

  ## Get the pragma of a proc type. These will be expanded.
  proc pragma*(someProc: NimNode): NimNode

  ## Adds pragma to routine definition.
  proc addPragma*(someProc, pragma: NimNode)
  ## Access the corresponding part of a routine declaration in a macro’s syntax tree.
  proc body*(someProc: NimNode): NimNode

  ## Pull an identifier from prefix/postfix expressions.
  proc basename*(a: NimNode): NimNode

  ## Iterates over the children of the NimNode `n`.
  iterator items*(n: NimNode): NimNode

  ## Iterates over the children of the NimNode `n` and its indices.
  iterator pairs*(n: NimNode): (int, NimNode)

  ## Iterates over the children of the NimNode `n`.
  iterator children*(n: NimNode): NimNode

  ## Find the first child node matching condition (or nil). ```nim var res = findChild(n, it.kind == nnkPostfix and it.basename.ident == ident"foo") ```
  template findChild*(n: NimNode; cond: untyped): NimNode

  ## Insert node `b` into node `a` at `pos`.
  proc insert*(a: NimNode; pos: int; b: NimNode)
  ## Build a syntax node applying the operator to its operand in the selected position.
  proc postfix*(node: NimNode; op: string): NimNode
  ## Build a syntax node applying the operator to its operand in the selected position.
  proc prefix*(node: NimNode; op: string): NimNode
  ## Extract the operator and operand nodes from the corresponding expression syntax.
  proc unpackPostfix*(node: NimNode): tuple[node: NimNode; op: string]
  ## Extract the operator and operand nodes from the corresponding expression syntax.
  proc unpackPrefix*(node: NimNode): tuple[node: NimNode; op: string]
  ## Extract the operator and operand nodes from the corresponding expression syntax.
  proc unpackInfix*(node: NimNode): tuple[left: NimNode; op: string; right: NimNode]

  ## An alias for `copyNimTree<#copyNimTree,NimNode>`_.
  proc copy*(node: NimNode): NimNode

  ## Check that `eqIdent(n,name)` holds true. If this is not the case, compilation aborts with an error message. This is useful for writing macros that check the AST that is passed to them.
  proc expectIdent*(n: NimNode, name: string)

  ## Search `nnkFormalParams` for an argument.
  proc hasArgOfName*(params: NimNode; name: string): bool

  ## Add `ident` to `dest` if it is not present. This is intended for use with pragmas.
  proc addIdentIfAbsent*(dest: NimNode, ident: string)
  ## Read the Boolean value represented by a literal syntax node.
  proc boolVal*(n: NimNode): bool

  ## Returns the id of `n`, when the compiler has been compiled with the flag `-d:useNodeids`, otherwise returns `-1`. This proc is for the purpose to debug the compiler only.
  proc nodeID*(n: NimNode): int

  ## Expands one level of macro - useful for debugging. Can be used to inspect what happens when a macro call is expanded, without altering its result.
  macro expandMacros*(body: typed): untyped

  ## Expands to `true` if expression `n` which is expected to be `nnkDotExpr` (if checking a field), a proc or a type has custom pragma `cp`.
  macro hasCustomPragma*(n: typed, cp: typed{nkSym}): untyped

  ## Expands to value of custom pragma `cp` of expression `n` which is expected to be `nnkDotExpr`, a proc or a type.
  macro getCustomPragmaVal*(n: typed, cp: typed{nkSym}): untyped

  ## Calls `callee` with `args` unpacked as individual arguments. This is useful in 2 cases: * when forwarding `varargs[T]` for some typed `T` * when forwarding `varargs[untyped]` when `args` can potentially be empty, due to a compiler limitation
  macro unpackVarargs*(callee: untyped; args: varargs[untyped]): untyped

  ## Returns the path to the currently compiling project.
  proc getProjectPath*(): string

  ## Returns the same result as `system.sizeof` if the size is known by the Nim compiler. Returns a negative value if the Nim compiler does not know the size.
  proc getSize*(arg: NimNode): int

  ## Returns the same result as `system.alignof` if the alignment is known by the Nim compiler. It works on `NimNode` for use in macro context. Returns a negative value if the Nim compiler does not know the alignment.
  proc getAlign*(arg: NimNode): int

  ## Returns the same result as `system.offsetof` if the offset is known by the Nim compiler. It expects a resolved symbol node from a field of a type. Therefore it only requires one argument instead of two. Returns a negative value if the Nim compiler does not know the offset.
  proc getOffset*(arg: NimNode): int

  ## Returns whether the symbol is exported or not.
  proc isExported*(n: NimNode): bool

  ## returns a `nnkStmtList` containing the top-level doc comments and runnableExamples in `a`, stopping at the first child that is neither. Example:
  proc extractDocCommentsAndRunnables*(n: NimNode): NimNode
