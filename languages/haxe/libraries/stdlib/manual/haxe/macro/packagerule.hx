import haxe.macro.Compiler.PackageRule;

/** Import `haxe.macro.Compiler.PackageRule` to access its members. */
enum PackageRule {

  /** Match the `Forbidden` case of `PackageRule` in a switch expression. */
  Forbidden;

  /** Construct a `PackageRule` value with `Directory(path:String)`. */
  Directory(path:String);

  /** Construct a `PackageRule` value with `Remap(path:String)`. */
  Remap(path:String);

}
