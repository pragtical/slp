import haxe.display.Diagnostic;

/** Import `haxe.display.Diagnostic` to access its members. */
class Diagnostic {

  /** Use `Diagnostic.severity:DiagnosticSeverity` in the `haxe.display.Diagnostic` API. */
  var severity: DiagnosticSeverity

  /** Use `Diagnostic.relatedInformation:Array<DiagnosticRelatedInformation>` in the `haxe.display.Diagnostic` API. */
  var relatedInformation: Array<DiagnosticRelatedInformation>

  /** Use `Diagnostic.range:Range` in the `haxe.display.Diagnostic` API. */
  var range: Range

  /** Use `Diagnostic.kind:DiagnosticKind<T>` in the `haxe.display.Diagnostic` API. */
  var kind: DiagnosticKind<T>

  /** Use `Diagnostic.args:T` in the `haxe.display.Diagnostic` API. */
  var args: T

}
