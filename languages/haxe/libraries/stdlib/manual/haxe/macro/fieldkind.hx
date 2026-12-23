import haxe.macro.Type.FieldKind;

/** Represents a field kind. */
enum FieldKind {

  /** A variable of property, depending on the read and write values. */
  FVar(read:VarAccess, write:VarAccess);

  /** Use `FieldKind.FMethod(k:MethodKind)` in the `haxe.macro.Type.FieldKind` API. */
  FMethod(k:MethodKind);

}
