import haxe.PosInfos;

/** PosInfos is a magic type which can be used to generate position information into the output for debugging use. */
class PosInfos {

  /** Use `PosInfos.methodName:String` in the `haxe.PosInfos` API. */
  var methodName: String

  /** Use `PosInfos.lineNumber:Int` in the `haxe.PosInfos` API. */
  var lineNumber: Int

  /** Use `PosInfos.fileName:String` in the `haxe.PosInfos` API. */
  var fileName: String

  /** Use `PosInfos.customParams:Null<Array<Dynamic>>` in the `haxe.PosInfos` API. */
  var customParams: Null<Array<Dynamic>>

  /** Use `PosInfos.className:String` in the `haxe.PosInfos` API. */
  var className: String

}
