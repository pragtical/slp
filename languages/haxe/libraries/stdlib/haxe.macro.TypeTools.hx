import haxe.macro.TypeTools;
/** This class provides some utility methods to work with types. It is best used through 'using haxe.macro.TypeTools' syntax and then provides additional methods on haxe.macro.Type instances. */
class TypeTools {

  /** Returns a syntax-level type corresponding to Type `t`. */
  static function toComplexType(type:Null<Type>): Null<ComplexType>

  /** Follows all typedefs of `t` to reach the actual type. */
  static function follow(t:Type, ?once:Bool): Type

  /** Like `follow`, follows all typedefs of `t` to reach the actual type. */
  static function followWithAbstracts(t:Type, once:Bool = false): Type

  /** Returns true if `t1` and `t2` unify, false otherwise. */
  static function unify(t1:Type, t2:Type): Bool

  /** Applies the type parameters `typeParameters` to type `t` with the given types `concreteTypes`. */
  static function applyTypeParameters(t:Type, typeParameters:Array<TypeParameter>, concreteTypes:Array<Type>): Type

  /** Transforms `t` by calling `f` on each of its subtypes. */
  static function map(t:Type, f:Type->Type): Type

  /** Calls function `f` on each component of type `t`. */
  static function iter(t:Type, f:Type->Void): Void

  /** Converts type `t` to a human-readable String representation. */
  static function toString(t:Type): String

  /** Converts type `t` to `haxe.macro.Type.ModuleType`. */
  static function toModuleType(t:Type): ModuleType

  /** Creates a type from the `haxe.macro.Type.ModuleType` argument. */
  static function fromModuleType(mt:ModuleType): Type

  /** Converts type `t` to `haxe.macro.Type.BaseType`. */
  static function toBaseType(t:Type): BaseType

  /** Calls `f` for each missing `TypeParameter` within Type `type`. The `Type` returned from `f` fills the vacant parameter in a copy returned by the function. */
  static function resolveTypeParameters(type:Type, recursive:Bool, f:(TypeParameter,Type,Int)->Type): Type

  /** Resolves the field named `name` on class `c`. */
  static function findField(c:ClassType, name:String, isStatic:Bool = false): Null<ClassField>
}
