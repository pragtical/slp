import haxe.display.Diagnostic.DiagnosticKind;

/** Import `haxe.display.Diagnostic.DiagnosticKind` to access its members. */
class DiagnosticKind {

  /** Use `DiagnosticKind.DKCompilerError:DiagnosticKind<String> = 2` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DKCompilerError: DiagnosticKind<String> = 2

  /** Use `DiagnosticKind.DKParserError:DiagnosticKind<String> = 4` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DKParserError: DiagnosticKind<String> = 4

  /** Use `DiagnosticKind.DKRemovableCode:DiagnosticKind<{range:Range, description:String}> = 3` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DKRemovableCode: DiagnosticKind<{range:Range, description:String}> = 3

  /** Use `DiagnosticKind.DKUnresolvedIdentifier:DiagnosticKind<Array<{name:String, kind:UnresolvedIdentifierSuggestion}>> = 1` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DKUnresolvedIdentifier: DiagnosticKind<Array<{name:String, kind:UnresolvedIdentifierSuggestion}>> = 1

  /** Use `DiagnosticKind.DKUnusedImport:DiagnosticKind<Void> = 0` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DKUnusedImport: DiagnosticKind<Void> = 0

  /** Use `DiagnosticKind.DeprecationWarning:DiagnosticKind<String> = 5` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var DeprecationWarning: DiagnosticKind<String> = 5

  /** Use `DiagnosticKind.InactiveBlock:DiagnosticKind<Void> = 6` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var InactiveBlock: DiagnosticKind<Void> = 6

  /** Use `DiagnosticKind.MissingFields:DiagnosticKind<MissingFieldDiagnostics> = 7` in the `haxe.display.Diagnostic.DiagnosticKind` API. */
  var MissingFields: DiagnosticKind<MissingFieldDiagnostics> = 7

}
