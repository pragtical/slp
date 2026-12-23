import haxe.display.Display.DisplayItemKind;

/** Import `haxe.display.Display.DisplayItemKind` to access its members. */
class DisplayItemKind {

  /** Use `DisplayItemKind.AnonymousStructure:DisplayItemKind<JsonAnon> = "AnonymousStructure"` in the `haxe.display.Display.DisplayItemKind` API. */
  var AnonymousStructure: DisplayItemKind<JsonAnon> = "AnonymousStructure"

  /** Use `DisplayItemKind.ClassField:DisplayItemKind<ClassFieldOccurrence<Dynamic>> = "ClassField"` in the `haxe.display.Display.DisplayItemKind` API. */
  var ClassField: DisplayItemKind<ClassFieldOccurrence<Dynamic>> = "ClassField"

  /** Use `DisplayItemKind.Define:DisplayItemKind<Define> = "Define"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Define: DisplayItemKind<Define> = "Define"

  /** Only for the enum values in enum abstracts, other fields use ClassField. */
  var EnumAbstractField: DisplayItemKind<ClassFieldOccurrence<Dynamic>> = "EnumAbstractField"

  /** Use `DisplayItemKind.EnumField:DisplayItemKind<EnumFieldOccurrence<Dynamic>> = "EnumField"` in the `haxe.display.Display.DisplayItemKind` API. */
  var EnumField: DisplayItemKind<EnumFieldOccurrence<Dynamic>> = "EnumField"

  /** Use `DisplayItemKind.Expression:DisplayItemKind<JsonTExpr> = "Expression"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Expression: DisplayItemKind<JsonTExpr> = "Expression"

  /** Use `DisplayItemKind.Keyword:DisplayItemKind<Keyword> = "Keyword"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Keyword: DisplayItemKind<Keyword> = "Keyword"

  /** Use `DisplayItemKind.Literal:DisplayItemKind<DisplayLiteral<Dynamic>> = "Literal"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Literal: DisplayItemKind<DisplayLiteral<Dynamic>> = "Literal"

  /** Use `DisplayItemKind.Local:DisplayItemKind<DisplayLocal<Dynamic>> = "Local"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Local: DisplayItemKind<DisplayLocal<Dynamic>> = "Local"

  /** Use `DisplayItemKind.Metadata:DisplayItemKind<Metadata> = "Metadata"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Metadata: DisplayItemKind<Metadata> = "Metadata"

  /** Use `DisplayItemKind.Module:DisplayItemKind<Module> = "Module"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Module: DisplayItemKind<Module> = "Module"

  /** Use `DisplayItemKind.Package:DisplayItemKind<Package> = "Package"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Package: DisplayItemKind<Package> = "Package"

  /** Use `DisplayItemKind.Type:DisplayItemKind<DisplayModuleType> = "Type"` in the `haxe.display.Display.DisplayItemKind` API. */
  var Type: DisplayItemKind<DisplayModuleType> = "Type"

  /** Use `DisplayItemKind.TypeParameter:DisplayItemKind<DisplayModuleTypeParameter> = "TypeParameter"` in the `haxe.display.Display.DisplayItemKind` API. */
  var TypeParameter: DisplayItemKind<DisplayModuleTypeParameter> = "TypeParameter"

}
