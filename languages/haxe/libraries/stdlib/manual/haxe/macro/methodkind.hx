import haxe.macro.Type.MethodKind;

/** Represents the method kind. */
enum MethodKind {

  /** A normal method. */
  MethNormal;

  /** An inline method. */
  MethInline;

  /** A dynamic, rebindable method. */
  MethDynamic;

  /** A macro method. */
  MethMacro;

}
