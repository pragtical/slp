import ast.decl

/**
 * base Decl class
 */
class Decl {

  /**
   * Import `ast.decl` and use `decl.doc`.
   */
  var doc

  /**
   * Import `ast.decl` and use `decl.file`.
   */
  var file

}

/**
 * Var Decl representation.
 *
 * @serializable
 */
class VarDecl < Decl {

  /**
   * Import `ast.decl` and use `instance.VarDecl(name, value)`.
   * @param {Decl|any|nil} name
   * @param {Decl|any|nil} value
   * @constructor
   */
  VarDecl(name, value) {}

}

/**
 * Function Decl representation.
 *
 * @serializable
 */
class FunctionDecl < Decl {

  /**
   * Import `ast.decl` and use `instance.FunctionDecl(name, params, body)`.
   * @param {Decl|any|nil} name
   * @param {Decl|any|nil} params
   * @param {Decl|any|nil} body
   * @constructor
   */
  FunctionDecl(name, params, body) {}

}

/**
 * Method Decl representation.
 *
 * @serializable
 */
class MethodDecl < Decl {

  /**
   * Import `ast.decl` and use `instance.MethodDecl(name, params, body, is_static)`.
   * @param {Decl|any|nil} name
   * @param {Decl|any|nil} params
   * @param {Decl|any|nil} body
   * @param {Decl|any|nil} is_static
   * @constructor
   */
  MethodDecl(name, params, body, is_static) {}

}

/**
 * Property Decl representation.
 *
 * @serializable
 */
class PropertyDecl < Decl {

  /**
   * Import `ast.decl` and use `instance.PropertyDecl(name, value, is_static)`.
   * @param {Decl|any|nil} name
   * @param {Decl|any|nil} value
   * @param {Decl|any|nil} is_static
   * @constructor
   */
  PropertyDecl(name, value, is_static) {}

}

/**
 * Class Decl representation.
 *
 * @serializable
 */
class ClassDecl < Decl {

  /**
   * Import `ast.decl` and use `instance.ClassDecl(name, superclass, properties, methods, operators)`.
   * @param {Decl|any|nil} name
   * @param {Decl|any|nil} superclass
   * @param {Decl|any|nil} properties
   * @param {Decl|any|nil} methods
   * @param {Decl|any|nil} operators
   * @constructor
   */
  ClassDecl(name, superclass, properties, methods, operators) {}

}
