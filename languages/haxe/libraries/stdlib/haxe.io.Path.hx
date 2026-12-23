import haxe.io.Path;
/** This class provides a convenient way of working with paths. It supports the common path formats: */
class Path {

  /** The directory. */
  var dir: Null<String>

  /** The file name. */
  var file: String

  /** The file extension. */
  var ext: Null<String>

  /** `true` if the last directory separator is a backslash, `false` otherwise. */
  var backslash: Bool

  /** Returns a String representation of `this` path. */
  function toString(): String

  /** Returns the String representation of `path` without the file extension. */
  static function withoutExtension(path:String): String

  /** Returns the String representation of `path` without the directory. */
  static function withoutDirectory(path): String

  /** Returns the directory of `path`. */
  static function directory(path): String

  /** Returns the extension of `path`. */
  static function extension(path): String

  /** Returns a String representation of `path` where the extension is `ext`. */
  static function withExtension(path, ext): String

  /** Joins all paths in `paths` together. */
  static function join(paths:Array<String>): String

  /** Normalize a given `path` (e.g. turn `'/usr/local/../lib'` into `'/usr/lib'`). */
  static function normalize(path:String): String

  /** Adds a trailing slash to `path`, if it does not have one already. */
  static function addTrailingSlash(path:String): String

  /** Removes trailing slashes from `path`. */
  static function removeTrailingSlashes(path:String): String

  /** Returns `true` if the path is an absolute path, and `false` otherwise. */
  static function isAbsolute(path:String): Bool
}
