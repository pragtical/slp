import haxe.macro.TypeTools;

/** This class provides some utility methods to work with types. It is best used through 'using haxe.macro.TypeTools' syntax and then provides additional methods on haxe.macro.Type instances. */
class TypeTools {

  /** Available on macro */
  static function applyTypeParameters(t:Type, typeParameters:Array<TypeParameter>, concreteTypes:Array<Type>): Type

  /** Resolves the field named name on class c. */
  static function findField(c:ClassType, name:String, isStatic:Bool = false): Null<ClassField>

  /** Available on macro */
  static function follow(t:Type, ?once:Bool): Type

  /** Available on macro */
  static function followWithAbstracts(t:Type, once:Bool = false): Type

  /** Available on macro */
  static function fromModuleType(mt:ModuleType): Type

  /** Available on macro */
  static function getClass(t:Type): Null<{superClass:Null<{t:Ref<ClassType>, params:Array<Type>}>, statics:Ref<Array<ClassField>>, pos:Position, params:Array<TypeParameter>, pack:Array<String>, overrides:Array<Ref<ClassField>>, name:String, module:String, meta:MetaAccess, kind:ClassKind, isPrivate:Bool, isInterface:Bool, isFinal:Bool, isExtern:Bool, isAbstract:Bool, interfaces:Array<{t:Ref<ClassType>, params:Array<Type>}>, init:Null<TypedExpr>, fields:Ref<Array<ClassField>>, exclude:() -> Void, doc:Null<String>, constructor:Null<Ref<ClassField>>}>

  /** Available on macro */
  static function getEnum(t:Type): Null<{pos:Position, params:Array<TypeParameter>, pack:Array<String>, names:Array<String>, name:String, module:String, meta:MetaAccess, isPrivate:Bool, isExtern:Bool, exclude:() -> Void, doc:Null<String>, constructs:Map<String, EnumField>}>

  /** Available on macro */
  static function iter(t:Type, f:Type -> Void): Void

  /** Available on macro */
  static function map(t:Type, f:Type -> Type): Type

  /** Available on macro */
  static function setVarName(t:TVar, name:String): Void

  /** Returns a syntax-level type corresponding to Type t. */
  static function toComplexType(type:Null<Type>): Null<ComplexType>

  /** Available on macro */
  static function toModuleType(t:Type): ModuleType

  /** Available on macro */
  static function toString(t:Type): String

  /** Available on macro */
  static function unify(t1:Type, t2:Type): Bool

}
