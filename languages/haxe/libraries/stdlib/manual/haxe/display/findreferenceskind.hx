import haxe.display.Display.FindReferencesKind;

/** Import `haxe.display.Display.FindReferencesKind` to access its members. */
class FindReferencesKind {

  /** Find only direct references to the requested symbol. Does not look for references to parent or overriding methods. */
  var Direct: FindReferencesKind = "direct"

  /** Find references to the base field and all the overidding fields in the inheritance chain. */
  var WithBaseAndDescendants: FindReferencesKind = "withBaseAndDescendants"

  /** Find references to the requested field and references to all descendants of the requested field. */
  var WithDescendants: FindReferencesKind = "withDescendants"

}
