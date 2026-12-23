import haxe.Resource;
/** Resource can be used to access resources that were added through the `--resource file@name` command line parameter. */
class Resource {

  /** Lists all available resource names. The resource name is the name part of the `--resource file@name` command line parameter. */
  static function listNames(): Array<String>

  /** Retrieves the resource identified by `name` as a `String`. */
  static function getString(name:String): Null<String>

  /** Retrieves the resource identified by `name` as an instance of haxe.io.Bytes. */
  static function getBytes(name:String): Null<haxe.io.Bytes>
}
