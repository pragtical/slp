import java.lang.invoke.StringConcatFactory;

/**
 * Methods to facilitate the creation of String concatenation methods, that can be used to efficiently concatenate a known number of arguments of known types, possibly after type adaptation and partial evaluation of arguments.
 */
public class StringConcatFactory {

  /**
   * Facilitates the creation of optimized String concatenation methods, that can be used to efficiently concatenate a known number of arguments of known types, possibly after type adaptation and partial evaluation of arguments.
   * @param lookup Represents a lookup context with the accessibility privileges of the caller. Specifically, the lookup context must have `full privilege access`. When used with `invokedynamic`, this is stacked automatically by the VM.
   * @param name The name of the method to implement. This name is arbitrary, and has no meaning for this linkage method. When used with `invokedynamic`, this is provided by the `NameAndType` of the `InvokeDynamic` structure and is stacked automatically by the VM.
   * @return a CallSite whose target can be used to perform String concatenation, with dynamic concatenation arguments described by the given `concatType`.
   * @throws StringConcatException If any of the linkage invariants described here are violated, or the lookup context does not have private access privileges.
   * @throws NullPointerException If any of the incoming arguments is null. This will never happen when a bootstrap method is called with invokedynamic.
   */
  public static CallSite makeConcat(MethodHandles.Lookup lookup, String name, MethodType concatType);

  /**
   * Facilitates the creation of optimized String concatenation methods, that can be used to efficiently concatenate a known number of arguments of known types, possibly after type adaptation and partial evaluation of arguments.
   * @param lookup Represents a lookup context with the accessibility privileges of the caller. Specifically, the lookup context must have `full privilege access`. When used with `invokedynamic`, this is stacked automatically by the VM.
   * @param name The name of the method to implement. This name is arbitrary, and has no meaning for this linkage method. When used with `invokedynamic`, this is provided by the `NameAndType` of the `InvokeDynamic` structure and is stacked automatically by the VM.
   * @param recipe Concatenation recipe, described above.
   * @param constants A vararg parameter representing the constants passed to the linkage method.
   * @return a CallSite whose target can be used to perform String concatenation, with dynamic concatenation arguments described by the given `concatType`.
   * @throws StringConcatException If any of the linkage invariants described here are violated, or the lookup context does not have private access privileges.
   * @throws NullPointerException If any of the incoming arguments is null, or any constant in `recipe` is null. This will never happen when a bootstrap method is called with invokedynamic.
   */
  public static CallSite makeConcatWithConstants(MethodHandles.Lookup lookup, String name, MethodType concatType, String recipe, Object... constants);
}
