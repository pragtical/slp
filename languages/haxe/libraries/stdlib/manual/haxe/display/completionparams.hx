import haxe.display.Display.CompletionParams;

/** Completion */
class CompletionParams {

  /** Use `CompletionParams.wasAutoTriggered:Bool` in the `haxe.display.Display.CompletionParams` API. */
  var wasAutoTriggered: Bool

  /** Use `CompletionParams.offset:Int` in the `haxe.display.Display.CompletionParams` API. */
  var offset: Int

  /** Use `CompletionParams.meta:Null<Array<String>>` in the `haxe.display.Display.CompletionParams` API. */
  var meta: Null<Array<String>>

  /** Use `CompletionParams.file:FsPath` in the `haxe.display.Display.CompletionParams` API. */
  var file: FsPath

  /** Use `CompletionParams.contents:Null<String>` in the `haxe.display.Display.CompletionParams` API. */
  var contents: Null<String>

}
