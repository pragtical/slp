import haxe.macro.Expr.TypeDefKind;

/** Represents a type definition kind. */
enum TypeDefKind {

  /** Represents an enum kind. */
  TDEnum;

  /** Represents a structure kind. */
  TDStructure;

  /** Represents a class kind. */
  TDClass(superClass:Null<TypePath>, interfaces:Array<TypePath>, isInterface:Bool, isFinal:Bool, isAbstract:Bool);

  /** Represents an alias/typedef kind. */
  TDAlias(t:ComplexType);

  /** Represents an abstract kind. */
  TDAbstract(tthis:Null<ComplexType>, flags:Array<AbstractFlag>, from:Array<ComplexType>, to:Array<ComplexType>);

  /** Represents a module-level field. */
  TDField(kind:FieldType, access:Array<Access>);

}
