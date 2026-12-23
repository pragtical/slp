import reflect

/**
 * Returns `true` if instance has the property or module has a value with
 * the given name or `false` if not.
 *
 * @param instance|module object
 * @param string name
 * @returns bool
 */
def has_prop(object, name) {}

/**
 * Returns the property of the instance or value in the module matching the
 * given name or nil if the object contains no property with a matching name.
 *
 * @param instance|module object
 * @param string name
 * @returns any
 */
def get_prop(object, name) {}

/**
 * Returns all properties of an instance or value in a module or an empty
 * list if the instance or module has no property.
 *
 * @param instance|module object
 * @param string name
 * @returns list[string]
 */
def get_props(object) {}

/**
 * Sets the named property of the object to value.
 *
 * @note if the property already exist, it overwrites it.
 *
 * @param instance object
 * @param string name
 * @param any value
 * @returns bool: `true` if a new property was set, `false` if a property was updated
 */
def set_prop(object, name, value) {}

/**
 * Deletes the named property from the instance
 *
 * @param instance|module object
 * @param string name
 * @returns bool
 */
def del_prop(object, name) {}

/**
 * Returns true if class of the instance has the method name or
 * false if not.
 *
 * @param instance object
 * @param string name
 * @returns bool
 */
def has_method(object, name) {}

/**
 * Returns true if class of the instance implements the decorator name or
 * false if not.
 *
 * @param instance object
 * @param string name
 * @returns bool
 */
def has_decorator(object, name) {}

/**
 * Returns the method in a class instance matching the given name
 * or nil if the class of the instance contains no method with
 * a matching name.
 *
 * @param instance object
 * @param string name
 * @returns function
 */
def get_method(object, name) {}

/**
 * Returns the decorator function matching the given name in the class
 * of the given instance.
 * @note the name of a decorator excludes the `@` character.
 *
 * @param instance object
 * @param string name
 * @returns function
 */
def get_decorator(object, name) {}

/**
 * Binds the given function to the instance, allowing you to access
 * the instance itself in the function via the `self` keyword in
 * the function.
 *
 * @param instance object
 * @param function method
 * @returns function
 */
def bind_method(object, method) {}

/**
 * Returns the type of an instance as string
 *
 * @param instance object
 * @returns string
 */
def get_type(object) {}

/**
 * Returns the metadata of a function as a dictionary.
 * This dictionary contains the following keys:
 *
 * - `name`: The name of the function
 * - `arity`: The number of none variable (...) arguments the function defines.
 * - `is_variadic`: If the function accepts variable arguments
 * - `captured_vars`: The number of variables captured (only greater than zero for captures).
 * - `module`: The name of the module from where the function was defined.
 * - `file`: The file in which the function was defined.
 *
 * @note This function does not work for built-in functions
 *
 * @param function object
 * @returns dictionary
 */
def get_function_metadata(function) {}

/**
 * Returns the metadata of a class as a dictionary.
 * This dictionary contains the following keys:
 *
 * - `name`: The name of the class.
 * - `properties`: a list of the name of non-static properties defined in the class
 * - `static_properties`: a list of the name of static properties defined in the class
 * - `methods`: a list of the name of methods defined in the class
 * - `superclass`: The name of the class it inherits from.
 *
 * @param class klass
 * @returns dictionary
 */
def get_class_metadata(klass) {}

/**
 * Returns the metadata of an imported module as a dictionary.
 * This dictionary contains the following keys:
 *
 * - `name`: The name of the module.
 * - `file`: The file from which the module was imported.
 * - `has_preloader`: `true` if the module is a C extension with a preloader and `false` otherwise.
 * - `has_unloader`: `true` if the module is a C extension with a unloader and `false` otherwise.
 * - `definitions`: A list of the name of objects defined in the module.
 *
 * @param module module
 * @returns dictionary
 */
def get_module_metadata(module) {}

/**
 * Returns the class value of an instance as an object that can be
 * used to create a new instance of that same class.
 *
 * @param instance object
 * @returns class
 */
def get_class(object) {}

/**
 * Returns `true` if _value_ is a pointer, `false` otherwise.
 *
 * @param any value
 * @returns bool
 */
def is_ptr(value) {}

/**
 * Returns a pointer to the given value.
 *
 * @param any value
 * @returns ptr
 */
def get_ptr(value) {}

/**
 * Sets the value at the given pointer's address to the given value.
 *
 * @param ptr pointer
 * @param any value
 */
def set_ptr(pointer, value) {}

/**
 * Returns a the address of the pointer to the value in memory.
 *
 * @param any value
 * @returns ptr
 */
def get_address(value) {}

/**
 * Returns a pointer to the given memory address.
 *
 * @param number address
 * @returns ptr
 */
def ptr_from_address(address) {}

/**
 * Sets any given value as globally accessible in all modules, function
 * and scopes with the given name.
 *
 * If name is not given and the value is a class or function, the name
 * will automatically be set to the name of the class or function
 * respectively otherwise, an Exception will be raised.
 *
 * @param any value
 * @param string? name
 */
def set_global(value, name) {}

/**
 * Runs the content of a given script in-place as if it were part of the
 * current module.
 *
 * @param string path
 */
def run_script(path) {}

/**
 * Calls a function with the given arguments.
 *
 * @param function function
 * @param list args
 * @returns any
 */
def call_function(function, args) {}
