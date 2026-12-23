import haxe.macro.Expr.Access;

/** Represents an access modifier. */
enum Access {

  /** Public access modifier, grants access from anywhere. */
  APublic;

  /** Private access modifier, grants access to class and its sub-classes only. */
  APrivate;

  /** Static access modifier. */
  AStatic;

  /** Override access modifier. */
  AOverride;

  /** Dynamic (re-)bindable access modifier. */
  ADynamic;

  /** Inline access modifier. Allows expressions to be directly inserted in place of calls to them. */
  AInline;

  /** Macro access modifier. Allows expression macro functions. These are normal functions which are executed as soon as they are typed. */
  AMacro;

  /** Final access modifier. For functions, they can not be overridden. For variables, it means they can be assigned to only once. */
  AFinal;

  /** Extern access modifier. */
  AExtern;

  /** Abstract access modifier. */
  AAbstract;

  /** Overload access modifier. */
  AOverload;

}
