import haxe.macro.Context;

/** Context provides an API for macro programming. */
class Context {

  /** Available on macro, neko */
  static function addResource(name:String, data:Bytes): Void

  /** Available on macro, neko */
  static function containsDisplayPosition(pos:Position): Bool

  /** Available on macro, neko */
  static function currentPos(): Position

  /** Available on macro, neko */
  static function defineModule(modulePath:String, types:Array<TypeDefinition>, ?imports:Array<ImportExpr>, ?usings:Array<TypePath>): Void

  /** Available on macro, neko */
  static function defineType(t:TypeDefinition, ?moduleDependency:String): Void

  /** Available on macro, neko */
  static function defined(s:String): Bool

  /** Available on macro, neko */
  static function definedValue(key:String): String

  /** Available on macro, neko */
  static function error(msg:String, pos:Position, depth:Int = 0): Dynamic

  /** Available on macro, neko */
  static function fatalError(msg:String, pos:Position, depth:Int = 0): Dynamic

  /** Available on macro, neko */
  static function filterMessages(predicate:Message -> Bool): Void

  /** Available on macro, neko */
  static function follow(t:Type, ?once:Bool): Type

  /** Available on macro, neko */
  static function followWithAbstracts(t:Type, once:Bool = false): Type

  /** Available on macro, neko */
  static function getAllModuleTypes(): Array<ModuleType>

  /** Available on macro, neko */
  static function getBuildFields(): Array<Field>

  /** Available on macro, neko */
  static function getCallArguments(): Null<Array<Expr>>

  /** Available on macro, neko */
  static function getClassPath(): Array<String>

  /** Available on macro, neko */
  static function getDefines(): Map<String, String>

  /** Available on macro, neko */
  static function getDisplayMode(): DisplayMode

  /** Available on macro, neko */
  static function getExpectedType(): Null<Type>

  /** Available on macro, neko */
  static function getLocalClass(): Null<Ref<ClassType>>

  /** Available on macro, neko */
  static function getLocalImports(): Array<ImportExpr>

  /** Available on macro, neko */
  static function getLocalMethod(): Null<String>

  /** Available on macro, neko */
  static function getLocalModule(): String

  /** Available on macro, neko */
  static function getLocalTVars(): Map<String, TVar>

  /** Available on macro, neko */
  static function getLocalType(): Null<Type>

  /** Available on macro, neko */
  static function getLocalUsing(): Array<Ref<ClassType>>

  /** Available on macro, neko */
  static function getLocalVars(): Map<String, Type>

  /** Available on macro, neko */
  static function getMacroStack(): Array<Position>

  /** Available on macro, neko */
  static function getMainExpr(): Null<TypedExpr>

  /** Available on macro, neko */
  static function getMessages(): Array<Message>

  /** Available on macro, neko */
  static function getModule(name:String): Array<Type>

  /** Available on macro, neko */
  static function getPosInfos(p:Position): {min:Int, max:Int, file:String}

  /** Available on macro, neko */
  static function getResources(): Map<String, Bytes>

  /** Available on macro, neko */
  static function getType(name:String): Type

  /** Available on macro, neko */
  static function getTypedExpr(t:TypedExpr): Expr

  /** Available on macro, neko */
  static function info(msg:String, pos:Position, depth:Int = 0): Void

  /** Available on macro, neko */
  static function initMacrosDone(): Bool

  /** Available on macro, neko */
  static function makeExpr(v:Dynamic, pos:Position): Expr

  /** Available on macro, neko */
  static function makeMonomorph(): Type

  /** Available on macro, neko */
  static function makePosition(inf:{min:Int, max:Int, file:String}): Position

  /** Available on macro, neko */
  static function onAfterGenerate(callback:() -> Void): Void

  /** Available on macro, neko */
  static function onAfterInitMacros(callback:() -> Void): Void

  /** Available on macro, neko */
  static function onAfterTyping(callback:Array<ModuleType> -> Void): Void

  /** Available on macro, neko */
  static function onGenerate(callback:Array<Type> -> Void, persistent:Bool = true): Void

  /** Available on macro, neko */
  static function onMacroContextReused(callb:() -> Bool): Void

  /** Available on macro, neko */
  static function onTypeNotFound(callback:String -> TypeDefinition): Void

  /** Available on macro, neko */
  static function parse(expr:String, pos:Position): Expr

  /** Available on macro, neko */
  static function parseInlineString(expr:String, pos:Position): Expr

  /** Available on macro, neko */
  static function registerModuleDependency(modulePath:String, externFile:String): Void

  /** Available on macro, neko */
  static function registerModuleReuseCall(modulePath:String, macroCall:String): Void

  /** Available on macro, neko */
  static function reportError(msg:String, pos:Position, depth:Int = 0): Void

  /** Available on macro, neko */
  static function resolvePath(file:String): String

  /** Available on macro, neko */
  static function resolveType(t:ComplexType, p:Position): Type

  /** Available on macro, neko */
  static function signature(v:Dynamic): String

  /** Available on macro, neko */
  static function storeExpr(e:Expr): Expr

  /** Available on macro, neko */
  static function storeTypedExpr(t:TypedExpr): Expr

  /** Available on macro, neko */
  static function timer(id:String): () -> Void

  /** Available on macro, neko */
  static function toComplexType(t:Type): Null<ComplexType>

  /** Available on macro, neko */
  static function typeAndStoreExpr(e:Expr): {type:Ref<Type>, expr:Expr}

  /** Available on macro, neko */
  static function typeExpr(e:Expr): TypedExpr

  /** Available on macro, neko */
  static function typeof(e:Expr): Type

  /** Available on macro, neko */
  static function unify(t1:Type, t2:Type): Bool

  /** Available on macro, neko */
  static function warning(msg:String, pos:Position, depth:Int = 0): Void

  /** Available on macro, neko */
  static function withImports<X>(imports:Array<String>, usings:Array<String>, code:() -> X): X

  /** Available on macro, neko */
  static function withOptions<X>(options:{allowTransform:Null<Bool>, allowInlining:Null<Bool>}, code:() -> X): X

}
