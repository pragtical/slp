/**
 * Compile and instantiate WebAssembly modules. Await the promise before reading the instance exports.
 */
declare namespace WebAssembly {

  /**
   * The **`WebAssembly.CompileError`** object indicates an error during WebAssembly decoding or validation.
   */
  interface CompileError {
  }

  /**
   * Use `new WebAssembly.CompileError(...)` to construct an instance. Check runtime support first.
   */
  const CompileError: { prototype: CompileError; new (message?: string): CompileError; (message?: string): CompileError; };

  /**
   * The **`WebAssembly.Exception`** object represents a runtime exception thrown from WebAssembly to JavaScript, or thrown from JavaScript to a WebAssembly exception handler.
   */
  interface Exception {

    /**
     * The read-only **`stack`** property of an object instance of type WebAssembly.Exception may contain a stack trace.
     */
    stack: string | undefined;

    /**
     * The **`getArg()`** prototype method of the Exception object can be used to get the value of a specified item in the exception's data arguments.
     */
    getArg(exceptionTag: Tag, index: number): any;

    /**
     * The **`is()`** prototype method of the Exception object can be used to test if the Exception matches a given tag.
     */
    is(exceptionTag: Tag): boolean;
  }

  /**
   * Use `new WebAssembly.Exception(...)` to construct an instance. Check runtime support first.
   */
  const Exception: { prototype: Exception; new (exceptionTag: Tag, payload: any[], options?: ExceptionOptions): Exception; };

  /**
   * A **`WebAssembly.Global`** object represents a global variable instance, accessible from both JavaScript and importable/exportable across one or more WebAssembly.Module instances. This allows dynamic linking of multiple modules.
   */
  interface Global {

    /**
     * Use `WebAssembly.Global.value` with the WebAssembly API. Its type is `ValueTypeMap[T]`.
     */
    value: ValueTypeMap[T];

    /**
     * Use `WebAssembly.Global.valueOf` with the WebAssembly API. The call returns `ValueTypeMap[T]`.
     */
    valueOf(): ValueTypeMap[T];
  }

  /**
   * Use `new WebAssembly.Global(...)` to construct an instance. Check runtime support first.
   */
  const Global: { prototype: Global; new <T extends ValueType = ValueType>(descriptor: GlobalDescriptor<T>, v?: ValueTypeMap[T]): Global<T>; };

  /**
   * A **`WebAssembly.Instance`** object is a stateful, executable instance of a WebAssembly.Module. Instance objects contain all the Exported WebAssembly functions that allow calling into WebAssembly code from JavaScript.
   */
  interface Instance {

    /**
     * The **`exports`** read-only property of the WebAssembly.Instance object prototype returns an object containing as its members all the functions exported from the WebAssembly module instance, to allow them to be accessed and used by JavaScript.
     */
    exports: Exports;
  }

  /**
   * Use `new WebAssembly.Instance(...)` to construct an instance. Check runtime support first.
   */
  const Instance: { prototype: Instance; new (module: Module, importObject?: Imports): Instance; };

  /**
   * The **`WebAssembly.LinkError`** object indicates an error during module instantiation (besides traps from the start function).
   */
  interface LinkError {
  }

  /**
   * Use `new WebAssembly.LinkError(...)` to construct an instance. Check runtime support first.
   */
  const LinkError: { prototype: LinkError; new (message?: string): LinkError; (message?: string): LinkError; };

  /**
   * The **`WebAssembly.Memory`** object is a resizable ArrayBuffer or SharedArrayBuffer that holds raw bytes of memory accessed by a WebAssembly.Instance.
   */
  interface Memory {

    /**
     * The read-only **`buffer`** prototype property of the WebAssembly.Memory object returns the buffer contained in the memory. Depending on whether or not the memory was constructed with shared: true, the buffer is either an ArrayBuffer or a SharedArrayBuffer.
     */
    buffer: ArrayBuffer;

    /**
     * The **`grow()`** prototype method of the WebAssembly.Memory object increases the size of the memory instance by a specified number of WebAssembly pages.
     */
    grow(delta: AddressValue): AddressValue;

    /**
     * Use `WebAssembly.Memory.toFixedLengthBuffer` with the WebAssembly API. The call returns `ArrayBuffer`.
     */
    toFixedLengthBuffer(): ArrayBuffer;

    /**
     * Use `WebAssembly.Memory.toResizableBuffer` with the WebAssembly API. The call returns `ArrayBuffer`.
     */
    toResizableBuffer(): ArrayBuffer;
  }

  /**
   * Use `new WebAssembly.Memory(...)` to construct an instance. Check runtime support first.
   */
  const Memory: { prototype: Memory; new (descriptor: MemoryDescriptor): Memory; };

  /**
   * A **`WebAssembly.Module`** object contains stateless WebAssembly code that has already been compiled by the browser — this can be efficiently shared with Workers, and instantiated multiple times.
   */
  interface Module {
  }

