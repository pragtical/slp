import haxe.display.Protocol.Methods;

/** Import `haxe.display.Protocol.Methods` to access its members. */
class Methods {

  /** The initialize request is sent from the client to Haxe to determine the capabilities. */
  static var Initialize: HaxeRequestMethod<InitializeParams, InitializeResult> = new HaxeRequestMethod<InitializeParams,InitializeResult>("initialize")

}
