import haxe.macro.Type.FieldAccess;

/** Represents the kind of field access in the typed AST. */
enum FieldAccess {

  /** Access of field cf on a class instance c with type parameters params. */
  FInstance(c:Ref<ClassType>, params:Array<Type>, cf:Ref<ClassField>);

  /** Static access of a field cf on a class c. */
  FStatic(c:Ref<ClassType>, cf:Ref<ClassField>);

  /** Access of field cf on an anonymous structure. */
  FAnon(cf:Ref<ClassField>);

  /** Dynamic field access of a field named s. */
  FDynamic(s:String);

  /** Closure field access of field cf on a class instance c with type parameters params. */
  FClosure(c:Null<{params:Array<Type>, c:Ref<ClassType>}>, cf:Ref<ClassField>);

  /** Field access to an enum constructor ef of enum e. */
  FEnum(e:Ref<EnumType>, ef:EnumField);

}
