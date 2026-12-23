import haxe.macro.Expr.QuoteStatus;

/** Represents the way something is quoted. */
enum QuoteStatus {

  /** Use `QuoteStatus.Unquoted` in the `haxe.macro.Expr.QuoteStatus` API. */
  Unquoted;

  /** Match the `Quoted` case of `QuoteStatus` in a switch expression. */
  Quoted;

}
