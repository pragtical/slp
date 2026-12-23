import haxe.display.Display.EnumFieldOriginKind;

/** Import `haxe.display.Display.EnumFieldOriginKind` to access its members. */
class EnumFieldOriginKind {

  /** The enum value is declared on the current type itself. */
  var Self: EnumFieldOriginKind<JsonModuleType<T>> = 0

  /** The enum value is brought into context via a static import (import pack.Module.Enum.Value). */
  var StaticImport: EnumFieldOriginKind<JsonModuleType<T>> = 1

}
