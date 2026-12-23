import haxe.display.Protocol.Version;

/** Represents a semantic version, see https://semver.org/. */
class Version {

  /** Use `Version.pre:Null<String>` in the `haxe.display.Protocol.Version` API. */
  var pre: Null<String>

  /** Use `Version.patch:Int` in the `haxe.display.Protocol.Version` API. */
  var patch: Int

  /** Use `Version.minor:Int` in the `haxe.display.Protocol.Version` API. */
  var minor: Int

  /** Use `Version.major:Int` in the `haxe.display.Protocol.Version` API. */
  var major: Int

  /** Use `Version.build:Null<String>` in the `haxe.display.Protocol.Version` API. */
  var build: Null<String>

}
