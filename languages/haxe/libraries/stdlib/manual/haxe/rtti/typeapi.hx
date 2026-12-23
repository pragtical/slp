import haxe.rtti.CType.TypeApi;

/** Contains type and equality checks functionalities for RTTI. */
class TypeApi {

  /** Unlike c1 == c2, this function performs a deep equality check on the arguments of the enum constructors, if exists. */
  static function constructorEq(c1:EnumField, c2:EnumField): Bool

  /** Unlike f1 == f2, this function performs a deep equality check on the given ClassField instances. */
  static function fieldEq(f1:ClassField, f2:ClassField): Bool

  /** Returns true if the given CType is a variable or false if it is a function. */
  static function isVar(t:CType): Bool

  /** Unlike r1 == r2, this function performs a deep equality check on the given Rights instances. */
  static function rightsEq(r1:Rights, r2:Rights): Bool

  /** Unlike t1 == t2, this function performs a deep equality check on the given CType instances. */
  static function typeEq(t1:CType, t2:CType): Bool

  /** Use `TypeApi.typeInfos(t:TypeTree):TypeInfos` in the `haxe.rtti.CType.TypeApi` API. */
  static function typeInfos(t:TypeTree): TypeInfos

}
