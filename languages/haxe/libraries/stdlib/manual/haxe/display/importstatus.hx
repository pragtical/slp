import haxe.display.JsonModuleTypes.ImportStatus;

/** Import `haxe.display.JsonModuleTypes.ImportStatus` to access its members. */
class ImportStatus {

  /** This type is already available with it's unqualified name for one of these reasons: - it's a toplevel type - it's imported with an import in the current module - it's imported in an import.hx file */
  var Imported: ImportStatus = 0

  /** A type with the same name is already imported in the module. The fully qualified name has to be used to access it. */
  var Shadowed: ImportStatus = 2

  /** The type is currently not imported. It can be accessed either with its fully qualified name or by inserting an import. */
  var Unimported: ImportStatus = 1

}