  /**
   * Use `new WebAssembly.Module(...)` to construct an instance. Check runtime support first.
   */
  const Module: { prototype: Module; new (bytes: BufferSource, options?: WebAssemblyCompileOptions): Module; customSections(moduleObject: Module, sectionName: string): ArrayBuffer[]; exports(moduleObject: Module): ModuleExportDescriptor[]; imports(moduleObject: Module): ModuleImportDescriptor[]; };

  /**
   * The **`WebAssembly.RuntimeError`** object is the error type that is thrown whenever WebAssembly specifies a trap.
   */
  interface RuntimeError {
  }

  /**
   * Use `new WebAssembly.RuntimeError(...)` to construct an instance. Check runtime support first.
   */
  const RuntimeError: { prototype: RuntimeError; new (message?: string): RuntimeError; (message?: string): RuntimeError; };

  /**
   * The **`WebAssembly.Table`** object is a JavaScript wrapper object — an array-like structure representing a WebAssembly table, which stores homogeneous references. A table created by JavaScript or in WebAssembly code will be accessible and mutable from both JavaScript and WebAssembly.
   */
  interface Table {

    /**
     * The read-only **`length`** prototype property of the WebAssembly.Table object returns the length of the table, i.e., the number of elements in the table.
     */
    length: AddressValue;

    /**
     * The **`get()`** prototype method of the WebAssembly.Table() object retrieves the element stored at a given index.
     */
    get(index: AddressValue): any;

    /**
     * The **`grow()`** prototype method of the WebAssembly.Table object increases the size of the Table instance by a specified number of elements, filled with the provided value.
     */
    grow(delta: AddressValue, value?: any): AddressValue;

    /**
     * The **`set()`** prototype method of the WebAssembly.Table object mutates a reference stored at a given index to a different value.
     */
    set(index: AddressValue, value?: any): void;
  }

  /**
   * Use `new WebAssembly.Table(...)` to construct an instance. Check runtime support first.
   */
  const Table: { prototype: Table; new (descriptor: TableDescriptor, value?: any): Table; };

  /**
   * The **`WebAssembly.Tag`** object defines a type of a WebAssembly exception that can be thrown to/from WebAssembly code.
   */
  interface Tag {
  }

  /**
   * Use `new WebAssembly.Tag(...)` to construct an instance. Check runtime support first.
   */
  const Tag: { prototype: Tag; new (type: TagType): Tag; };

  /**
   * Interface for `WebAssembly.ExceptionOptions` values. Access the members on an instance.
   */
  interface ExceptionOptions {

    /**
     * Use `WebAssembly.ExceptionOptions.traceStack` with the WebAssembly API. Its type is `boolean`.
     */
    traceStack: boolean;
  }

  /**
   * Interface for `WebAssembly.GlobalDescriptor` values. Access the members on an instance.
   */
  interface GlobalDescriptor {

    /**
     * Use `WebAssembly.GlobalDescriptor.mutable` with the WebAssembly API. Its type is `boolean`.
     */
    mutable: boolean;

    /**
     * Use `WebAssembly.GlobalDescriptor.value` with the WebAssembly API. Its type is `T`.
     */
    value: T;
  }

  /**
   * Interface for `WebAssembly.MemoryDescriptor` values. Access the members on an instance.
   */
  interface MemoryDescriptor {

    /**
     * Use `WebAssembly.MemoryDescriptor.address` with the WebAssembly API. Its type is `AddressType`.
     */
    address: AddressType;

    /**
     * Use `WebAssembly.MemoryDescriptor.initial` with the WebAssembly API. Its type is `AddressValue`.
     */
    initial: AddressValue;

    /**
     * Use `WebAssembly.MemoryDescriptor.maximum` with the WebAssembly API. Its type is `AddressValue`.
     */
    maximum: AddressValue;

    /**
     * Use `WebAssembly.MemoryDescriptor.shared` with the WebAssembly API. Its type is `boolean`.
     */
    shared: boolean;
  }

  /**
   * Interface for `WebAssembly.ModuleExportDescriptor` values. Access the members on an instance.
   */
  interface ModuleExportDescriptor {

    /**
     * Use `WebAssembly.ModuleExportDescriptor.kind` with the WebAssembly API. Its type is `ImportExportKind`.
     */
    kind: ImportExportKind;

    /**
     * Use `WebAssembly.ModuleExportDescriptor.name` with the WebAssembly API. Its type is `string`.
     */
    name: string;
  }

  /**
   * Interface for `WebAssembly.ModuleImportDescriptor` values. Access the members on an instance.
   */
  interface ModuleImportDescriptor {

    /**
     * Use `WebAssembly.ModuleImportDescriptor.kind` with the WebAssembly API. Its type is `ImportExportKind`.
     */
    kind: ImportExportKind;

    /**
     * Use `WebAssembly.ModuleImportDescriptor.module` with the WebAssembly API. Its type is `string`.
     */
    module: string;

    /**
     * Use `WebAssembly.ModuleImportDescriptor.name` with the WebAssembly API. Its type is `string`.
     */
    name: string;
  }

  /**
   * Interface for `WebAssembly.TableDescriptor` values. Access the members on an instance.
   */
  interface TableDescriptor {

    /**
     * Use `WebAssembly.TableDescriptor.address` with the WebAssembly API. Its type is `AddressType`.
     */
    address: AddressType;

