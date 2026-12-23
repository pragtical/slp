import haxe.rtti.CType;

/** The runtime member types. */
enum CType {

  /** Match the `CUnknown` case of `CType` in a switch expression. */
  CUnknown;

  /** Construct a `CType` value with `CEnum(name:Path, params:Array<CType>)`. */
  CEnum(name:Path, params:Array<CType>);

  /** Construct a `CType` value with `CClass(name:Path, params:Array<CType>)`. */
  CClass(name:Path, params:Array<CType>);

  /** Construct a `CType` value with `CTypedef(name:Path, params:Array<CType>)`. */
  CTypedef(name:Path, params:Array<CType>);

  /** Construct a `CType` value with `CFunction(args:Array<FunctionArgument>, ret:CType)`. */
  CFunction(args:Array<FunctionArgument>, ret:CType);

  /** Construct a `CType` value with `CAnonymous(fields:Array<ClassField>)`. */
  CAnonymous(fields:Array<ClassField>);

  /** Construct a `CType` value with `CDynamic(t:CType)`. */
  CDynamic(t:CType);

  /** Construct a `CType` value with `CAbstract(name:Path, params:Array<CType>)`. */
  CAbstract(name:Path, params:Array<CType>);

}
