import haxe.rtti.CType.TypeTree;

/** The tree types of the runtime type. */
enum TypeTree {

  /** Construct a `TypeTree` value with `TPackage(name:String, full:String, subs:Array<TypeTree>)`. */
  TPackage(name:String, full:String, subs:Array<TypeTree>);

  /** Construct a `TypeTree` value with `TClassdecl(c:Classdef)`. */
  TClassdecl(c:Classdef);

  /** Construct a `TypeTree` value with `TEnumdecl(e:Enumdef)`. */
  TEnumdecl(e:Enumdef);

  /** Construct a `TypeTree` value with `TTypedecl(t:Typedef)`. */
  TTypedecl(t:Typedef);

  /** Construct a `TypeTree` value with `TAbstractdecl(a:Abstractdef)`. */
  TAbstractdecl(a:Abstractdef);

}
