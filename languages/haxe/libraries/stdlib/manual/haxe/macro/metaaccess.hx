import haxe.macro.Type.MetaAccess;

/** MetaAccess is a wrapper for the Metadata array. It can be used to add metadata to and remove metadata from its origin. */
class MetaAccess {

  /** Use `MetaAccess.remove(name:String):Void` in the `haxe.macro.Type.MetaAccess` API. */
  function remove(name:String): Void

  /** Use `MetaAccess.has(name:String):Bool` in the `haxe.macro.Type.MetaAccess` API. */
  function has(name:String): Bool

  /** Use `MetaAccess.get():Metadata` in the `haxe.macro.Type.MetaAccess` API. */
  function get(): Metadata

  /** Use `MetaAccess.extract(name:String):Array<MetadataEntry>` in the `haxe.macro.Type.MetaAccess` API. */
  function extract(name:String): Array<MetadataEntry>

  /** Use `MetaAccess.add(name:String, params:Array<Expr>, pos:Position):Void` in the `haxe.macro.Type.MetaAccess` API. */
  function add(name:String, params:Array<Expr>, pos:Position): Void

}
