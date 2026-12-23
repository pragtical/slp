import haxe.macro.PlatformConfig.VarScopingFlags;

/** Import `haxe.macro.PlatformConfig.VarScopingFlags` to access its members. */
enum VarScopingFlags {

  /** Variables are hoisted in their scope */
  VarHoisting;

  /** It's not allowed to shadow existing variables in a scope. */
  NoShadowing;

  /** It's not allowed to shadow a catch variable. */
  NoCatchVarShadowing;

  /** Local vars cannot have the same name as the current top-level package or (if in the root package) current class name */
  ReserveCurrentTopLevelSymbol;

  /** Local vars cannot have a name used for any top-level symbol (packages and classes in the root package) */
  ReserveAllTopLevelSymbols;

  /** Match the `ReserveAllTypesFlat` case of `VarScopingFlags` in a switch expression. */
  ReserveAllTypesFlat;

  /** List of names cannot be taken by local vars */
  ReserveNames(names:Array<String>);

  /** Cases in a switch won't have blocks, but will share the same outer scope. */
  SwitchCasesNoBlocks;

}
