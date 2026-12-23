import haxe.display.Display.ClassFieldOriginKind;

/** Import `haxe.display.Display.ClassFieldOriginKind` to access its members. */
class ClassFieldOriginKind {

  /** This field doesn't belong to any named type, just an anonymous structure. */
  var AnonymousStructure: ClassFieldOriginKind<JsonAnon> = 4

  /** Special fields built into the compiler, such as: - code on single-character Strings - bind() on functions. */
  var BuiltIn: ClassFieldOriginKind<NoData> = 5

  /** The field is declared on a parent type, such as: - a super class field that is not overriden - a forwarded abstract field */
  var Parent: ClassFieldOriginKind<JsonModuleType<T>> = 2

  /** The field is declared on the current type itself. */
  var Self: ClassFieldOriginKind<JsonModuleType<T>> = 0

  /** The field is a static extension method brought into context with the using keyword. */
  var StaticExtension: ClassFieldOriginKind<JsonModuleType<T>> = 3

  /** The field is a static field brought into context via a static import (import pack.Module.Type.field). */
  var StaticImport: ClassFieldOriginKind<JsonModuleType<T>> = 1

  /** The origin of this class field is unknown. */
  var Unknown: ClassFieldOriginKind<NoData> = 6

}
