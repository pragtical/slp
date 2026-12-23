import haxe.macro.Type.AnonType;

/** Represents information for anonymous structure types. */
class AnonType {

  /** Use `AnonType.status:AnonStatus` in the `haxe.macro.Type.AnonType` API. */
  var status: AnonStatus

  /** Use `AnonType.fields:Array<ClassField>` in the `haxe.macro.Type.AnonType` API. */
  var fields: Array<ClassField>

}
