import haxe.macro.Expr.ExprDef;

/** Represents the kind of a node in the AST. */
enum ExprDef {

  /** A constant. */
  EConst(c:Constant);

  /** Array access e1[e2]. */
  EArray(e1:Expr, e2:Expr);

  /** Binary operator e1 op e2. */
  EBinop(op:Binop, e1:Expr, e2:Expr);

  /** Field access on e.field. */
  EField(e:Expr, field:String, kind:EFieldKind);

  /** Parentheses (e). */
  EParenthesis(e:Expr);

  /** An object declaration. */
  EObjectDecl(fields:Array<ObjectField>);

  /** An array declaration [el]. */
  EArrayDecl(values:Array<Expr>);

  /** A call e(params). */
  ECall(e:Expr, params:Array<Expr>);

  /** A constructor call new t(params). */
  ENew(t:TypePath, params:Array<Expr>);

  /** An unary operator op on e: */
  EUnop(op:Unop, postFix:Bool, e:Expr);

  /** Variable declarations. */
  EVars(vars:Array<Var>);

  /** A function declaration. */
  EFunction(kind:Null<FunctionKind>, f:Function);

  /** A block of expressions {exprs}. */
  EBlock(exprs:Array<Expr>);

  /** A for expression. */
  EFor(it:Expr, expr:Expr);

  /** An if (econd) eif or if (econd) eif else eelse expression. */
  EIf(econd:Expr, eif:Expr, eelse:Null<Expr>);

  /** Represents a while expression. */
  EWhile(econd:Expr, e:Expr, normalWhile:Bool);

  /** Represents a switch expression with related cases and an optional. default case if edef != null. */
  ESwitch(e:Expr, cases:Array<Case>, edef:Null<Expr>);

  /** Represents a try-expression with related catches. */
  ETry(e:Expr, catches:Array<Catch>);

  /** A return or return e expression. */
  EReturn(e:Null<Expr>);

  /** A break expression. */
  EBreak;

  /** A continue expression. */
  EContinue;

  /** An untyped e source code. */
  EUntyped(e:Expr);

  /** A throw e expression. */
  EThrow(e:Expr);

  /** A cast e or cast (e, m) expression. */
  ECast(e:Expr, t:Null<ComplexType>);

  /** Used internally to provide completion. */
  EDisplay(e:Expr, displayKind:DisplayKind);

  /** A (econd) ? eif : eelse expression. */
  ETernary(econd:Expr, eif:Expr, eelse:Expr);

  /** A (e:t) expression. */
  ECheckType(e:Expr, t:ComplexType);

  /** A @m e expression. */
  EMeta(s:MetadataEntry, e:Expr);

  /** An expr is Type expression. */
  EIs(e:Expr, t:ComplexType);

}
