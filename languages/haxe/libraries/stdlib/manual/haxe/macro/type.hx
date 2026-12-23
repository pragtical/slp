import haxe.macro.Type;

/** Represents a type. */
enum Type {

  /** Represents a monomorph. */
  TMono(t:Ref<Null<Type>>);

  /** Represents an enum instance. */
  TEnum(t:Ref<EnumType>, params:Array<Type>);

  /** Represents a class instance. */
  TInst(t:Ref<ClassType>, params:Array<Type>);

  /** Represents a typedef. */
  TType(t:Ref<DefType>, params:Array<Type>);

  /** Represents a function type. */
  TFun(args:Array<{t:Type, opt:Bool, name:String}>, ret:Type);

  /** Represents an anonymous structure type. */
  TAnonymous(a:Ref<AnonType>);

  /** Represents Dynamic. */
  TDynamic(t:Null<Type>);

  /** Used internally by the compiler to delay some typing. */
  TLazy(f:() -> Type);

  /** Represents an abstract type. */
  TAbstract(t:Ref<AbstractType>, params:Array<Type>);

}
