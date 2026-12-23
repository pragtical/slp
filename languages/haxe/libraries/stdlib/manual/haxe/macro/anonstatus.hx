import haxe.macro.Type.AnonStatus;

/** Represents the kind of the anonymous structure type. */
enum AnonStatus {

  /** A closed structure is considered complete. That is, no further fields can be added to it. */
  AClosed;

  /** An open structure allows having additional fields added to it, which is used during type inference. It is closed upon unification. */
  AOpened;

  /** A const structure is one that appears directly in syntax. It cannot be assigned to a smaller structure type (that is, it does not allow structural sub-typing). */
  AConst;

  /** Represents a structure which extends one or multiple structures defined in tl. */
  AExtend(tl:Ref<Array<Type>>);

  /** A structure that represents the static fields of a class. */
  AClassStatics(t:Ref<ClassType>);

  /** A structure that represents the constructors of an enum. */
  AEnumStatics(t:Ref<EnumType>);

  /** A structure that represents the static fields of an abstract. */
  AAbstractStatics(t:Ref<AbstractType>);

}
