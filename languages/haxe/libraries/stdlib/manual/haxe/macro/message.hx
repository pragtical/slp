import haxe.macro.Context.Message;

/** Import `haxe.macro.Context.Message` to access its members. */
enum Message {

  /** Construct a `Message` value with `Info(msg:String, pos:Position)`. */
  Info(msg:String, pos:Position);

  /** Construct a `Message` value with `Warning(msg:String, pos:Position)`. */
  Warning(msg:String, pos:Position);

}
