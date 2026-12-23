import ast.expr

/**
 * base Expr class
 */
class Expr {

}

/**
 * Binary Expr representation.
 *
 * @serializable
 */
class BinaryExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.BinaryExpr(left, op, right)`.
   * @param {Expr|any|nil} left
   * @param {Expr|any|nil} op
   * @param {Expr|any|nil} right
   * @constructor
   */
  BinaryExpr(left, op, right) {}

}

/**
 * Group Expr representation.
 *
 * @serializable
 */
class GroupExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.GroupExpr(expression)`.
   * @param {Expr|any|nil} expression
   * @constructor
   */
  GroupExpr(expression) {}

}

/**
 * Literal Expr representation.
 *
 * @serializable
 */
class LiteralExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.LiteralExpr(value)`.
   * @param {Expr|any|nil} value
   * @constructor
   */
  LiteralExpr(value) {}

}

/**
 * Identifier Expr representation.
 *
 * @serializable
 */
class IdentifierExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.IdentifierExpr(value)`.
   * @param {Expr|any|nil} value
   * @constructor
   */
  IdentifierExpr(value) {}

}

/**
 * Unary Expr representation.
 *
 * @serializable
 */
class UnaryExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.UnaryExpr(op, right)`.
   * @param {Expr|any|nil} op
   * @param {Expr|any|nil} right
   * @constructor
   */
  UnaryExpr(op, right) {}

}

/**
 * Condition Expr representation.
 *
 * @serializable
 */
class ConditionExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.ConditionExpr(expr, truth, falsy)`.
   * @param {Expr|any|nil} expr
   * @param {Expr|any|nil} truth
   * @param {Expr|any|nil} falsy
   * @constructor
   */
  ConditionExpr(expr, truth, falsy) {}

}

/**
 * Call Expr representation.
 *
 * @serializable
 */
class CallExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.CallExpr(callee, args)`.
   * @param {Expr|any|nil} callee
   * @param {Expr|any|nil} args
   * @constructor
   */
  CallExpr(callee, args) {}

}

/**
 * Get Expr representation.
 *
 * @serializable
 */
class GetExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.GetExpr(expr, name)`.
   * @param {Expr|any|nil} expr
   * @param {Expr|any|nil} name
   * @constructor
   */
  GetExpr(expr, name) {}

}

/**
 * Set Expr representation.
 *
 * @serializable
 */
class SetExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.SetExpr(expr, name, value)`.
   * @param {Expr|any|nil} expr
   * @param {Expr|any|nil} name
   * @param {Expr|any|nil} value
   * @constructor
   */
  SetExpr(expr, name, value) {}

}

/**
 * Index Expr representation.
 *
 * @serializable
 */
class IndexExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.IndexExpr(args)`.
   * @param {Expr|any|nil} args
   * @constructor
   */
  IndexExpr(args) {}

}

/**
 * List Expr representation.
 *
 * @serializable
 */
class ListExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.ListExpr(items)`.
   * @param {Expr|any|nil} items
   * @constructor
   */
  ListExpr(items) {}

}

/**
 * Dict Expr representation.
 *
 * @serializable
 */
class DictExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.DictExpr(keys, values)`.
   * @param {Expr|any|nil} keys
   * @param {Expr|any|nil} values
   * @constructor
   */
  DictExpr(keys, values) {}

}

/**
 * Interpolation Expr representation.
 *
 * @serializable
 */
class InterpolationExpr < Expr {

  /**
   * Import `ast.expr` and use `instance.InterpolationExpr(data)`.
   * @param {Expr|any|nil} data
   * @constructor
   */
  InterpolationExpr(data) {}

}
