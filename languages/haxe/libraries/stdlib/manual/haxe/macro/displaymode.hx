import haxe.macro.DisplayMode;

/** Import `haxe.macro.DisplayMode` to access its members. */
enum DisplayMode {

  /** Match the `None` case of `DisplayMode` in a switch expression. */
  None;

  /** Match the `Default` case of `DisplayMode` in a switch expression. */
  Default;

  /** Match the `Definition` case of `DisplayMode` in a switch expression. */
  Definition;

  /** Match the `TypeDefinition` case of `DisplayMode` in a switch expression. */
  TypeDefinition;

  /** Match the `Implementation` case of `DisplayMode` in a switch expression. */
  Implementation;

  /** Match the `Package` case of `DisplayMode` in a switch expression. */
  Package;

  /** Match the `Hover` case of `DisplayMode` in a switch expression. */
  Hover;

  /** Construct a `DisplayMode` value with `References(withDefinition:Bool, findDescendants:Bool, findBase:Bool)`. */
  References(withDefinition:Bool, findDescendants:Bool, findBase:Bool);

  /** Match the `ModuleSymbols` case of `DisplayMode` in a switch expression. */
  ModuleSymbols;

  /** Construct a `DisplayMode` value with `WorkspaceSymbols(filter:String)`. */
  WorkspaceSymbols(filter:String);

  /** Match the `Signature` case of `DisplayMode` in a switch expression. */
  Signature;

}
