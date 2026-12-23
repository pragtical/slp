/**
 * Async generator function interface. Members include `length`, `name` and `prototype`.
 */
declare class AsyncGeneratorFunction {

  /**
   * Construct an instance with `new AsyncGeneratorFunction(args)`.
   *
   * Creates a new AsyncGenerator object.
   * @param args A list of arguments the function accepts.
   */
  constructor(...args: any[]);

  /**
   * The length of the arguments.
   */
  length: number;

  /**
   * Returns the name of the function.
   */
  name: string;

  /**
   * A reference to the prototype.
   */
  prototype: AsyncGenerator;

  /**
   * Construct an instance with `new AsyncGeneratorFunction(args)`.
   *
   * Creates a new AsyncGenerator function.
   * @param args A list of arguments the function accepts.
   */
  constructor(...args: string[]);

  /**
   * The length of the arguments.
   */
  static length: number;

  /**
   * Returns the name of the function.
   */
  static name: string;

  /**
   * A reference to the prototype.
   */
  static prototype: AsyncGeneratorFunction;
}
