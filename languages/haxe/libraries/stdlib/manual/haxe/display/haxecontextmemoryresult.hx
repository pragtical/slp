import haxe.display.Server.HaxeContextMemoryResult;

/** Import `haxe.display.Server.HaxeContextMemoryResult` to access its members. */
class HaxeContextMemoryResult {

  /** Use `HaxeContextMemoryResult.syntaxCache:{size:Int}` in the `haxe.display.Server.HaxeContextMemoryResult` API. */
  var syntaxCache: {size:Int}

  /** Use `HaxeContextMemoryResult.moduleCache:{size:Int, list:Array<{size:Int, path:String, hasTypes:Bool}>}` in the `haxe.display.Server.HaxeContextMemoryResult` API. */
  var moduleCache: {size:Int, list:Array<{size:Int, path:String, hasTypes:Bool}>}

  /** Use `HaxeContextMemoryResult.leaks:Null<Array<{path:String, leaks:Array<{path:String}>}>>` in the `haxe.display.Server.HaxeContextMemoryResult` API. */
  var leaks: Null<Array<{path:String, leaks:Array<{path:String}>}>>

}
