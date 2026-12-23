import haxe.macro.Expr.ImportMode;

/** Represents the import mode. */
enum ImportMode {

  /** Represents a default import import c. */
  INormal;

  /** Represents the alias import import c as alias. */
  IAsName(alias:String);

  /** Represents the wildcard import import *. */
  IAll;

}
