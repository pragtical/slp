import haxe.macro.Type.VarAccess;

/** Represents the variable accessor. */
enum VarAccess {

  /** Normal access (default). */
  AccNormal;

  /** Private access (null). */
  AccNo;

  /** No access (never). */
  AccNever;

  /** Use `VarAccess.AccResolve` in the `haxe.macro.Type.VarAccess` API. */
  AccResolve;

  /** Access through accessor function (get, set, dynamic). */
  AccCall;

  /** Inline access (inline). */
  AccInline;

  /** Failed access due to a @:require metadata. */
  AccRequire(r:String, msg:String);

  /** Access is only allowed from the constructor. */
  AccCtor;

}
