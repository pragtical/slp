import haxe.macro.JSGenApi;

/** This is the api that is passed to the custom JS generator. */
class JSGenApi {

  /** Use `JSGenApi.types:Array<Type>` in the `haxe.macro.JSGenApi` API. */
  var types: Array<Type>

  /** Use `JSGenApi.setTypeAccessor(callb:Type -> String):Void` in the `haxe.macro.JSGenApi` API. */
  function setTypeAccessor(callb:Type -> String): Void

  /** Use `JSGenApi.setCurrentClass(c:ClassType):Void` in the `haxe.macro.JSGenApi` API. */
  function setCurrentClass(c:ClassType): Void

  /** Use `JSGenApi.quoteString(s:String):String` in the `haxe.macro.JSGenApi` API. */
  function quoteString(s:String): String

  /** Use `JSGenApi.outputFile:String` in the `haxe.macro.JSGenApi` API. */
  var outputFile: String

  /** Use `JSGenApi.main:Null<TypedExpr>` in the `haxe.macro.JSGenApi` API. */
  var main: Null<TypedExpr>

  /** Use `JSGenApi.isKeyword(ident:String):Bool` in the `haxe.macro.JSGenApi` API. */
  function isKeyword(ident:String): Bool

  /** Use `JSGenApi.hasFeature(f:String):Bool` in the `haxe.macro.JSGenApi` API. */
  function hasFeature(f:String): Bool

  /** Use `JSGenApi.generateValue(e:TypedExpr):String` in the `haxe.macro.JSGenApi` API. */
  function generateValue(e:TypedExpr): String

  /** Use `JSGenApi.generateStatement(e:TypedExpr):String` in the `haxe.macro.JSGenApi` API. */
  function generateStatement(e:TypedExpr): String

  /** Use `JSGenApi.buildMetaData(t:BaseType):Null<TypedExpr>` in the `haxe.macro.JSGenApi` API. */
  function buildMetaData(t:BaseType): Null<TypedExpr>

  /** Use `JSGenApi.addFeature(f:String):Bool` in the `haxe.macro.JSGenApi` API. */
  function addFeature(f:String): Bool

}