    /**
     * Use `WebAssembly.TableDescriptor.element` with the WebAssembly API. Its type is `TableKind`.
     */
    element: TableKind;

    /**
     * Use `WebAssembly.TableDescriptor.initial` with the WebAssembly API. Its type is `AddressValue`.
     */
    initial: AddressValue;

    /**
     * Use `WebAssembly.TableDescriptor.maximum` with the WebAssembly API. Its type is `AddressValue`.
     */
    maximum: AddressValue;
  }

  /**
   * Interface for `WebAssembly.TagType` values. Access the members on an instance.
   */
  interface TagType {

    /**
     * Use `WebAssembly.TagType.parameters` with the WebAssembly API. Its type is `ValueType[]`.
     */
    parameters: ValueType[];
  }

  /**
   * Interface for `WebAssembly.ValueTypeMap` values. Access the members on an instance.
   */
  interface ValueTypeMap {

    /**
     * Use `WebAssembly.ValueTypeMap.anyfunc` with the WebAssembly API. Its type is `Function`.
     */
    anyfunc: Function;

    /**
     * Use `WebAssembly.ValueTypeMap.externref` with the WebAssembly API. Its type is `any`.
     */
    externref: any;

    /**
     * Use `WebAssembly.ValueTypeMap.f32` with the WebAssembly API. Its type is `number`.
     */
    f32: number;

    /**
     * Use `WebAssembly.ValueTypeMap.f64` with the WebAssembly API. Its type is `number`.
     */
    f64: number;

    /**
     * Use `WebAssembly.ValueTypeMap.i32` with the WebAssembly API. Its type is `number`.
     */
    i32: number;

    /**
     * Use `WebAssembly.ValueTypeMap.i64` with the WebAssembly API. Its type is `bigint`.
     */
    i64: bigint;

    /**
     * Use `WebAssembly.ValueTypeMap.v128` with the WebAssembly API. Its type is `never`.
     */
    v128: never;
  }

  /**
   * Interface for `WebAssembly.WebAssemblyCompileOptions` values. Access the members on an instance.
   */
  interface WebAssemblyCompileOptions {

    /**
     * Use `WebAssembly.WebAssemblyCompileOptions.builtins` with the WebAssembly API. Its type is `string[]`.
     */
    builtins: string[];

    /**
     * Use `WebAssembly.WebAssemblyCompileOptions.importedStringConstants` with the WebAssembly API. Its type is `string | null`.
     */
    importedStringConstants: string | null;
  }

  /**
   * Interface for `WebAssembly.WebAssemblyInstantiatedSource` values. Access the members on an instance.
   */
  interface WebAssemblyInstantiatedSource {

    /**
     * Use `WebAssembly.WebAssemblyInstantiatedSource.instance` with the WebAssembly API. Its type is `Instance`.
     */
    instance: Instance;

    /**
     * Use `WebAssembly.WebAssemblyInstantiatedSource.module` with the WebAssembly API. Its type is `Module`.
     */
    module: Module;
  }

  /**
   * Use `WebAssembly.JSTag` to identify JavaScript exceptions caught inside WebAssembly.
   */
  const JSTag: Tag;

  /**
   * Use `WebAssembly.compile` with the WebAssembly API. The call returns `Promise<Module>`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/WebAssembly/Reference/JavaScript_interface/compile_static)
   */
  function compile(bytes: BufferSource, options?: WebAssemblyCompileOptions): Promise<Module>;

  /**
   * Use `WebAssembly.compileStreaming` with the WebAssembly API. The call returns `Promise<Module>`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/WebAssembly/Reference/JavaScript_interface/compileStreaming_static)
   */
  function compileStreaming(source: Response | PromiseLike<Response>, options?: WebAssemblyCompileOptions): Promise<Module>;

  /**
   * Use `WebAssembly.instantiate` with the WebAssembly API. The call returns `Promise<WebAssemblyInstantiatedSource>`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/WebAssembly/Reference/JavaScript_interface/instantiate_static)
   */
  function instantiate(bytes: BufferSource, importObject?: Imports, options?: WebAssemblyCompileOptions): Promise<WebAssemblyInstantiatedSource>;

  /**
   * Use `WebAssembly.instantiate` with the WebAssembly API. The call returns `Promise<Instance>`.
   */
  function instantiate(moduleObject: Module, importObject?: Imports): Promise<Instance>;

  /**
   * Use `WebAssembly.instantiateStreaming` with the WebAssembly API. The call returns `Promise<WebAssemblyInstantiatedSource>`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/WebAssembly/Reference/JavaScript_interface/instantiateStreaming_static)
   */
  function instantiateStreaming(source: Response | PromiseLike<Response>, importObject?: Imports, options?: WebAssemblyCompileOptions): Promise<WebAssemblyInstantiatedSource>;

  /**
   * Use `WebAssembly.validate` with the WebAssembly API. The call returns `boolean`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/WebAssembly/Reference/JavaScript_interface/validate_static)
   */
  function validate(bytes: BufferSource, options?: WebAssemblyCompileOptions): boolean;
}
