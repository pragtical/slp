import haxe.macro.CompilationServer;
/** This class provides some methods which can be invoked from command line using `--macro server.field(args)`. */
class CompilationServer {

  /** Get current compilation server stats counters. */
  static function getStats(): CompilationStats
}
