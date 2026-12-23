import haxe.display.Position.Location;

/** Represents a location inside a resource, such as a line inside a text file. */
class Location {

  /** Use `Location.range:Range` in the `haxe.display.Position.Location` API. */
  var range: Range

  /** Use `Location.file:FsPath` in the `haxe.display.Position.Location` API. */
  var file: FsPath

}
