import haxe.display.Server.HaxeMemoryResult;

/** Import `haxe.display.Server.HaxeMemoryResult` to access its members. */
class HaxeMemoryResult {

  /** Use `HaxeMemoryResult.memory:{totalCache:Int, nativeLibCache:Int, haxelibCache:Int, directoryCache:Int, contextCache:Int, additionalSizes:Null<Array<{size:Int, name:String}>>}` in the `haxe.display.Server.HaxeMemoryResult` API. */
  var memory: {totalCache:Int, nativeLibCache:Int, haxelibCache:Int, directoryCache:Int, contextCache:Int, additionalSizes:Null<Array<{size:Int, name:String}>>}

  /** Use `HaxeMemoryResult.contexts:Array<{size:Int, context:HaxeServerContext}>` in the `haxe.display.Server.HaxeMemoryResult` API. */
  var contexts: Array<{size:Int, context:HaxeServerContext}>

}
