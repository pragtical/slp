import haxe.macro.Compiler;
/** All these methods can be called for compiler configuration macros. */
class Compiler {

  /** Returns all the configuration settings applied to the compiler. */
  static function getConfiguration(): Null<CompilerConfiguration>

  /** Sets the target configuration. */
  static function setPlatformConfiguration(config:PlatformConfig): Void

  /** Reference a json file describing user-defined metadata See https://github.com/HaxeFoundation/haxe/blob/development/src-json/meta.json */
  static function registerMetadataDescriptionFile(path:String, ?source:String): Void

  /** Reference a json file describing user-defined defines See https://github.com/HaxeFoundation/haxe/blob/development/src-json/define.json */
  static function registerDefinesDescriptionFile(path:String, ?source:String): Void

  /** Register a custom metadata for documentation and completion purposes */
  static function registerCustomMetadata(meta:MetadataDescription, ?source:String): Void

  /** Register a custom define for documentation purposes */
  static function registerCustomDefine(define:DefineDescription, ?source:String): Void

  /** Gets the current hxb writer configuration, if any. */
  static function getHxbWriterConfiguration(): Null<WriterConfig>
}
