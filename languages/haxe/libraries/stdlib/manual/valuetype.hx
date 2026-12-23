import Type.ValueType;

/** The different possible runtime types of a value. */
enum ValueType {

  /** Match the `TNull` case of `ValueType` in a switch expression. */
  TNull;

  /** Match the `TInt` case of `ValueType` in a switch expression. */
  TInt;

  /** Match the `TFloat` case of `ValueType` in a switch expression. */
  TFloat;

  /** Match the `TBool` case of `ValueType` in a switch expression. */
  TBool;

  /** Match the `TObject` case of `ValueType` in a switch expression. */
  TObject;

  /** Match the `TFunction` case of `ValueType` in a switch expression. */
  TFunction;

  /** Construct a `ValueType` value with `TClass(c:Class<Dynamic>)`. */
  TClass(c:Class<Dynamic>);

  /** Construct a `ValueType` value with `TEnum(e:Enum<Dynamic>)`. */
  TEnum(e:Enum<Dynamic>);

  /** Match the `TUnknown` case of `ValueType` in a switch expression. */
  TUnknown;

}
