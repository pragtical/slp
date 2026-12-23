import haxe.macro.CompilationServer.ModuleCheckPolicy;

/** Import `haxe.macro.CompilationServer.ModuleCheckPolicy` to access its members. */
class ModuleCheckPolicy {

  /** If a file is modified, also checks if its content changed. This check is not free, but useful when .hx files are auto-generated. */
  var CheckFileContentModification: ModuleCheckPolicy = 1

  /** Disables dependency checks of the module. */
  var NoCheckDependencies: ModuleCheckPolicy = 2

  /** Disables file modification checks, avoiding some filesystem operations. */
  var NoCheckFileTimeModification: ModuleCheckPolicy = 0

  /** Disables file shadowing checks. Shadowing can occur when a new file is added to a class-path that has higher priority than the class-path of the current module file. */
  var NoCheckShadowing: ModuleCheckPolicy = 3

  /** Retype the module's contents if its file is invalidated. This is currently experimental. */
  var Retype: ModuleCheckPolicy = 4

}
