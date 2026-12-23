import haxe.macro.Type.ModuleType;

/** Represents a module type. These are the types that can be declared in a Haxe module and which are passed to the generators (except TTypeDecl). */
enum ModuleType {

  /** Use `ModuleType.TClassDecl(c:Ref<ClassType>)` in the `haxe.macro.Type.ModuleType` API. */
  TClassDecl(c:Ref<ClassType>);

  /** Use `ModuleType.TEnumDecl(e:Ref<EnumType>)` in the `haxe.macro.Type.ModuleType` API. */
  TEnumDecl(e:Ref<EnumType>);

  /** A typedef. */
  TTypeDecl(t:Ref<DefType>);

  /** An abstract. */
  TAbstract(a:Ref<AbstractType>);

}
