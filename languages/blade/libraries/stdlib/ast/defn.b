import ast.defn

/**
 * base Defn class
 */
class Defn {

  /**
   * Import `ast.defn` and use `defn.file`.
   */
  var file

}

/**
 * Doc Defn representation.
 *
 * @serializable
 */
class DocDefn < Defn {

  /**
   * Import `ast.defn` and use `instance.DocDefn(data)`.
   * @param {Defn|any|nil} data
   * @constructor
   */
  DocDefn(data) {}

}
