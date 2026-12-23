import haxe.macro.CompilationServer;

/** This class provides some methods which can be invoked from command line using --macro server.field(args). */
class CompilationServer {

  /** Available on macro */
  static function invalidateFiles(filePaths:Array<String>): Void

  /** Available on macro */
  static function setModuleCheckPolicy(pathFilters:Array<String>, policy:Array<ModuleCheckPolicy>, recursive:Bool = true, contextOptions:ContextOptions = NormalContext): Void

}
