import haxe.display.Server.JsonModule;

/** Import `haxe.display.Server.JsonModule` to access its members. */
class JsonModule {

  /** Use `JsonModule.types:Array<JsonTypePath>` in the `haxe.display.Server.JsonModule` API. */
  var types: Array<JsonTypePath>

  /** Use `JsonModule.sign:String` in the `haxe.display.Server.JsonModule` API. */
  var sign: String

  /** Use `JsonModule.path:JsonModulePath` in the `haxe.display.Server.JsonModule` API. */
  var path: JsonModulePath

  /** Use `JsonModule.id:Int` in the `haxe.display.Server.JsonModule` API. */
  var id: Int

  /** Use `JsonModule.file:String` in the `haxe.display.Server.JsonModule` API. */
  var file: String

  /** Use `JsonModule.dirty:Null<String>` in the `haxe.display.Server.JsonModule` API. */
  var dirty: Null<String>

  /** Use `JsonModule.dependents:Array<ModuleId>` in the `haxe.display.Server.JsonModule` API. */
  var dependents: Array<ModuleId>

  /** Use `JsonModule.dependencies:Array<ModuleId>` in the `haxe.display.Server.JsonModule` API. */
  var dependencies: Array<ModuleId>

}
