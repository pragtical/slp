import haxe.macro.Expr.ObjectField;

/** Represents the field of an object declaration. */
class ObjectField {

  /** Use `ObjectField.quotes:Null<QuoteStatus>` in the `haxe.macro.Expr.ObjectField` API. */
  var quotes: Null<QuoteStatus>

  /** Use `ObjectField.field:String` in the `haxe.macro.Expr.ObjectField` API. */
  var field: String

  /** Use `ObjectField.expr:Expr` in the `haxe.macro.Expr.ObjectField` API. */
  var expr: Expr

}
