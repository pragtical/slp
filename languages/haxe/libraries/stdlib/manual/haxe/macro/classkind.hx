import haxe.macro.Type.ClassKind;

/** Represents the kind of a class. */
enum ClassKind {

  /** A normal class. */
  KNormal;

  /** A type parameter class with a set of constraints. */
  KTypeParameter(constraints:Array<Type>);

  /** A class containing module fields. */
  KModuleFields(module:String);

  /** A special kind of class to encode expressions into type parameters. */
  KExpr(expr:Expr);

  /** A @:generic base class. */
  KGeneric;

  /** A concrete @:generic instance, referencing the original class and the applied type parameters. */
  KGenericInstance(cl:Ref<ClassType>, params:Array<Type>);

  /** A special class for haxe.macro.MacroType. */
  KMacroType;

  /** An implementation class of an abstract, i.e. where all its run-time code is. */
  KAbstractImpl(a:Ref<AbstractType>);

  /** A @:genericBuild class */
  KGenericBuild;

}
