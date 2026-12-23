import haxe.macro.Compiler.NullSafetyMode;

/** Import `haxe.macro.Compiler.NullSafetyMode` to access its members. */
class NullSafetyMode {

  /** Loose safety. If an expression is checked != null, then it's considered safe even if it could be modified after the check. E.g. */
  var Loose: NullSafetyMode = "Loose"

  /** Disable null safety. */
  var Off: NullSafetyMode = "Off"

  /** Full scale null safety. If a field is checked != null it stays safe until a call is made or any field of any object is reassigned, because that could potentially alter an object of the checked field. E.g. */
  var Strict: NullSafetyMode = "Strict"

  /** Full scale null safety for a multi-threaded environment. With this mode checking a field != null does not make it safe, because it could be changed from another thread at the same time or immediately after the check. The only nullable thing could be safe are local variables. */
  var StrictThreaded: NullSafetyMode = "StrictThreaded"

}
