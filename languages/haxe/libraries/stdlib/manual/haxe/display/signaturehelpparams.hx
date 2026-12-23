import haxe.display.Display.SignatureHelpParams;

/** SignatureHelp */
class SignatureHelpParams {

  /** Use `SignatureHelpParams.wasAutoTriggered:Bool` in the `haxe.display.Display.SignatureHelpParams` API. */
  var wasAutoTriggered: Bool

  /** Use `SignatureHelpParams.offset:Int` in the `haxe.display.Display.SignatureHelpParams` API. */
  var offset: Int

  /** Use `SignatureHelpParams.file:FsPath` in the `haxe.display.Display.SignatureHelpParams` API. */
  var file: FsPath

  /** Use `SignatureHelpParams.contents:Null<String>` in the `haxe.display.Display.SignatureHelpParams` API. */
  var contents: Null<String>

}
