import haxe.display.Position.Range;

/** A range in a text document expressed as (1-based) start and end positions. */
class Range {

  /** Use `Range.start:Position` in the `haxe.display.Position.Range` API. */
  var start: Position

  /** Use `Range.end:Position` in the `haxe.display.Position.Range` API. */
  var end: Position

}
