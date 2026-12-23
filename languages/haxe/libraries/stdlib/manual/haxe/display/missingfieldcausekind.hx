import haxe.display.Diagnostic.MissingFieldCauseKind;

/** Import `haxe.display.Diagnostic.MissingFieldCauseKind` to access its members. */
class MissingFieldCauseKind {

  /** Use `MissingFieldCauseKind.AbstractParent:MissingFieldCauseKind<{parent:JsonTypePathWithParams}> = "AbstractParent"` in the `haxe.display.Diagnostic.MissingFieldCauseKind` API. */
  var AbstractParent: MissingFieldCauseKind<{parent:JsonTypePathWithParams}> = "AbstractParent"

  /** Use `MissingFieldCauseKind.FieldAccess:MissingFieldCauseKind<{}> = "FieldAccess"` in the `haxe.display.Diagnostic.MissingFieldCauseKind` API. */
  var FieldAccess: MissingFieldCauseKind<{}> = "FieldAccess"

  /** Use `MissingFieldCauseKind.FinalFields:MissingFieldCauseKind<{fields:Array<JsonClassField>}> = "FinalFields"` in the `haxe.display.Diagnostic.MissingFieldCauseKind` API. */
  var FinalFields: MissingFieldCauseKind<{fields:Array<JsonClassField>}> = "FinalFields"

  /** Use `MissingFieldCauseKind.ImplementedInterface:MissingFieldCauseKind<{parent:JsonTypePathWithParams}> = "ImplementedInterface"` in the `haxe.display.Diagnostic.MissingFieldCauseKind` API. */
  var ImplementedInterface: MissingFieldCauseKind<{parent:JsonTypePathWithParams}> = "ImplementedInterface"

  /** Use `MissingFieldCauseKind.PropertyAccessor:MissingFieldCauseKind<{property:JsonClassField, isGetter:Bool}> = "PropertyAccessor"` in the `haxe.display.Diagnostic.MissingFieldCauseKind` API. */
  var PropertyAccessor: MissingFieldCauseKind<{property:JsonClassField, isGetter:Bool}> = "PropertyAccessor"

}
