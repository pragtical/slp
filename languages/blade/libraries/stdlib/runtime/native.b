/**
 * returns the current timestamp in seconds
 */
def time() {}

/**
 * returns the current time in microseconds
 */
def microtime() {}

/**
 * returns the unique identifier of value within the system
 */
def id(value: any) {}

/**
 * returns true if object has the property name or not
 */
def hasprop(object: instance, name: string) {}

/**
 * returns the property of the object matching the given name
 * or nil if the object contains no property with a matching
 * name
 */
def getprop(object: instance, name: string) {}

/**
 * sets the named property of the object to value.
 *
 * if the property already exist, it overwrites it
 * @return bool: true if a new property was set, false if a property was
 * updated
 */
def setprop(object: instance, name: string, value: any) {}

/**
 * deletes the named property from the object
 * @return bool
 */
def delprop(object: instance, name: string) {}

/**
 * returns the greatest of the number arguments
 */
def max(number...) {}

/**
 * returns the least of the number arguments
 */
def min(number...) {}

/**
 * returns the summation of all numbers given
 */
def sum(number...) {}

/**
 * returns the absolute value of a number.
 *
 * if x is not a number but it's class defines a method @to_abs(),
 * returns the result of calling x.to_abs()
 */
def abs(x: number) {}

/**
 * returns the integer of a number or 0 if no number is given.
 *
 * if i is not a number but it's class defines @to_number(), it
 * returns the result of calling to_number()
 */
def int(i: number) {}

/**
 * converts a number to it's binary string.
 *
 * if i is not a number but it's class defines @to_bin(), it
 * returns the result of calling bin(x.to_bin())
 */
def bin(x: number) {}

/**
 * converts a number to it's octal string.
 *
 * if i is not a number but it's class defines @to_oct(), it
 * returns the result of calling oct(x.to_oct())
 */
def oct(x: number) {}

/**
 * converts a number to it's hexadecimal string.
 *
 * if i is not a number but it's class defines @to_hex(), it
 * returns the result of calling hex(x.to_hex())
 */
def hex(x: number) {}

/**
 * converts a value into a boolean.
 *
 * classes may override the return value by declaring a @to_bool()
 * function.
 */
def to_bool(value: any) {}

/**
 * convert a value into a string.
 *
 * native classes may override the return value by declaring a @to_string()
 * function.
 */
def to_string(value: any) {}

/**
 * convert a value into a number.
 *
 * native classes may override the return value by declaring a @to_number()
 * function.
 */
def to_number(value: any) {}

/**
 * convert a value into an integer.
 *
 * native classes may override the return value by declaring a @to_int()
 * function.
 */
def to_int(value: any) {}

/**
 * convert a value into a list.
 *
 * native classes may override the return value by declaring a @to_list()
 * function.
 */
def to_list(value: any) {}

/**
 * convert a value into a dictionary.
 *
 * native classes may override the return value by declaring a @to_dict()
 * function.
 */
def to_dict(value: any) {}

/**
 * return the string representing a character whose Unicode
 * code point is the number i.
 */
def chr(i: number) {}

/**
 * return the code point value of a unicode character.
 */
def ord(ch: char) {}

/**
 * Use `rand(...)`. Returns `number`.
 */
def rand(...) {}

/**
 * returns the name of the type of value
 */
def typeof(value: any) {}

/**
 * returns true if the value is a callable function or class and false otherwise
 */
def is_callable(value: any) {}

/**
 * returns true if the value is a boolean or false otherwise
 */
def is_bool(value: any) {}

/**
 * returns true if the value is a number or false otherwise
 */
def is_number(value: any) {}

/**
 * returns true if the value is an integer or false otherwise
 */
def is_int(value: any) {}

/**
 * returns true if the value is a string or false otherwise
 */
def is_string(value: any) {}

/**
 * returns true if the value is a bytes or false otherwise
 */
def is_bytes(value: any) {}

/**
 * returns true if the value is a list or false otherwise
 */
def is_list(value: any) {}

/**
 * returns true if the value is a dictionary or false otherwise
 */
def is_dict(value: any) {}

/**
 * returns true if the value is an object or false otherwise
 */
def is_object(value: any) {}

/**
 * returns true if the value is a function or false otherwise
 */
def is_function(value: any) {}

/**
 * returns true if the value is an iterable or false otherwise
 */
def is_iterable(value: any) {}

/**
 * returns true if the value is a class or false otherwise
 */
def is_class(value: any) {}

/**
 * returns true if the value is a file or false otherwise
 */
def is_file(value: any) {}

/**
 * returns true if the value is an instance of a class
 */
def is_instance(value: any) {}

/**
 * returns true if the value is an instance the given class, false
 * otherwise
 */
def instance_of(value: any, name: class) {}

/**
 * prints values to the standard output
 */
def print(...) {}

/**
 * Use `file(...)`. Returns `error`.
 */
def file(...) {}

/**
 * Use `bytes(value)`. Returns `obj`.
 */
def bytes(value) {}
