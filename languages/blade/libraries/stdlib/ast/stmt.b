import ast.stmt

/**
 * base Stmt class
 */
class Stmt {

}

/**
 * Echo Stmt representation.
 *
 * @serializable
 */
class EchoStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.EchoStmt(value)`.
   * @param {Stmt|any|nil} value
   * @constructor
   */
  EchoStmt(value) {}

}

/**
 * Expr Stmt representation.
 *
 * @serializable
 */
class ExprStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.ExprStmt(expr)`.
   * @param {Stmt|any|nil} expr
   * @constructor
   */
  ExprStmt(expr) {}

}

/**
 * If Stmt representation.
 *
 * @serializable
 */
class IfStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.IfStmt(condition, truth, falsy)`.
   * @param {Stmt|any|nil} condition
   * @param {Stmt|any|nil} truth
   * @param {Stmt|any|nil} falsy
   * @constructor
   */
  IfStmt(condition, truth, falsy) {}

}

/**
 * Iter Stmt representation.
 *
 * @serializable
 */
class IterStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.IterStmt(declaration, condition, iterator, body)`.
   * @param {Stmt|any|nil} declaration
   * @param {Stmt|any|nil} condition
   * @param {Stmt|any|nil} iterator
   * @param {Stmt|any|nil} body
   * @constructor
   */
  IterStmt(declaration, condition, iterator, body) {}

}

/**
 * While Stmt representation.
 *
 * @serializable
 */
class WhileStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.WhileStmt(condition, body)`.
   * @param {Stmt|any|nil} condition
   * @param {Stmt|any|nil} body
   * @constructor
   */
  WhileStmt(condition, body) {}

}

/**
 * DoWhile Stmt representation.
 *
 * @serializable
 */
class DoWhileStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.DoWhileStmt(body, condition)`.
   * @param {Stmt|any|nil} body
   * @param {Stmt|any|nil} condition
   * @constructor
   */
  DoWhileStmt(body, condition) {}

}

/**
 * For Stmt representation.
 *
 * @serializable
 */
class ForStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.ForStmt(vars, iterable, body)`.
   * @param {Stmt|any|nil} vars
   * @param {Stmt|any|nil} iterable
   * @param {Stmt|any|nil} body
   * @constructor
   */
  ForStmt(vars, iterable, body) {}

}

/**
 * Continue Stmt representation.
 *
 * @serializable
 */
class ContinueStmt < Stmt {

}

/**
 * Break Stmt representation.
 *
 * @serializable
 */
class BreakStmt < Stmt {

}

/**
 * Raise Stmt representation.
 *
 * @serializable
 */
class RaiseStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.RaiseStmt(exception)`.
   * @param {Stmt|any|nil} exception
   * @constructor
   */
  RaiseStmt(exception) {}

}

/**
 * Return Stmt representation.
 *
 * @serializable
 */
class ReturnStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.ReturnStmt(value)`.
   * @param {Stmt|any|nil} value
   * @constructor
   */
  ReturnStmt(value) {}

}

/**
 * Assert Stmt representation.
 *
 * @serializable
 */
class AssertStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.AssertStmt(expr, message)`.
   * @param {Stmt|any|nil} expr
   * @param {Stmt|any|nil} message
   * @constructor
   */
  AssertStmt(expr, message) {}

}

/**
 * Using Stmt representation.
 *
 * @serializable
 */
class UsingStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.UsingStmt(expr, cases, default_case)`.
   * @param {Stmt|any|nil} expr
   * @param {Stmt|any|nil} cases
   * @param {Stmt|any|nil} default_case
   * @constructor
   */
  UsingStmt(expr, cases, default_case) {}

}

/**
 * Import Stmt representation.
 *
 * @serializable
 */
class ImportStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.ImportStmt(path, elements)`.
   * @param {Stmt|any|nil} path
   * @param {Stmt|any|nil} elements
   * @constructor
   */
  ImportStmt(path, elements) {}

}

/**
 * Catch Stmt representation.
 *
 * @serializable
 */
class CatchStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.CatchStmt(body, var_name)`.
   * @param {Stmt|any|nil} body
   * @param {Stmt|any|nil} var_name
   * @constructor
   */
  CatchStmt(body, var_name) {}

}

/**
 * Comment Stmt representation.
 *
 * @serializable
 */
class CommentStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.CommentStmt(data)`.
   * @param {Stmt|any|nil} data
   * @constructor
   */
  CommentStmt(data) {}

}

/**
 * Block Stmt representation.
 *
 * @serializable
 */
class BlockStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.BlockStmt(body)`.
   * @param {Stmt|any|nil} body
   * @constructor
   */
  BlockStmt(body) {}

}

/**
 * Assign Stmt representation.
 *
 * @serializable
 */
class AssignStmt < Stmt {

  /**
   * Import `ast.stmt` and use `instance.AssignStmt(expr, type, value)`.
   * @param {Stmt|any|nil} expr
   * @param {Stmt|any|nil} type
   * @param {Stmt|any|nil} value
   * @constructor
   */
  AssignStmt(expr, type, value) {}

}
