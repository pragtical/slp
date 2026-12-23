import haxe.macro.Printer;

/** This class provides some utility methods to convert elements from the macro context to a human-readable String representation. */
class Printer {

  /** Use `Printer.new(tabString:String = "\t")` in the `haxe.macro.Printer` API. */
  function new(tabString:String = "\t"): Void

  /** Use `Printer.printAccess(access:Access):String` in the `haxe.macro.Printer` API. */
  function printAccess(access:Access): String

  /** Use `Printer.printBinop(op:Binop):String` in the `haxe.macro.Printer` API. */
  function printBinop(op:Binop): String

  /** Use `Printer.printComplexType(ct:ComplexType):String` in the `haxe.macro.Printer` API. */
  function printComplexType(ct:ComplexType): String

  /** Use `Printer.printConstant(c:Constant):String` in the `haxe.macro.Printer` API. */
  function printConstant(c:Constant): String

  /** Use `Printer.printExpr(e:Expr):String` in the `haxe.macro.Printer` API. */
  function printExpr(e:Expr): String

  /** Use `Printer.printExprWithPositions(e:Expr):String` in the `haxe.macro.Printer` API. */
  function printExprWithPositions(e:Expr): String

  /** Use `Printer.printExprs(el:Array<Expr>, sep:String):String` in the `haxe.macro.Printer` API. */
  function printExprs(el:Array<Expr>, sep:String): String

  /** Use `Printer.printField(field:Field):String` in the `haxe.macro.Printer` API. */
  function printField(field:Field): String

  /** Use `Printer.printFormatString(s:String):String` in the `haxe.macro.Printer` API. */
  function printFormatString(s:String): String

  /** Use `Printer.printFunction(func:Function, ?kind:FunctionKind):String` in the `haxe.macro.Printer` API. */
  function printFunction(func:Function, ?kind:FunctionKind): String

  /** Use `Printer.printFunctionArg(arg:FunctionArg):String` in the `haxe.macro.Printer` API. */
  function printFunctionArg(arg:FunctionArg): String

  /** Use `Printer.printMetadata(meta:MetadataEntry):String` in the `haxe.macro.Printer` API. */
  function printMetadata(meta:MetadataEntry): String

  /** Use `Printer.printObjectField(of:ObjectField):String` in the `haxe.macro.Printer` API. */
  function printObjectField(of:ObjectField): String

  /** Use `Printer.printObjectFieldKey(of:ObjectField):String` in the `haxe.macro.Printer` API. */
  function printObjectFieldKey(of:ObjectField): String

  /** Use `Printer.printString(s:String):String` in the `haxe.macro.Printer` API. */
  function printString(s:String): String

  /** Use `Printer.printTypeDefinition(t:TypeDefinition, printPackage:Bool = true):String` in the `haxe.macro.Printer` API. */
  function printTypeDefinition(t:TypeDefinition, printPackage:Bool = true): String

  /** Use `Printer.printTypeParam(param:TypeParam):String` in the `haxe.macro.Printer` API. */
  function printTypeParam(param:TypeParam): String

  /** Use `Printer.printTypeParamDecl(tpd:TypeParamDecl):String` in the `haxe.macro.Printer` API. */
  function printTypeParamDecl(tpd:TypeParamDecl): String

  /** Use `Printer.printTypePath(tp:TypePath):String` in the `haxe.macro.Printer` API. */
  function printTypePath(tp:TypePath): String

  /** Use `Printer.printUnop(op:Unop):String` in the `haxe.macro.Printer` API. */
  function printUnop(op:Unop): String

  /** Use `Printer.printVar(v:Var):String` in the `haxe.macro.Printer` API. */
  function printVar(v:Var): String

}
