import haxe.display.Server.ServerMethods;

/** Import `haxe.display.Server.ServerMethods` to access its members. */
class ServerMethods {

  /** Use `ServerMethods.Configure:HaxeRequestMethod<ConfigureParams, Response<NoData>> = new HaxeRequestMethod<ConfigureParams,Response<NoData>>("server/configure")` in the `haxe.display.Server.ServerMethods` API. */
  static var Configure: HaxeRequestMethod<ConfigureParams, Response<NoData>> = new HaxeRequestMethod<ConfigureParams,Response<NoData>>("server/configure")

  /** Use `ServerMethods.ContextMemory:HaxeRequestMethod<ContextParams, Response<HaxeContextMemoryResult>> = new HaxeRequestMethod<ContextParams,Response<HaxeContextMemoryResult>>("server/memory/context")` in the `haxe.display.Server.ServerMethods` API. */
  static var ContextMemory: HaxeRequestMethod<ContextParams, Response<HaxeContextMemoryResult>> = new HaxeRequestMethod<ContextParams,Response<HaxeContextMemoryResult>>("server/memory/context")

  /** Use `ServerMethods.Contexts:HaxeRequestMethod<NoData, Response<Array<HaxeServerContext>>> = new HaxeRequestMethod<NoData,Response<Array<HaxeServerContext>>>("server/contexts")` in the `haxe.display.Server.ServerMethods` API. */
  static var Contexts: HaxeRequestMethod<NoData, Response<Array<HaxeServerContext>>> = new HaxeRequestMethod<NoData,Response<Array<HaxeServerContext>>>("server/contexts")

  /** Use `ServerMethods.Files:HaxeRequestMethod<ContextParams, Response<Array<JsonServerFile>>> = new HaxeRequestMethod<ContextParams,Response<Array<JsonServerFile>>>("server/files")` in the `haxe.display.Server.ServerMethods` API. */
  static var Files: HaxeRequestMethod<ContextParams, Response<Array<JsonServerFile>>> = new HaxeRequestMethod<ContextParams,Response<Array<JsonServerFile>>>("server/files")

  /** Use `ServerMethods.Invalidate:HaxeRequestMethod<FileParams, Response<NoData>> = new HaxeRequestMethod<FileParams,Response<NoData>>("server/invalidate")` in the `haxe.display.Server.ServerMethods` API. */
  static var Invalidate: HaxeRequestMethod<FileParams, Response<NoData>> = new HaxeRequestMethod<FileParams,Response<NoData>>("server/invalidate")

  /** Use `ServerMethods.Memory:HaxeRequestMethod<NoData, Response<HaxeMemoryResult>> = new HaxeRequestMethod<NoData,Response<HaxeMemoryResult>>("server/memory")` in the `haxe.display.Server.ServerMethods` API. */
  static var Memory: HaxeRequestMethod<NoData, Response<HaxeMemoryResult>> = new HaxeRequestMethod<NoData,Response<HaxeMemoryResult>>("server/memory")

  /** Use `ServerMethods.Module:HaxeRequestMethod<ModuleParams, Response<JsonModule>> = new HaxeRequestMethod<ModuleParams,Response<JsonModule>>("server/module")` in the `haxe.display.Server.ServerMethods` API. */
  static var Module: HaxeRequestMethod<ModuleParams, Response<JsonModule>> = new HaxeRequestMethod<ModuleParams,Response<JsonModule>>("server/module")

  /** Use `ServerMethods.ModuleCreated:HaxeRequestMethod<FileParams, Response<NoData>> = new HaxeRequestMethod<FileParams,Response<NoData>>("server/moduleCreated")` in the `haxe.display.Server.ServerMethods` API. */
  static var ModuleCreated: HaxeRequestMethod<FileParams, Response<NoData>> = new HaxeRequestMethod<FileParams,Response<NoData>>("server/moduleCreated")

  /** Use `ServerMethods.ModuleMemory:HaxeRequestMethod<ModuleParams, Response<HaxeModuleMemoryResult>> = new HaxeRequestMethod<ModuleParams,Response<HaxeModuleMemoryResult>>("server/memory/module")` in the `haxe.display.Server.ServerMethods` API. */
  static var ModuleMemory: HaxeRequestMethod<ModuleParams, Response<HaxeModuleMemoryResult>> = new HaxeRequestMethod<ModuleParams,Response<HaxeModuleMemoryResult>>("server/memory/module")

  /** Use `ServerMethods.Modules:HaxeRequestMethod<ContextParams, Response<Array<String>>> = new HaxeRequestMethod<ContextParams,Response<Array<String>>>("server/modules")` in the `haxe.display.Server.ServerMethods` API. */
  static var Modules: HaxeRequestMethod<ContextParams, Response<Array<String>>> = new HaxeRequestMethod<ContextParams,Response<Array<String>>>("server/modules")

  /** This request is sent from the client to Haxe to explore the class paths. This effectively creates a cache for toplevel completion. */
  static var ReadClassPaths: HaxeRequestMethod<NoData, Response<{files:Null<Int>}>> = new HaxeRequestMethod<NoData,Response<{ var ?files : Int}>>("server/readClassPaths")

  /** Use `ServerMethods.Type:HaxeRequestMethod<TypeParams, Response<JsonModuleType<Any>>> = new HaxeRequestMethod<TypeParams,Response<JsonModuleType<Any>>>("server/type")` in the `haxe.display.Server.ServerMethods` API. */
  static var Type: HaxeRequestMethod<TypeParams, Response<JsonModuleType<Any>>> = new HaxeRequestMethod<TypeParams,Response<JsonModuleType<Any>>>("server/type")

}
