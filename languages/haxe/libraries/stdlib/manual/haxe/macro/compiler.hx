import haxe.macro.Compiler;

/** All these methods can be called for compiler configuration macros. */
class Compiler {

  /** Available on macro, neko */
  static function addClassPath(path:String): Void

  /** Available on macro, neko */
  static function addGlobalMetadata(pathFilter:String, meta:String, recursive:Bool = true, toTypes:Bool = true, toFields:Bool = false): Void

  /** Available on macro, neko */
  static function addMetadata(meta:String, className:String, ?field:String, ?isStatic:Bool): Void

  /** Available on macro, neko */
  static function addNativeArg(argument:String): Void

  /** Available on macro, neko */
  static function addNativeLib(name:String): Void

  /** Available on macro, neko */
  static function allowPackage(v:String): Void

  /** Available on macro, neko */
  static function define(flag:String, ?value:String): Void

  /** Available on macro, neko */
  static function exclude(pack:String, rec:Bool = true): Void

  /** Available on macro, neko */
  static function excludeFile(fileName:String): Void

  /** Available on macro, neko */
  static function flushDiskCache(): Void

  /** Available on macro, neko */
  static function getConfiguration(): Null<CompilerConfiguration>

  /** A conditional compilation flag can be set on the command line using -D key=value. */
  static function getDefine(key:Dynamic): Dynamic

  /** Available on macro, neko */
  static function getDisplayPos(): Null<{pos:Int, file:String}>

  /** Available on macro, neko */
  static function getOutput(): String

  /** Available on macro, neko */
  static function include(pack:String, rec:Bool = true, ?ignore:Array<String>, ?classPaths:Array<String>, strict:Bool = false): Void

  /** Available on lua, js */
  static function includeFile(file:Dynamic, position:Dynamic): Dynamic

  /** Available on macro */
  static function includeFile(file:String, position:IncludePosition = Top): Expr

  /** Available on macro, neko */
  static function keep(?path:String, ?paths:Array<String>, recursive:Bool = true): Void

  /** Available on macro, neko */
  static function nullSafety(path:String, mode:NullSafetyMode = Loose, recursive:Bool = true): Void

  /** Available on macro, neko */
  static function patchTypes(file:String): Void

  /** Available on macro, neko */
  static function registerCustomDefine(define:DefineDescription, ?source:String): Void

  /** Available on macro, neko */
  static function registerCustomMetadata(meta:MetadataDescription, ?source:String): Void

  /** Available on macro, neko */
  static function registerDefinesDescriptionFile(path:String, ?source:String): Void

  /** Available on macro, neko */
  static function registerMetadataDescriptionFile(path:String, ?source:String): Void

  /** Available on macro, neko */
  static function removeField(className:String, field:String, ?isStatic:Bool): Void

  /** Available on macro, neko */
  static function setCustomJSGenerator(callb:JSGenApi -> Void): Void

  /** Available on macro, neko */
  static function setFieldType(className:String, field:String, type:String, ?isStatic:Bool): Void

  /** Available on macro, neko */
  static function setOutput(fileOrDir:String): Void

}
