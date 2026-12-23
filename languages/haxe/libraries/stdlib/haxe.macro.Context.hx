import haxe.macro.Context;
/** Context provides an API for macro programming. */
class Context {

  /** Displays a compilation error `msg` at the given `Position` `pos` and aborts the current macro call. */
  static function error(msg:String, pos:Position, ?sub:Array<MacroError>): Dynamic

  /** Displays a compilation error `msg` at the given `Position` `pos` and aborts the compilation. */
  static function fatalError(msg:String, pos:Position, ?sub:Array<MacroError>): Dynamic

  /** Displays a compilation error `msg` at the given `Position` `pos` without aborting the current macro call. */
  static function reportError(msg:String, pos:Position, ?sub:Array<MacroError>): Void

  /** Gets a list of all current compilation info/warning messages. */
  static function getMessages(): Array<Message>

  /** Check if compiler is past initializations macros or not. When it is, configuration phase is over and parsing/typing can start. */
  static function initMacrosDone(): Bool

  /** Resolves a file name `file` based on the current class paths. */
  static function resolvePath(file:String): String

  /** Returns an `Array` of current class paths in the order of their declaration. */
  static function getClassPath(): Array<String>

  /** Check if current display position is within `pos`. */
  static function containsDisplayPosition(pos:Position): Bool

  /** Returns the position at which the macro was called. */
  static function currentPos(): Position

  /** Get the call stack (excluding the call to `Context.getMacroStack()` that led to current macro. */
  static function getMacroStack(): Array<Position>

  /** Returns the type which is expected at the place the macro is called. */
  static function getExpectedType(): Null<Type>

  /** Returns the call arguments that lead to the invocation of the current `@:genericBuild` macro, if available. */
  static function getCallArguments(): Null<Array<Expr>>

  /** Returns the current class in which the macro was called. */
  static function getLocalClass(): Null<Type.Ref<Type.ClassType>>

  /** Returns the current module path in/on which the macro was called. */
  static function getLocalModule(): String

  /** Returns the current type in/on which the macro was called. */
  static function getLocalType(): Null<Type>

  /** Returns the name of the method from which the macro was called. */
  static function getLocalMethod(): Null<String>

  /** Returns an `Array` of classes which are available for `using` usage in the context the macro was called. */
  static function getLocalUsing(): Array<Type.Ref<Type.ClassType>>

  /** Returns an `Array` of all imports in the context the macro was called. */
  static function getLocalImports(): Array<ImportExpr>

  /** Similar to `getLocalVars`, but returns elements of type `TVar` instead of `Type`. */
  static function getLocalTVars(): Map<String, Type.TVar>

  /** Tells if the conditional compilation flag `s` has been set. */
  static function defined(s:String): Bool

  /** Returns the value defined for the conditional compilation flag `key`. */
  static function definedValue(key:String): Null<String>

  /** Returns a map of all conditional compilation flags that have been set. */
  static function getDefines(): Map<String, String>

  /** Resolves a type identified by `name`. */
  static function getType(name:String): Type

  /** Resolves a module identified by `name` and returns an `Array` of all its contained types. */
  static function getModule(name:String): Array<Type>

  /** Returns the typed expression of the call to the main function. */
  static function getMainExpr(): Null<TypedExpr>

  /** Returns an array of module types to be generated in the output. */
  static function getAllModuleTypes(): Array<haxe.macro.Type.ModuleType>

  /** Parses `expr` as Haxe code, returning the corresponding AST. */
  static function parse(expr:String, pos:Position): Expr

  /** Similar to `parse`, but error positions are reported within the provided String `expr`. */
  static function parseInlineString(expr:String, pos:Position): Expr

  /** Parse file content for newlines, allowing positions to be resolved properly inside that file later on (using `Context.parseInlineString` for example). Works with both real and virtual files. */
  static function registerFileContents(file:String, content:String): Void

  /** Builds an expression from `v`. */
  static function makeExpr(v:Dynamic, pos:Position): Expr

  /** Returns a hashed MD5 signature of value `v`. */
  static function signature(v:Dynamic): String

  /** Adds a callback function `callback` which is invoked after the compiler is done running initialization macros, when typing begins. */
  static function onAfterInitMacros(callback:Void->Void): Void

  /** Types expression `e` and returns its type. */
  static function typeof(e:Expr): Type

  /** Types expression `e` and returns the corresponding `TypedExpr`. */
  static function typeExpr(e:Expr): TypedExpr

  /** Resolve type `t` and returns the corresponding `Type`. */
  static function resolveType(t:ComplexType, p:Position): Type

  /** Resolve type `t` and returns the corresponding `ComplexType`. */
  static function resolveComplexType(t:ComplexType, p:Position): ComplexType

  /** Returns the `ComplexType` corresponding to the given `Type` `t`. */
  static function toComplexType(t:Type): Null<ComplexType>

  /** Tries to unify `t1` and `t2` and returns `true` if successful. */
  static function unify(t1:Type, t2:Type): Bool

  /** Follows a type. */
  static function follow(t:Type, ?once:Bool): Type

  /** Follows a type, including abstracts' underlying implementation */
  static function followWithAbstracts(t:Type, once:Bool = false): Type

  /** Builds a `Position` from `inf`. */
  static function makePosition(inf:{min:Int, max:Int, file:String}): Position

  /** Returns a map of all registered resources for this compilation unit. */
  static function getResources(): Map<String, haxe.io.Bytes>

  /** Returns an `Array` of fields of the class which is to be built. */
  static function getBuildFields(): Array<Field>

  /** Defines a new type from `TypeDefinition` `t`. */
  static function defineType(t:TypeDefinition, ?moduleDependency:String): Void

  /** Creates and returns a new instance of monomorph (`TMono`) type. */
  static function makeMonomorph(): Type

  /** Defines a new module as `modulePath` with several `TypeDefinition` `types`. This is analogous to defining a .hx file. */
  static function defineModule(modulePath:String, types:Array<TypeDefinition>, ?imports:Array<ImportExpr>, ?usings:Array<TypePath>): Void

  /** Returns a syntax-level expression corresponding to typed expression `t`. */
  static function getTypedExpr(t:Type.TypedExpr): Expr

  /** Store typed expression `t` internally and give a syntax-level expression that can be returned from a macro and will be replaced by the stored typed expression. */
  static function storeTypedExpr(t:Type.TypedExpr): Expr

  /** Types expression `e`, stores the resulting typed expression internally and returns a syntax-level expression that can be returned from a macro and will be replaced by the stored typed expression. */
  static function storeExpr(e:Expr): Expr

  /** Creates a timer which will be printed in the compilation report if `--times` compilation argument is set. */
  static function timer(id:String): () -> Void
}
