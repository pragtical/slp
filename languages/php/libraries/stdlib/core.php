<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Attribute allowing instances of the class to acquire undeclared properties at
 * runtime.
 * @link https://www.php.net/manual/en/class.allowdynamicproperties.php
 */
class AllowDynamicProperties
{
    /**
     * Construct a new AllowDynamicProperties attribute instance
     * @link https://www.php.net/manual/en/allowdynamicproperties.construct.php
     */
    public function __construct() {}
}

/**
 * Thrown when a call supplies an invalid number of arguments.
 * @link https://www.php.net/manual/en/class.argumentcounterror.php
 */
class ArgumentCountError extends TypeError {}

/**
 * `ArithmeticError` is thrown when an error occurs while performing mathematical operations.
 *     These errors include attempting to perform a bitshift by a negative amount, and any call to
 *     `intdiv` that would result in a value outside the possible bounds of an `int`.
 * @link https://www.php.net/manual/en/class.arithmeticerror.php
 */
class ArithmeticError extends Error {}

/**
 * Implement this interface to support reading, setting and unsetting offsets with
 * array syntax.
 * @link https://www.php.net/manual/en/class.arrayaccess.php
 */
interface ArrayAccess
{
    /**
     * Whether an offset exists
     * @param mixed $offset An offset to check for.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/arrayaccess.offsetexists.php
     */
    public function offsetExists(mixed $offset): bool;

    /**
     * Offset to retrieve
     * @param mixed $offset The offset to retrieve.
     * @return mixed Can return all value types.
     * @link https://www.php.net/manual/en/arrayaccess.offsetget.php
     */
    public function offsetGet(mixed $offset): mixed;

    /**
     * Assign a value to the specified offset
     * @param mixed $offset The offset to assign the value to.
     * @param mixed $value The value to set.
     * @link https://www.php.net/manual/en/arrayaccess.offsetset.php
     */
    public function offsetSet(mixed $offset, mixed $value): void;

    /**
     * Unset an offset
     * @param mixed $offset The offset to unset.
     * @link https://www.php.net/manual/en/arrayaccess.offsetunset.php
     */
    public function offsetUnset(mixed $offset): void;
}

/**
 * Attributes offer the ability to add structured, machine-readable metadata information on
 *     declarations in code: Classes, methods, functions, parameters, properties and class constants
 *     can be the target of an attribute. The metadata defined by attributes can then be inspected at
 *     runtime using the Reflection APIs.
 * @link https://www.php.net/manual/en/class.attribute.php
 */
class Attribute
{
    /**
     * Bit mask of permitted attribute targets and repeatability. Compare against the
     * constants on `Attribute`.
     * @var int
     */
    public $flags;

    /**
     * Allow the same attribute to appear more than once on a single declaration.
     * @var int
     */
    public const IS_REPEATABLE = UNKNOWN;

    /**
     * Attribute target flag for all declarations. Combine allowed targets with `|` in
     * `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_ALL = UNKNOWN;

    /**
     * Attribute target flag for class declarations. Combine allowed targets with `|` in
     * `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_CLASS = UNKNOWN;

    /**
     * Attribute target flag for class constant declarations. Combine allowed targets
     * with `|` in `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_CLASS_CONSTANT = UNKNOWN;

    /**
     * Attribute target flag for constant declarations. Combine allowed targets with `|`
     * in `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_CONSTANT = UNKNOWN;

    /**
     * Attribute target flag for function declarations. Combine allowed targets with `|`
     * in `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_FUNCTION = UNKNOWN;

    /**
     * Attribute target flag for method declarations. Combine allowed targets with `|` in
     * `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_METHOD = UNKNOWN;

    /**
     * Attribute target flag for parameter declarations. Combine allowed targets with `|`
     * in `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_PARAMETER = UNKNOWN;

    /**
     * Attribute target flag for property declarations. Combine allowed targets with `|`
     * in `#[Attribute(...)]`.
     * @var int
     */
    public const TARGET_PROPERTY = UNKNOWN;

    /**
     * Construct a new Attribute instance
     * @link https://www.php.net/manual/en/attribute.construct.php
     */
    public function __construct(int $flags = Attribute::TARGET_ALL) {}
}

/**
 * Interface implemented by enums with scalar values. Use `tryFrom` when an input
 * might not name a case.
 * @link https://www.php.net/manual/en/class.backedenum.php
 */
interface BackedEnum
{
    /**
     * Maps a scalar to an enum instance
     * @param string|int $value The scalar value to map to an enum case.
     * @return static A case instance of this enumeration.
     * @link https://www.php.net/manual/en/backedenum.from.php
     */
    public static function from(string|int $value): static;

    /**
     * Maps a scalar to an enum instance or null
     * @param string|int $value The scalar value to map to an enum case.
     * @return ?static A case instance of this enumeration, or `null` if not found.
     * @link https://www.php.net/manual/en/backedenum.tryfrom.php
     */
    public static function tryFrom(string|int $value): ?static;
}

/**
 * Thrown when attempting to resume a generator that has already finished.
 * @link https://www.php.net/manual/en/class.closedgeneratorexception.php
 */
class ClosedGeneratorException extends Exception {}

/**
 * Callable object representing an anonymous function or a first-class callable.
 * Invoke it with `$fn(...$args)`.
 * @link https://www.php.net/manual/en/class.closure.php
 */
class Closure
{
    /**
     * Call the closure with the supplied arguments.
     */
    public function __invoke() {}

    /**
     * Duplicates a closure with a specific bound object and class scope
     * @param Closure $closure The anonymous functions to bind.
     * @param ?object $newThis The object to which the given anonymous function should be bound, or
     *     `null` for the closure to be unbound.
     * @param object|string|null $newScope The class scope to which the closure is to be associated,
     *     or 'static' to keep the current one. If an object is given, the type of the object will be used
     *     instead. This determines the visibility of protected and private methods of the bound object.
     * @return ?Closure Returns a new `Closure` object, or `null` on failure.
     * @link https://www.php.net/manual/en/closure.bind.php
     */
    public static function bind(Closure $closure, ?object $newThis, object|string|null $newScope = 'static'): ?Closure {}

    /**
     * Duplicates the closure with a new bound object and class scope
     * @param ?object $newThis The object to which the given anonymous function should be bound, or
     *     `null` for the closure to be unbound.
     * @param object|string|null $newScope The class scope to which the closure is to be associated,
     *     or 'static' to keep the current one. If an object is given, the type of the object will be used
     *     instead. This determines the visibility of protected and private methods of the bound object.
     * @return ?Closure Returns the newly created `Closure` object or `null` on failure.
     * @link https://www.php.net/manual/en/closure.bindto.php
     */
    public function bindTo(?object $newThis, object|string|null $newScope = 'static'): ?Closure {}

    /**
     * Binds and calls the closure
     * @param object $newThis The `object` to bind the closure to for the duration of the call.
     * @param mixed $args Zero or more parameters, which will be given as parameters to the closure.
     * @return mixed Returns the return value of the closure.
     * @link https://www.php.net/manual/en/closure.call.php
     */
    public function call(object $newThis, mixed ...$args): mixed {}

    /**
     * Converts a callable into a closure
     * @param callable $callback The callable to convert.
     * @return Closure Returns the newly created `Closure` or throws a TypeError if the `callback` is
     *     not callable in the current scope.
     * @link https://www.php.net/manual/en/closure.fromcallable.php
     */
    public static function fromCallable(callable $callback): Closure {}

    /**
     * Returns the currently executing closure
     * @return Closure Returns the currently executing `Closure` instance.
     * @link https://www.php.net/manual/en/closure.getcurrent.php
     */
    public static function getCurrent(): Closure {}
}

/**
 * `CompileError` is thrown for some compilation errors, which formerly issued a fatal error.
 * @link https://www.php.net/manual/en/class.compileerror.php
 */
class CompileError extends Error {}

/**
 * Implement `count()` to let the global `count` function return the size of an
 * object.
 * @link https://www.php.net/manual/en/class.countable.php
 */
interface Countable
{
    /**
     * Count elements of an object
     * @return int The custom count as an `int`.
     * @link https://www.php.net/manual/en/countable.count.php
     */
    public function count(): int;
}

/**
 * Don't include the argument information for functions in the stack trace.
 * @var int
 */
const DEBUG_BACKTRACE_IGNORE_ARGS = UNKNOWN;

/**
 * Populate the "object" index.
 * @var int
 */
const DEBUG_BACKTRACE_PROVIDE_OBJECT = UNKNOWN;

/**
 * Configured default include path for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const DEFAULT_INCLUDE_PATH = UNKNOWN;

/**
 * Allow attribute target checking to be postponed until reflection instantiates the
 * attribute.
 * @link https://www.php.net/manual/en/class.delayedtargetvalidation.php
 */
class DelayedTargetValidation {}

/**
 * Mark a declaration so its use produces a deprecation notice. Include a message
 * suggesting the replacement.
 * @link https://www.php.net/manual/en/class.deprecated.php
 */
class Deprecated
{
    /**
     * An optional message explaining the reason for the deprecation and possible
     * replacement functionality. Will be included in the emitted deprecation
     * message.
     * @var ?string
     */
    public $message;

    /**
     * An optional string indicating since when the functionality is deprecated.
     * The contents are not validated by PHP and may contain a version number, a
     * date or any other value that is considered appropriate. Will be included in
     * the emitted deprecation message.
     * @var ?string
     */
    public $since;

    /**
     * Construct a new Deprecated attribute instance
     * @param ?string $message The value of the message property.
     * @param ?string $since The value of the since property.
     * @link https://www.php.net/manual/en/deprecated.construct.php
     */
    public function __construct(?string $message = NULL, ?string $since = NULL) {}
}

/**
 * `DivisionByZeroError` is thrown when an attempt is made to divide a number by zero.
 * @link https://www.php.net/manual/en/class.divisionbyzeroerror.php
 */
class DivisionByZeroError extends ArithmeticError {}

/**
 * Bit-mask that contains every single error, warning, and notice.
 * @var int
 */
const E_ALL = UNKNOWN;

/**
 * Fatal compile-time errors. This is like an `E_ERROR`, except it is generated by the
 * Zend Scripting Engine.
 * @var int
 */
const E_COMPILE_ERROR = UNKNOWN;

/**
 * Compile-time warnings (non-fatal errors). This is like an `E_WARNING`, except it is
 * generated by the Zend Scripting Engine.
 * @var int
 */
const E_COMPILE_WARNING = UNKNOWN;

/**
 * Fatal errors that occur during PHP's initial startup. This is like an `E_ERROR`,
 * except it is generated by the core of PHP.
 * @var int
 */
const E_CORE_ERROR = UNKNOWN;

/**
 * Warnings (non-fatal errors) that occur during PHP's initial startup. This is like an
 * `E_WARNING`, except it is generated by the core of PHP.
 * @var int
 */
const E_CORE_WARNING = UNKNOWN;

/**
 * Run-time deprecation notices. Enable this to receive warnings about code that will
 * not work in future versions.
 * @var int
 */
const E_DEPRECATED = UNKNOWN;

/**
 * Fatal run-time errors. These indicate errors that can not be recovered from, such as
 * a memory allocation problem. Execution of the script is halted.
 * @var int
 */
const E_ERROR = UNKNOWN;

/**
 * Run-time notices. Indicate that the script encountered something that could indicate
 * an error, but could also happen in the normal course of running a script.
 * @var int
 */
const E_NOTICE = UNKNOWN;

/**
 * Compile-time parse errors. Parse errors should only be generated by the parser.
 * @var int
 */
const E_PARSE = UNKNOWN;

/**
 * Legacy engine "exceptions" which correspond to catchable fatal error. Similar to
 * Error but must be caught via a user defined error handler (see `set_error_handler`).
 * If not handled, this behaves like `E_ERROR`.
 * @var int
 */
const E_RECOVERABLE_ERROR = UNKNOWN;

/**
 * Run-time suggestions emitted by PHP about the executed code to ensure forward
 * compatibility.
 * @var int
 */
const E_STRICT = UNKNOWN;

/**
 * User-generated deprecation message. This is like an `E_DEPRECATED`, except it is
 * generated in PHP code by using the PHP function `trigger_error`.
 * @var int
 */
const E_USER_DEPRECATED = UNKNOWN;

/**
 * User-generated error message. This is like an `E_ERROR`, except it is generated in
 * PHP code by using the PHP function `trigger_error`.
 * @var int
 */
const E_USER_ERROR = UNKNOWN;

/**
 * User-generated notice message. This is like an `E_NOTICE`, except it is generated in
 * PHP code by using the PHP function `trigger_error`.
 * @var int
 */
const E_USER_NOTICE = UNKNOWN;

/**
 * User-generated warning message. This is like an `E_WARNING`, except it is generated
 * in PHP code by using the PHP function `trigger_error`.
 * @var int
 */
const E_USER_WARNING = UNKNOWN;

/**
 * Run-time warnings (non-fatal errors). Execution of the script is not halted.
 * @var int
 */
const E_WARNING = UNKNOWN;

/**
 * Base class for internal PHP errors. Catch `Throwable` to also handle exceptions.
 * @link https://www.php.net/manual/en/class.error.php
 */
class Error
{
    /**
     * Construct the error object
     * @param string $message The error message.
     * @param int $code The error code.
     * @param ?Throwable $previous An optional previous Throwable for exception chaining. PHP can also
     *     link a pending throwable automatically when this object is thrown during stack unwinding. See
     *     `Throwable::getPrevious`.
     * @link https://www.php.net/manual/en/error.construct.php
     */
    public function __construct(string $message = '', int $code = 0, ?Throwable $previous = NULL) {}

    /**
     * String representation of the error
     * @return string Returns the `string` representation of the error.
     * @link https://www.php.net/manual/en/error.tostring.php
     */
    public function __toString(): string {}

    /**
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Gets the error code
     * @return mixed Returns the error code as `int`
     * @link https://www.php.net/manual/en/error.getcode.php
     */
    public function getCode() {}

    /**
     * Gets the file in which the error occurred
     * @return string Returns the filename in which the error occurred.
     * @link https://www.php.net/manual/en/error.getfile.php
     */
    public function getFile(): string {}

    /**
     * Gets the line in which the error occurred
     * @return int Returns the line number where the error occurred.
     * @link https://www.php.net/manual/en/error.getline.php
     */
    public function getLine(): int {}

    /**
     * Gets the error message
     * @return string Returns the error message as a string.
     * @link https://www.php.net/manual/en/error.getmessage.php
     */
    public function getMessage(): string {}

    /**
     * Returns previous Throwable
     * @return ?Throwable Returns the previous `Throwable` if available or `null` otherwise.
     * @link https://www.php.net/manual/en/error.getprevious.php
     */
    public function getPrevious(): ?Throwable {}

    /**
     * Gets the stack trace
     * @return array Returns the stack trace as an `array`.
     * @link https://www.php.net/manual/en/error.gettrace.php
     */
    public function getTrace(): array {}

    /**
     * Gets the stack trace as a string
     * @return string Returns the stack trace as a string.
     * @link https://www.php.net/manual/en/error.gettraceasstring.php
     */
    public function getTraceAsString(): string {}
}

/**
 * An Error Exception.
 * @link https://www.php.net/manual/en/class.errorexception.php
 */
class ErrorException extends Exception
{
    /**
     * Constructs the exception
     * @param string $message The Exception message to throw.
     * @param int $code The Exception code.
     * @param int $severity The severity level of the exception.
     * @param ?string $filename The filename where the exception is thrown.
     * @param ?int $line The line number where the exception is thrown.
     * @param ?Throwable $previous The previous exception used for the exception chaining.
     * @link https://www.php.net/manual/en/errorexception.construct.php
     */
    public function __construct(string $message = '', int $code = 0, int $severity = E_ERROR, ?string $filename = NULL, ?int $line = NULL, ?Throwable $previous = NULL) {}

    /**
     * Gets the exception severity
     * @return int Returns the severity level of the exception.
     * @link https://www.php.net/manual/en/errorexception.getseverity.php
     */
    public function getSeverity(): int {}
}

/**
 * Base class for user-defined exceptions. Pass a message and optionally a previous
 * exception to preserve the cause.
 * @link https://www.php.net/manual/en/class.exception.php
 */
class Exception
{
    /**
     * Construct the exception
     * @param string $message The Exception message to throw.
     * @param int $code The Exception code.
     * @param ?Throwable $previous An optional previous Throwable for exception chaining. PHP can also
     *     link a pending throwable automatically when this object is thrown during stack unwinding. See
     *     `Throwable::getPrevious`.
     * @link https://www.php.net/manual/en/exception.construct.php
     */
    public function __construct(string $message = '', int $code = 0, ?Throwable $previous = NULL) {}

    /**
     * String representation of the exception
     * @return string Returns the `string` representation of the exception.
     * @link https://www.php.net/manual/en/exception.tostring.php
     */
    public function __toString(): string {}

    /**
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Gets the Exception code
     * @return mixed Returns the exception code as `int` in `Exception` but possibly as other type in
     *     `Exception` descendants (for example as `string` in `PDOException`).
     * @link https://www.php.net/manual/en/exception.getcode.php
     */
    public function getCode() {}

    /**
     * Gets the file in which the exception was created
     * @return string Returns the filename in which the exception was created.
     * @link https://www.php.net/manual/en/exception.getfile.php
     */
    public function getFile(): string {}

    /**
     * Gets the line in which the exception was created
     * @return int Returns the line number where the exception was created.
     * @link https://www.php.net/manual/en/exception.getline.php
     */
    public function getLine(): int {}

    /**
     * Gets the Exception message
     * @return string Returns the Exception message as a string.
     * @link https://www.php.net/manual/en/exception.getmessage.php
     */
    public function getMessage(): string {}

    /**
     * Returns previous Throwable
     * @return ?Throwable Returns the previous `Throwable` if available or `null` otherwise.
     * @link https://www.php.net/manual/en/exception.getprevious.php
     */
    public function getPrevious(): ?Throwable {}

    /**
     * Gets the stack trace
     * @return array Returns the Exception stack trace as an `array`.
     * @link https://www.php.net/manual/en/exception.gettrace.php
     */
    public function getTrace(): array {}

    /**
     * Gets the stack trace as a string
     * @return string Returns the Exception stack trace as a string.
     * @link https://www.php.net/manual/en/exception.gettraceasstring.php
     */
    public function getTraceAsString(): string {}
}

/**
 * Boolean literal. Use strict comparison when distinguishing a boolean from numeric
 * or string values.
 * @var bool
 */
const FALSE = UNKNOWN;

/**
 * Suspendable execution context. Call `start()` once and `resume()` after a
 * suspension.
 * @link https://www.php.net/manual/en/class.fiber.php
 */
class Fiber
{
    /**
     * Creates a new Fiber instance
     * @param callable $callback The `callable` to invoke when starting the fiber. Arguments given to
     *     `Fiber::start` will be provided as arguments to the given callable.
     * @link https://www.php.net/manual/en/fiber.construct.php
     */
    public function __construct(callable $callback) {}

    /**
     * Gets the currently executing Fiber instance
     * @return ?Fiber Returns the currently executing `Fiber` instance or `null` if this method is
     *     called from outside a fiber.
     * @link https://www.php.net/manual/en/fiber.getcurrent.php
     */
    public static function getCurrent(): ?Fiber {}

    /**
     * Gets the value returned by the Fiber
     * @return mixed Returns the value returned by the `callable` provided to `Fiber::__construct`. If
     *     the fiber has not returned a value, either because it has not been started, has not terminated,
     *     or threw an exception, a FiberError will be thrown.
     * @link https://www.php.net/manual/en/fiber.getreturn.php
     */
    public function getReturn(): mixed {}

    /**
     * Determines if the fiber is running
     * @return bool Returns `true` only if the fiber is running. A fiber is considered running after a
     *     call to `Fiber::start`, `Fiber::resume`, or `Fiber::throw` that has not yet returned. Returns
     *     `false` if the fiber is not running.
     * @link https://www.php.net/manual/en/fiber.isrunning.php
     */
    public function isRunning(): bool {}

    /**
     * Determines if the fiber has started
     * @return bool Returns `true` only after the fiber has been started; otherwise `false` is
     *     returned.
     * @link https://www.php.net/manual/en/fiber.isstarted.php
     */
    public function isStarted(): bool {}

    /**
     * Determines if the fiber is suspended
     * @return bool Returns `true` if the fiber is currently suspended; otherwise `false` is returned.
     * @link https://www.php.net/manual/en/fiber.issuspended.php
     */
    public function isSuspended(): bool {}

    /**
     * Determines if the fiber has terminated
     * @return bool Returns `true` only after the fiber has terminated, either by returning or
     *     throwing an exception; otherwise `false` is returned.
     * @link https://www.php.net/manual/en/fiber.isterminated.php
     */
    public function isTerminated(): bool {}

    /**
     * Resumes execution of the fiber with a value
     * @param mixed $value The value to resume the fiber. This value will be the return value of the
     *     current `Fiber::suspend` call.
     * @return mixed The value provided to the next call to `Fiber::suspend` or `null` if the fiber
     *     returns. If the fiber throws an exception before suspending, it will be thrown from the call to
     *     this method.
     * @link https://www.php.net/manual/en/fiber.resume.php
     */
    public function resume(mixed $value = NULL): mixed {}

    /**
     * Start execution of the fiber
     * @param mixed $args The arguments to use when invoking the callable given to the fiber
     *     constructor.
     * @return mixed The value provided to the first call to `Fiber::suspend` or `null` if the fiber
     *     returns. If the fiber throws an exception before suspending, it will be thrown from the call to
     *     this method.
     * @link https://www.php.net/manual/en/fiber.start.php
     */
    public function start(mixed ...$args): mixed {}

    /**
     * Suspends execution of the current fiber
     * @param mixed $value The value to return from the call to `Fiber::start`, `Fiber::resume`, or
     *     `Fiber::throw` that switched execution into the current fiber.
     * @return mixed The value provided to `Fiber::resume`.
     * @link https://www.php.net/manual/en/fiber.suspend.php
     */
    public static function suspend(mixed $value = NULL): mixed {}

    /**
     * Resumes execution of the fiber with an exception
     * @param Throwable $exception The exception to throw into the fiber from the current
     *     `Fiber::suspend` call.
     * @return mixed The value provided to the next call to `Fiber::suspend` or `null` if the fiber
     *     returns. If the fiber throws an exception before suspending, it will be thrown from the call to
     *     this method.
     * @link https://www.php.net/manual/en/fiber.throw.php
     */
    public function throw(Throwable $exception): mixed {}
}

/**
 * `FiberError` is thrown when an invalid operation is performed on a `Fiber`.
 * @link https://www.php.net/manual/en/class.fibererror.php
 */
class FiberError extends Error
{
    /**
     * Constructor to disallow direct instantiation
     * @link https://www.php.net/manual/en/fibererror.construct.php
     */
    public function __construct() {}
}

/**
 * Iterator returned by a function containing `yield`. Iterate with `foreach` to
 * produce values on demand.
 * @link https://www.php.net/manual/en/class.generator.php
 */
class Generator
{
    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Get the yielded value
     * @return mixed Returns the yielded value.
     * @link https://www.php.net/manual/en/generator.current.php
     */
    public function current(): mixed {}

    /**
     * Get the return value of a generator
     * @return mixed Returns the generator's return value once it has finished executing.
     * @link https://www.php.net/manual/en/generator.getreturn.php
     */
    public function getReturn(): mixed {}

    /**
     * Get the yielded key
     * @return mixed Returns the yielded key.
     * @link https://www.php.net/manual/en/generator.key.php
     */
    public function key(): mixed {}

    /**
     * Resume execution of the generator
     * @link https://www.php.net/manual/en/generator.next.php
     */
    public function next(): void {}

    /**
     * Execute the generator up to and including the first yield
     * @link https://www.php.net/manual/en/generator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Send a value to the generator
     * @param mixed $value Value to send into the generator. This value will be the return value of
     *     the expression the generator is currently at.
     * @return mixed Returns the yielded value.
     * @link https://www.php.net/manual/en/generator.send.php
     */
    public function send(mixed $value): mixed {}

    /**
     * Throw an exception into the generator
     * @param Throwable $exception Exception to throw into the generator.
     * @return mixed Returns the yielded value.
     * @link https://www.php.net/manual/en/generator.throw.php
     */
    public function throw(Throwable $exception): mixed {}

    /**
     * Check if the iterator has been closed
     * @return bool Returns `false` if the iterator has been closed. Otherwise returns `true`.
     * @link https://www.php.net/manual/en/generator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Class to ease implementing IteratorAggregate for internal classes.
 * @link https://www.php.net/manual/en/class.internaliterator.php
 */
class InternalIterator
{
    /**
     * Return the current element
     * @return mixed Returns the current element.
     * @link https://www.php.net/manual/en/internaliterator.current.php
     */
    public function current(): mixed {}

    /**
     * Return the key of the current element
     * @return mixed Returns the key of the current element.
     * @link https://www.php.net/manual/en/internaliterator.key.php
     */
    public function key(): mixed {}

    /**
     * Move forward to next element
     * @link https://www.php.net/manual/en/internaliterator.next.php
     */
    public function next(): void {}

    /**
     * Rewind the Iterator to the first element
     * @link https://www.php.net/manual/en/internaliterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Check if current position is valid
     * @return bool Returns whether the current position is valid.
     * @link https://www.php.net/manual/en/internaliterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Interface for external iterators or objects that can be iterated themselves internally.
 * @link https://www.php.net/manual/en/class.iterator.php
 */
interface Iterator
{
    /**
     * Return the current element
     * @return mixed Can return any type.
     * @link https://www.php.net/manual/en/iterator.current.php
     */
    public function current(): mixed;

    /**
     * Return the key of the current element
     * @return mixed Returns `scalar` on success, or `null` on failure.
     * @link https://www.php.net/manual/en/iterator.key.php
     */
    public function key(): mixed;

    /**
     * Move forward to next element
     * @return void Any returned value is ignored.
     * @link https://www.php.net/manual/en/iterator.next.php
     */
    public function next(): void;

    /**
     * Rewind the Iterator to the first element
     * @return void Any returned value is ignored.
     * @link https://www.php.net/manual/en/iterator.rewind.php
     */
    public function rewind(): void;

    /**
     * Checks if current position is valid
     * @return bool The return value will be casted to `bool` and then evaluated. Returns true on
     *     success or false on failure.
     * @link https://www.php.net/manual/en/iterator.valid.php
     */
    public function valid(): bool;
}

/**
 * Interface to create an external Iterator.
 * @link https://www.php.net/manual/en/class.iteratoraggregate.php
 */
interface IteratorAggregate
{
    /**
     * Retrieve an external iterator or traversable
     * @return Traversable An instance of an object implementing `Iterator` or `Traversable`
     * @link https://www.php.net/manual/en/iteratoraggregate.getiterator.php
     */
    public function getIterator(): Traversable;
}

/**
 * Represents the absence of a value. Use `=== null` to distinguish it from false or
 * zero.
 * @var null
 */
const NULL = UNKNOWN;

/**
 * Request a warning when a caller discards the annotated function’s result.
 * @link https://www.php.net/manual/en/class.nodiscard.php
 */
class NoDiscard
{
    /**
     * An optional message explaining why the return value should not be discarded.
     * @var ?string
     */
    public $message;

    /**
     * Construct a new NoDiscard attribute instance
     * @param ?string $message The value of the message property.
     * @link https://www.php.net/manual/en/nodiscard.construct.php
     */
    public function __construct(?string $message = NULL) {}
}

/**
 * Mark a declaration that must correspond to an inherited member. PHP checks the
 * relationship at compile time.
 * @link https://www.php.net/manual/en/class.override.php
 */
class Override
{
    /**
     * Construct a new Override attribute instance
     * @link https://www.php.net/manual/en/override.construct.php
     */
    public function __construct() {}
}

/**
 * Configured pear extension dir for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const PEAR_EXTENSION_DIR = UNKNOWN;

/**
 * Configured pear install dir for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const PEAR_INSTALL_DIR = UNKNOWN;

/**
 * Specifies the PHP binary path during script execution.
 * @var string
 */
const PHP_BINARY = UNKNOWN;

/**
 * The value --bindir was set to at configure. On Windows, it is the value
 * --with-prefix was set to at configure.
 * @var string
 */
const PHP_BINDIR = UNKNOWN;

/**
 * The date and time when PHP was built, in `"M d Y H:i:s"` format. Available as of PHP
 * 8.5.0.
 * @var string
 */
const PHP_BUILD_DATE = UNKNOWN;

/**
 * Indicates whether the setting and getting of the process title is available.
 * Available only under the CLI SAPI.
 * @var bool
 */
const PHP_CLI_PROCESS_TITLE = UNKNOWN;

/**
 * Configured php config file path for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const PHP_CONFIG_FILE_PATH = UNKNOWN;

/**
 * Configured php config file scan dir for this PHP installation. Read the runtime
 * value because installation layouts vary.
 * @var string
 */
const PHP_CONFIG_FILE_SCAN_DIR = UNKNOWN;

/**
 * Configured php datadir for this PHP installation. Read the runtime value because
 * installation layouts vary.
 * @var string
 */
const PHP_DATADIR = UNKNOWN;

/**
 * Indicates whether the current build of PHP is a debug build.
 * @var bool
 */
const PHP_DEBUG = UNKNOWN;

/**
 * The correct 'End Of Line' symbol for this platform.
 * @var string
 */
const PHP_EOL = UNKNOWN;

/**
 * The default directory where to look for dynamically loadable extensions (unless
 * overridden by extension_dir). Defaults to `PHP_PREFIX` (or `PHP_PREFIX . "\\ext"` on
 * Windows).
 * @var string
 */
const PHP_EXTENSION_DIR = UNKNOWN;

/**
 * The current PHP "extra" version as a string (e.g., '-extra' from version
 * "5.2.7-extra"). Often used by distribution vendors to indicate a package version.
 * @var string
 */
const PHP_EXTRA_VERSION = UNKNOWN;

/**
 * The maximum number of file descriptors for select system calls. Available as of PHP
 * 7.1.0.
 * @var int
 */
const PHP_FD_SETSIZE = UNKNOWN;

/**
 * Number of decimal digits that can be rounded into a float and back without precision
 * loss. Available as of PHP 7.2.0.
 * @var int
 */
const PHP_FLOAT_DIG = UNKNOWN;

/**
 * Smallest representable positive number x, so that `x + 1.0 != 1.0`. Available as of
 * PHP 7.2.0.
 * @var float
 */
const PHP_FLOAT_EPSILON = UNKNOWN;

/**
 * Largest representable floating point number. Available as of PHP 7.2.0.
 * @var float
 */
const PHP_FLOAT_MAX = UNKNOWN;

/**
 * Smallest representable positive floating point number. If you need the smallest
 * representable negative floating point number, use `- PHP_FLOAT_MAX`. Available as of
 * PHP 7.2.0.
 * @var float
 */
const PHP_FLOAT_MIN = UNKNOWN;

/**
 * The largest integer supported in this build of PHP. Usually int(2147483647) in 32
 * bit systems and int(9223372036854775807) in 64 bit systems.
 * @var int
 */
const PHP_INT_MAX = UNKNOWN;

/**
 * The smallest integer supported in this build of PHP. Usually int(-2147483648) in 32
 * bit systems and int(-9223372036854775808) in 64 bit systems. Usually, PHP_INT_MIN
 * === ~PHP_INT_MAX.
 * @var int
 */
const PHP_INT_MIN = UNKNOWN;

/**
 * The size of an integer in bytes in this build of PHP.
 * @var int
 */
const PHP_INT_SIZE = UNKNOWN;

/**
 * Configured php libdir for this PHP installation. Read the runtime value because
 * installation layouts vary.
 * @var string
 */
const PHP_LIBDIR = UNKNOWN;

/**
 * Configured php localstatedir for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const PHP_LOCALSTATEDIR = UNKNOWN;

/**
 * The current PHP "major" version as an integer (e.g., int(5) from version
 * "5.2.7-extra").
 * @var int
 */
const PHP_MAJOR_VERSION = UNKNOWN;

/**
 * Specifies where the manpages were installed into.
 * @var string
 */
const PHP_MANDIR = UNKNOWN;

/**
 * The maximum length of filenames (including path) supported by this build of PHP.
 * @var int
 */
const PHP_MAXPATHLEN = UNKNOWN;

/**
 * The current PHP "minor" version as an integer (e.g., int(2) from version
 * "5.2.7-extra").
 * @var int
 */
const PHP_MINOR_VERSION = UNKNOWN;

/**
 * The operating system PHP was built for.
 * @var string
 */
const PHP_OS = UNKNOWN;

/**
 * The operating system family PHP was built for. One of `'Windows'`, `'BSD'`,
 * `'Darwin'`, `'Solaris'`, `'Linux'` or `'Unknown'`. Available as of PHP 7.2.0.
 * @var string
 */
const PHP_OS_FAMILY = UNKNOWN;

/**
 * Indicates that the output buffer has been cleaned.
 * @var int
 */
const PHP_OUTPUT_HANDLER_CLEAN = UNKNOWN;

/**
 * Controls whether an output buffer created by `ob_start` can be cleaned by
 * `ob_clean`. This flag does not control the behaviour of `ob_end_clean` or
 * `ob_get_clean`.
 * @var int
 */
const PHP_OUTPUT_HANDLER_CLEANABLE = UNKNOWN;

/**
 * Indicates that the buffer has been flushed, but output buffering will continue.
 * @var int
 */
const PHP_OUTPUT_HANDLER_CONT = UNKNOWN;

/**
 * Indicates that the output handler is disabled. This flag is set when the output
 * handler returns `false` or fails while processing the buffer. Prior to PHP 8.4.0,
 * this flag could be set when starting an output buffer.
 * @var int
 */
const PHP_OUTPUT_HANDLER_DISABLED = UNKNOWN;

/**
 * Indicates that output buffering has ended.
 * @var int
 */
const PHP_OUTPUT_HANDLER_END = UNKNOWN;

/**
 * Indicates that this is the final output buffering operation.
 * @var int
 */
const PHP_OUTPUT_HANDLER_FINAL = UNKNOWN;

/**
 * Indicates that the buffer has been flushed.
 * @var int
 */
const PHP_OUTPUT_HANDLER_FLUSH = UNKNOWN;

/**
 * Controls whether an output buffer created by `ob_start` can be flushed by
 * `ob_flush`. This flag does not control the behaviour of `ob_end_flush` or
 * `ob_get_flush`.
 * @var int
 */
const PHP_OUTPUT_HANDLER_FLUSHABLE = UNKNOWN;

/**
 * Indicates that the output handler successfully processed the buffer. Available as of
 * PHP 8.4.0.
 * @var int
 */
const PHP_OUTPUT_HANDLER_PROCESSED = UNKNOWN;

/**
 * Controls whether an output buffer created by `ob_start` can be removed before the
 * end of the script or when calling `ob_end_clean`, `ob_end_flush`, `ob_get_clean` or
 * `ob_get_flush`.
 * @var int
 */
const PHP_OUTPUT_HANDLER_REMOVABLE = UNKNOWN;

/**
 * Indicates that output buffering has begun.
 * @var int
 */
const PHP_OUTPUT_HANDLER_START = UNKNOWN;

/**
 * Indicates that the output handler was called.
 * @var int
 */
const PHP_OUTPUT_HANDLER_STARTED = UNKNOWN;

/**
 * The default set of output buffer flags; currently equivalent to
 * `PHP_OUTPUT_HANDLER_CLEANABLE` | `PHP_OUTPUT_HANDLER_FLUSHABLE` |
 * `PHP_OUTPUT_HANDLER_REMOVABLE`.
 * @var int
 */
const PHP_OUTPUT_HANDLER_STDFLAGS = UNKNOWN;

/**
 * Indicates that the output buffer is being flushed, and had data to output.
 * @var int
 */
const PHP_OUTPUT_HANDLER_WRITE = UNKNOWN;

/**
 * The value --prefix was set to at configure. On Windows, it is the value
 * --with-prefix was set to at configure.
 * @var string
 */
const PHP_PREFIX = UNKNOWN;

/**
 * The current PHP "release" version as an integer (e.g., int(7) from version
 * "5.2.7-extra").
 * @var int
 */
const PHP_RELEASE_VERSION = UNKNOWN;

/**
 * The Server API for this build of PHP. See also `php_sapi_name`.
 * @var string
 */
const PHP_SAPI = UNKNOWN;

/**
 * The value --sbindir was set to at configure. On Windows, it is the value
 * --with-prefix was set to at configure. Available as of PHP 8.4.0.
 * @var string
 */
const PHP_SBINDIR = UNKNOWN;

/**
 * The build-platform's shared library suffix, such as "so" (most Unixes) or "dll"
 * (Windows).
 * @var string
 */
const PHP_SHLIB_SUFFIX = UNKNOWN;

/**
 * Configured php sysconfdir for this PHP installation. Read the runtime value
 * because installation layouts vary.
 * @var string
 */
const PHP_SYSCONFDIR = UNKNOWN;

/**
 * The current PHP version as a string in "major.minor.release[extra]" notation.
 * @var string
 */
const PHP_VERSION = UNKNOWN;

/**
 * The current PHP version as an integer, useful for version comparisons (e.g.,
 * int(50207) from version "5.2.7-extra").
 * @var int
 */
const PHP_VERSION_ID = UNKNOWN;

/**
 * Indicates whether the current build of PHP is thread safe.
 * @var bool
 */
const PHP_ZTS = UNKNOWN;

/**
 * `ParseError` is thrown when an error occurs while parsing PHP code, such as when `eval` is
 *     called.
 * @link https://www.php.net/manual/en/class.parseerror.php
 */
class ParseError extends CompileError {}

/**
 * Indicates that `request_parse_body()` could not parse the incoming request body.
 * @link https://www.php.net/manual/en/class.requestparsebodyexception.php
 */
class RequestParseBodyException extends Exception {}

/**
 * Temporarily suppress a tentative return-type deprecation when overriding an
 * internal method.
 * @link https://www.php.net/manual/en/class.returntypewillchange.php
 */
class ReturnTypeWillChange
{
    /**
     * Construct a new ReturnTypeWillChange attribute instance
     * @link https://www.php.net/manual/en/returntypewillchange.construct.php
     */
    public function __construct() {}
}

/**
 * Send diagnostics to the CLI error stream with `fwrite(STDERR, $message . PHP_EOL)`
 * so piped output stays clean.
 * @var resource
 */
const STDERR = UNKNOWN;

/**
 * Read from the PHP CLI input stream. Use `fgets(STDIN)` for one line and test for
 * `false` at end of input.
 * @var resource
 */
const STDIN = UNKNOWN;

/**
 * Write normal CLI output with `fwrite(STDOUT, $text)`. Add `PHP_EOL` explicitly for a
 * line break.
 * @var resource
 */
const STDOUT = UNKNOWN;

/**
 * This attribute is used to mark a parameter that is sensitive and should have its value redacted
 *     if present in a stack trace.
 * @link https://www.php.net/manual/en/class.sensitiveparameter.php
 */
class SensitiveParameter
{
    /**
     * Construct a new SensitiveParameter attribute instance
     * @link https://www.php.net/manual/en/sensitiveparameter.construct.php
     */
    public function __construct() {}
}

/**
 * Wrapper substituted for a sensitive argument in a backtrace to avoid displaying
 * its value.
 * @link https://www.php.net/manual/en/class.sensitiveparametervalue.php
 */
class SensitiveParameterValue
{
    /**
     * Constructs a new SensitiveParameterValue object
     * @param mixed $value An arbitrary value that should be stored inside the
     *     `SensitiveParameterValue` object.
     * @link https://www.php.net/manual/en/sensitiveparametervalue.construct.php
     */
    public function __construct(mixed $value) {}

    /**
     * Protects the sensitive value against accidental exposure
     * @return array An empty `array`.
     * @link https://www.php.net/manual/en/sensitiveparametervalue.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Returns the sensitive value
     * @return mixed The sensitive value.
     * @link https://www.php.net/manual/en/sensitiveparametervalue.getvalue.php
     */
    public function getValue(): mixed {}
}

/**
 * Interface for customized serializing.
 * @link https://www.php.net/manual/en/class.serializable.php
 */
interface Serializable
{
    /**
     * String representation of object
     * @return mixed Returns the string representation of the object or `null`
     * @link https://www.php.net/manual/en/serializable.serialize.php
     */
    public function serialize();

    /**
     * Constructs the object
     * @param string $data The string representation of the object.
     * @return mixed The return value from this method is ignored.
     * @link https://www.php.net/manual/en/serializable.unserialize.php
     */
    public function unserialize(string $data);
}

/**
 * The Stringable interface denotes a class as having a __toString() method. Unlike most
 *     interfaces, Stringable is implicitly present on any class that has the magic __toString()
 *     method defined, although it can and should be declared explicitly.
 * @link https://www.php.net/manual/en/class.stringable.php
 */
interface Stringable
{
    /**
     * Gets a string representation of the object
     * @return string Returns the `string` representation of the object.
     * @link https://www.php.net/manual/en/stringable.tostring.php
     */
    public function __toString(): string;
}

/**
 * Boolean literal. Use strict comparison when distinguishing a boolean from numeric
 * or string values.
 * @var bool
 */
const TRUE = UNKNOWN;

/**
 * Common interface of `Error` and `Exception`. A catch clause using this type
 * handles both hierarchies.
 * @link https://www.php.net/manual/en/class.throwable.php
 */
interface Throwable
{
    /**
     * Gets the exception code
     * @return mixed Returns the exception code as `int` in `Exception` but possibly as other type in
     *     `Exception` descendants (for example as `string` in `PDOException`).
     * @link https://www.php.net/manual/en/throwable.getcode.php
     */
    public function getCode();

    /**
     * Gets the file in which the object was created
     * @return string Returns the filename in which the thrown object was created.
     * @link https://www.php.net/manual/en/throwable.getfile.php
     */
    public function getFile(): string;

    /**
     * Gets the line on which the object was instantiated
     * @return int Returns the line number where the thrown object was instantiated.
     * @link https://www.php.net/manual/en/throwable.getline.php
     */
    public function getLine(): int;

    /**
     * Gets the message
     * @return string Returns the message associated with the thrown object.
     * @link https://www.php.net/manual/en/throwable.getmessage.php
     */
    public function getMessage(): string;

    /**
     * Returns the previous Throwable
     * @return ?Throwable Returns the previous `Throwable` if available, or `null` otherwise.
     * @link https://www.php.net/manual/en/throwable.getprevious.php
     */
    public function getPrevious(): ?Throwable;

    /**
     * Gets the stack trace
     * @return array Returns the stack trace as an `array` in the same format as `debug_backtrace`.
     * @link https://www.php.net/manual/en/throwable.gettrace.php
     */
    public function getTrace(): array;

    /**
     * Gets the stack trace as a string
     * @return string Returns the stack trace as a string.
     * @link https://www.php.net/manual/en/throwable.gettraceasstring.php
     */
    public function getTraceAsString(): string;
}

/**
 * Abstract base interface that cannot be implemented alone. Instead, it must be implemented by
 *     either IteratorAggregate or Iterator.
 * @link https://www.php.net/manual/en/class.traversable.php
 */
interface Traversable {}

/**
 * A TypeError may be thrown when: The value being set for a class property does not match the
 *     property's corresponding declared type. The argument type being passed to a function does not
 *     match its corresponding declared parameter type.
 * @link https://www.php.net/manual/en/class.typeerror.php
 */
class TypeError extends Error {}

/**
 * Failed to write file to disk. The value of the constant is `7`.
 * @var int
 */
const UPLOAD_ERR_CANT_WRITE = UNKNOWN;

/**
 * A PHP extension stopped the file upload. PHP does not provide a way to ascertain
 * which extension caused the file upload to stop; examining the list of loaded
 * extensions with `phpinfo` may help. The value of the constant is `8`.
 * @var int
 */
const UPLOAD_ERR_EXTENSION = UNKNOWN;

/**
 * The uploaded file exceeds the MAX_FILE_SIZE directive that was specified in the HTML
 * form. The value of the constant is `2`.
 * @var int
 */
const UPLOAD_ERR_FORM_SIZE = UNKNOWN;

/**
 * The uploaded file exceeds the upload_max_filesize directive in . The value of the
 * constant is `1`.
 * @var int
 */
const UPLOAD_ERR_INI_SIZE = UNKNOWN;

/**
 * No file was uploaded. The value of the constant is `4`.
 * @var int
 */
const UPLOAD_ERR_NO_FILE = UNKNOWN;

/**
 * Missing a temporary folder. The value of the constant is `6`.
 * @var int
 */
const UPLOAD_ERR_NO_TMP_DIR = UNKNOWN;

/**
 * There is no error, the file uploaded with success. The value of the constant is `0`.
 * @var int
 */
const UPLOAD_ERR_OK = UNKNOWN;

/**
 * The uploaded file was only partially uploaded. The value of the constant is `3`.
 * @var int
 */
const UPLOAD_ERR_PARTIAL = UNKNOWN;

/**
 * An `UnhandledMatchError` is thrown when the subject passed to a expression is not handled by
 *     any arm of the expression.
 * @link https://www.php.net/manual/en/class.unhandledmatcherror.php
 */
class UnhandledMatchError extends Error {}

/**
 * Implemented automatically by enumerations. Use `cases()` to list the cases in
 * declaration order.
 * @link https://www.php.net/manual/en/class.unitenum.php
 */
interface UnitEnum
{
    /**
     * Generates a list of cases on an enum
     * @return array An array of all defined cases of this enumeration, in order of declaration.
     * @link https://www.php.net/manual/en/unitenum.cases.php
     */
    public static function cases(): array;
}

/**
 * Thrown when an argument has a valid type but an unacceptable value.
 * @link https://www.php.net/manual/en/class.valueerror.php
 */
class ValueError extends Error {}

/**
 * `WeakMap` implements ArrayAccess, Traversable (via IteratorAggregate), and Countable, so in
 *     most cases it can be used in the same fashion as an associative array.
 * @link https://www.php.net/manual/en/class.weakmap.php
 */
class WeakMap
{
    /**
     * Counts the number of live entries in the map
     * @return int Returns the number of live entries in the map.
     * @link https://www.php.net/manual/en/weakmap.count.php
     */
    public function count(): int {}

    /**
     * Retrieve an external iterator
     * @return Iterator An instance of an object implementing `Iterator` or `Traversable`
     * @link https://www.php.net/manual/en/weakmap.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Checks whether a certain object is in the map
     * @param mixed $object Object to check for.
     * @return bool Returns `true` if the object is contained in the map, `false` otherwise.
     * @link https://www.php.net/manual/en/weakmap.offsetexists.php
     */
    public function offsetExists($object): bool {}

    /**
     * Returns the value pointed to by a certain object
     * @param mixed $object Some object contained as key in the map.
     * @return mixed Returns the value associated to the object passed as argument.
     * @link https://www.php.net/manual/en/weakmap.offsetget.php
     */
    public function offsetGet($object): mixed {}

    /**
     * Updates the map with a new key-value pair
     * @param mixed $object The object serving as key of the key-value pair.
     * @param mixed $value The arbitrary data serving as value of the key-value pair.
     * @link https://www.php.net/manual/en/weakmap.offsetset.php
     */
    public function offsetSet($object, mixed $value): void {}

    /**
     * Removes an entry from the map
     * @param mixed $object The key object to remove from the map.
     * @link https://www.php.net/manual/en/weakmap.offsetunset.php
     */
    public function offsetUnset($object): void {}
}

/**
 * Refer to an object without preventing its collection. `get()` returns null once
 * the object is gone.
 * @link https://www.php.net/manual/en/class.weakreference.php
 */
class WeakReference
{
    /**
     * Constructor that disallows instantiation
     * @link https://www.php.net/manual/en/weakreference.construct.php
     */
    public function __construct() {}

    /**
     * Create a new weak reference
     * @param object $object The object to be weakly referenced.
     * @return WeakReference Returns a new `WeakReference`, or the existing instance if there was
     *     already a `WeakReference` to the same object.
     * @link https://www.php.net/manual/en/weakreference.create.php
     */
    public static function create(object $object): WeakReference {}

    /**
     * Get a weakly referenced Object
     * @return ?object Returns the referenced `object`, or `null` if the object has been destroyed.
     * @link https://www.php.net/manual/en/weakreference.get.php
     */
    public function get(): ?object {}
}

/**
 * Indicates whether the current build of PHP is a debug build.
 * @var bool
 */
const ZEND_DEBUG_BUILD = UNKNOWN;

/**
 * Indicates whether the current build of PHP is thread safe.
 * @var bool
 */
const ZEND_THREAD_SAFE = UNKNOWN;

/**
 * Interpreter dispatch mechanism selected when the Zend VM was built.
 * @var string
 */
const ZEND_VM_KIND = UNKNOWN;

/**
 * Creates an alias for a class
 * @param string $class The original class.
 * @param string $alias The alias name for the class.
 * @param bool $autoload Whether to autoload if the original class is not found.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.class-alias.php
 */
function class_alias(string $class, string $alias, bool $autoload = true): bool {}

/**
 * Checks if the class has been defined
 * @param string $class The class name. The name is matched in a case-insensitive manner.
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return bool Returns `true` if `class` is a defined class, `false` otherwise.
 * @link https://www.php.net/manual/en/function.class-exists.php
 */
function class_exists(string $class, bool $autoload = true): bool {}

/**
 * Copy an object and apply the supplied property changes.
 */
function clone(object $object, array $withProperties = []): object {}

/**
 * Generates a backtrace
 * @param int $options This parameter is a bitmask for the following options: `debug_backtrace`
 *     options DEBUG_BACKTRACE_PROVIDE_OBJECT Whether or not to populate the "object" index.
 *     DEBUG_BACKTRACE_IGNORE_ARGS Whether or not to omit the "args" index, and thus all the
 *     function/method arguments, to save memory.
 * @param int $limit This parameter can be used to limit the number of stack frames returned. By
 *     default (`limit`=`0`) it returns all stack frames.
 * @return array Returns an array of associative `array`s. The possible returned elements are as
 *     follows:
 * @link https://www.php.net/manual/en/function.debug-backtrace.php
 */
function debug_backtrace(int $options = DEBUG_BACKTRACE_PROVIDE_OBJECT, int $limit = 0): array {}

/**
 * Prints a backtrace
 * @param int $options This parameter is a bitmask for the following options:
 *     `debug_print_backtrace` options DEBUG_BACKTRACE_IGNORE_ARGS Whether or not to omit the "args"
 *     index, and thus all the function/method arguments, to save memory.
 * @param int $limit This parameter can be used to limit the number of stack frames printed. By
 *     default (`limit`=`0`) it prints all stack frames.
 * @link https://www.php.net/manual/en/function.debug-print-backtrace.php
 */
function debug_print_backtrace(int $options = 0, int $limit = 0): void {}

/**
 * Defines a named constant
 * @param string $constant_name The name of the constant.
 * @param mixed $value The value of the constant.
 * @param bool $case_insensitive If set to `true`, the constant will be defined case-insensitive.
 *     The default behavior is case-sensitive; i.e. `CONSTANT` and `Constant` represent different
 *     values.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.define.php
 */
function define(string $constant_name, mixed $value, bool $case_insensitive = false): bool {}

/**
 * Checks whether a constant with the given name exists
 * @param string $constant_name The constant name.
 * @return bool Returns `true` if the named constant given by `constant_name` has been defined,
 *     `false` otherwise.
 * @link https://www.php.net/manual/en/function.defined.php
 */
function defined(string $constant_name): bool {}

/**
 * `exit`
 * @link https://www.php.net/manual/en/function.die.php
 */
function die(string|int $status = 0): never {}

/**
 * Checks if the enum has been defined
 * @param string $enum The enum name. The name is matched in a case-insensitive manner.
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return bool Returns `true` if `enum` is a defined enum, `false` otherwise.
 * @link https://www.php.net/manual/en/function.enum-exists.php
 */
function enum_exists(string $enum, bool $autoload = true): bool {}

/**
 * Sets which PHP errors are reported
 * @param ?int $error_level The new error_reporting level. It takes on either a bitmask, or named
 *     constants. Using named constants is strongly encouraged to ensure compatibility for future
 *     versions. As error levels are added, the range of integers increases, so older integer-based
 *     error levels will not always behave as expected.
 * @return int Returns the error_reporting level, before it is changed to `error_level`.
 * @link https://www.php.net/manual/en/function.error-reporting.php
 */
function error_reporting(?int $error_level = NULL): int {}

/**
 * Terminate the current script with a status code or message
 * @param string|int $status If `status` is a string, this function prints the `status` just
 *     before exiting. The exit code returned by PHP is `0`.
 * @return never As this terminates the PHP script, no value is returned.
 * @link https://www.php.net/manual/en/function.exit.php
 */
function exit(string|int $status = 0): never {}

/**
 * Find out whether an extension is loaded
 * @param string $extension The extension name. This parameter is case-insensitive.
 * @return bool Returns `true` if the extension identified by `extension` is loaded, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.extension-loaded.php
 */
function extension_loaded(string $extension): bool {}

/**
 * Return an item from the argument list
 * @param int $position The argument offset. Function arguments are counted starting from zero.
 * @return mixed Returns the specified argument, or `false` on error.
 * @link https://www.php.net/manual/en/function.func-get-arg.php
 */
function func_get_arg(int $position): mixed {}

/**
 * Returns an array comprising a function's argument list
 * @return array Returns an array in which each element is a copy of the corresponding member of
 *     the current user-defined function's argument list.
 * @link https://www.php.net/manual/en/function.func-get-args.php
 */
function func_get_args(): array {}

/**
 * Returns the number of arguments passed to the function
 * @return int Returns the number of arguments passed into the current user-defined function.
 * @link https://www.php.net/manual/en/function.func-num-args.php
 */
function func_num_args(): int {}

/**
 * Return `true` if the given function has been defined
 * @param string $function The function name, as a string.
 * @return bool Returns `true` if `function` exists and is a function, `false` otherwise.
 * @link https://www.php.net/manual/en/function.function-exists.php
 */
function function_exists(string $function): bool {}

/**
 * Forces collection of any existing garbage cycles
 * @return int Returns the number of values collected by the cycle collector. A single cycle can
 *     contribute more than one value to this count.
 * @link https://www.php.net/manual/en/function.gc-collect-cycles.php
 */
function gc_collect_cycles(): int {}

/**
 * Deactivates the circular reference collector
 * @link https://www.php.net/manual/en/function.gc-disable.php
 */
function gc_disable(): void {}

/**
 * Activates the circular reference collector
 * @link https://www.php.net/manual/en/function.gc-enable.php
 */
function gc_enable(): void {}

/**
 * Returns status of the circular reference collector
 * @return bool Returns `true` if the garbage collector is enabled, `false` otherwise.
 * @link https://www.php.net/manual/en/function.gc-enabled.php
 */
function gc_enabled(): bool {}

/**
 * Reclaims memory used by the Zend Engine memory manager
 * @return int Returns the number of bytes freed.
 * @link https://www.php.net/manual/en/function.gc-mem-caches.php
 */
function gc_mem_caches(): int {}

/**
 * Gets information about the garbage collector
 * @return array Returns an associative array with the following elements: `"runs"` `"collected"`
 *     `"threshold"` `"roots"` `"running"` `"protected"` `"full"` `"buffer_size"` `"application_time"`
 *     `"collector_time"` `"destructor_time"` `"free_time"`
 * @link https://www.php.net/manual/en/function.gc-status.php
 */
function gc_status(): array {}

/**
 * The "Late Static Binding" class name
 * @return string Returns the class name.
 * @link https://www.php.net/manual/en/function.get-called-class.php
 */
function get_called_class(): string {}

/**
 * Returns the name of the class of an object
 * @param object $object The tested object.
 * @return string Returns the name of the class of which `object` is an instance.
 * @link https://www.php.net/manual/en/function.get-class.php
 */
function get_class(object $object = null): string {}

/**
 * Gets the class methods' names
 * @param object|string $object_or_class The class name or an object instance
 * @return array Returns an array of method names defined for the class specified by
 *     `object_or_class`.
 * @link https://www.php.net/manual/en/function.get-class-methods.php
 */
function get_class_methods(object|string $object_or_class): array {}

/**
 * Get the default properties of the class
 * @param string $class The class name
 * @return array Returns an associative array of declared properties visible from the current
 *     scope, with their default value. The resulting array elements are in the form of `varname =>
 *     value`.
 * @link https://www.php.net/manual/en/function.get-class-vars.php
 */
function get_class_vars(string $class): array {}

/**
 * Returns an array with the name of the defined classes
 * @return array Returns an array of the names of the declared classes in the current script.
 * @link https://www.php.net/manual/en/function.get-declared-classes.php
 */
function get_declared_classes(): array {}

/**
 * Returns an array of all declared interfaces
 * @return array Returns an array of the names of the declared interfaces in the current script.
 * @link https://www.php.net/manual/en/function.get-declared-interfaces.php
 */
function get_declared_interfaces(): array {}

/**
 * Returns an array of all declared traits
 * @return array Returns an array with names of all declared traits in values.
 * @link https://www.php.net/manual/en/function.get-declared-traits.php
 */
function get_declared_traits(): array {}

/**
 * Returns an associative array with the names of all the constants and their values
 * @param bool $categorize Causing this function to return a multi-dimensional array with
 *     categories in the keys of the first dimension and constants and their values in the second
 *     dimension.
 * @return array Returns an array of constant name => constant value array, optionally grouped by
 *     extension name registering the constant.
 * @link https://www.php.net/manual/en/function.get-defined-constants.php
 */
function get_defined_constants(bool $categorize = false): array {}

/**
 * Returns an array of all defined functions
 * @param bool $exclude_disabled Whether disabled functions should be excluded from the return
 *     value. This parameter has no effect since PHP 8.0.0.
 * @return array Returns a multidimensional array containing a list of all defined functions, both
 *     built-in (internal) and user-defined. The internal functions will be accessible via
 *     `$arr["internal"]`, and the user defined ones using `$arr["user"]` (see example below).
 * @link https://www.php.net/manual/en/function.get-defined-functions.php
 */
function get_defined_functions(bool $exclude_disabled = true): array {}

/**
 * Returns an array of all defined variables
 * @return array A multidimensional array with all the variables.
 * @link https://www.php.net/manual/en/function.get-defined-vars.php
 */
function get_defined_vars(): array {}

/**
 * Gets the user-defined error handler function
 * @return ?callable Returns the currently defined error handler (if any). If the built-in error
 *     handler is used `null` is returned.
 * @link https://www.php.net/manual/en/function.get-error-handler.php
 */
function get_error_handler(): ?callable {}

/**
 * Gets the user-defined exception handler function
 * @return ?callable Returns the currently defined exception handler. If no handler is defined,
 *     `null` is returned.
 * @link https://www.php.net/manual/en/function.get-exception-handler.php
 */
function get_exception_handler(): ?callable {}

/**
 * Returns an array with the names of the functions of a module
 * @param string $extension The module name, case-insensitive.
 * @return array|false Returns an array with all the functions, or `false` if `extension` is not a
 *     valid extension.
 * @link https://www.php.net/manual/en/function.get-extension-funcs.php
 */
function get_extension_funcs(string $extension): array|false {}

/**
 * Returns an array with the names of included or required files
 * @return array Returns an array of the names of all files.
 * @link https://www.php.net/manual/en/function.get-included-files.php
 */
function get_included_files(): array {}

/**
 * Returns an array with the names of all modules compiled and loaded
 * @param bool $zend_extensions Only return Zend extensions, if not then regular extensions, like
 *     mysqli are listed. Defaults to `false` (return regular extensions).
 * @return array Returns an indexed array of all the modules names.
 * @link https://www.php.net/manual/en/function.get-loaded-extensions.php
 */
function get_loaded_extensions(bool $zend_extensions = false): array {}

/**
 * Returns an array of mangled object properties
 * @param object $object An object instance.
 * @return array Returns an `array` containing all properties, regardless of visibility, of
 *     `object`.
 * @link https://www.php.net/manual/en/function.get-mangled-object-vars.php
 */
function get_mangled_object_vars(object $object): array {}

/**
 * Gets the properties of the given object
 * @param object $object An object instance.
 * @return array Returns an associative array of defined object accessible non-static properties
 *     for the specified `object` in scope.
 * @link https://www.php.net/manual/en/function.get-object-vars.php
 */
function get_object_vars(object $object): array {}

/**
 * Retrieves the parent class name for object or class
 * @param object|string $object_or_class The tested object or class name.
 * @return string|false Returns the name of the parent class of the class of which
 *     `object_or_class` is an instance or the name.
 * @link https://www.php.net/manual/en/function.get-parent-class.php
 */
function get_parent_class(object|string $object_or_class = null): string|false {}

/**
 * `get_included_files`
 * @link https://www.php.net/manual/en/function.get-required-files.php
 */
function get_required_files(): array {}

/**
 * Returns an integer identifier for the given resource
 * @param mixed $resource The evaluated resource handle.
 * @return int The `int` identifier for the given `resource`.
 * @link https://www.php.net/manual/en/function.get-resource-id.php
 */
function get_resource_id($resource): int {}

/**
 * Returns the resource type
 * @param mixed $resource The evaluated resource handle.
 * @return string If the given `resource` is a resource, this function will return a string
 *     representing its type. If the type is not identified by this function, the return value will be
 *     the string `Unknown`.
 * @link https://www.php.net/manual/en/function.get-resource-type.php
 */
function get_resource_type($resource): string {}

/**
 * Returns active resources
 * @param ?string $type If defined, this will cause `get_resources` to only return resources of
 *     the given type. A list of resource types is available.
 * @return array Returns an `array` of currently active resources, indexed by resource number.
 * @link https://www.php.net/manual/en/function.get-resources.php
 */
function get_resources(?string $type = NULL): array {}

/**
 * Checks if the interface has been defined
 * @param string $interface The interface name
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return bool Returns `true` if the interface given by `interface` has been defined, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.interface-exists.php
 */
function interface_exists(string $interface, bool $autoload = true): bool {}

/**
 * Checks whether the object is of a given type or subtype
 * @param mixed $object_or_class A class name or an object instance.
 * @param string $class The class or interface name
 * @param bool $allow_string If this parameter is set to `false`, a string class name as
 *     `object_or_class` is not allowed. This also prevents calling the autoloader if the class
 *     doesn't exist.
 * @return bool Returns `true` if `object_or_class` is the `class` object type, or has `class` as
 *     one of its supertypes, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-a.php
 */
function is_a(mixed $object_or_class, string $class, bool $allow_string = false): bool {}

/**
 * Checks if the object has this class as one of its parents or implements it
 * @param mixed $object_or_class A class name or an object instance. No error is generated if the
 *     class does not exist.
 * @param string $class The class name
 * @param bool $allow_string If this parameter is set to false, a string class name as
 *     `object_or_class` is not allowed. This also prevents calling the autoloader if the class
 *     doesn't exist.
 * @return bool This function returns `true` if the object `object_or_class`, belongs to a class
 *     which is a subclass of `class`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-subclass-of.php
 */
function is_subclass_of(mixed $object_or_class, string $class, bool $allow_string = true): bool {}

/**
 * Checks if the class method exists
 * @param mixed $object_or_class An object instance or a class name
 * @param string $method The method name
 * @return bool Returns `true` if the method given by `method` has been defined for the given
 *     `object_or_class`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.method-exists.php
 */
function method_exists($object_or_class, string $method): bool {}

/**
 * Checks if the object or class has a property
 * @param mixed $object_or_class The class name or an object of the class to test for
 * @param string $property The name of the property
 * @return bool Returns `true` if the property exists, `false` if it doesn't exist.
 * @link https://www.php.net/manual/en/function.property-exists.php
 */
function property_exists($object_or_class, string $property): bool {}

/**
 * Restores the previous error handler function
 * @link https://www.php.net/manual/en/function.restore-error-handler.php
 */
function restore_error_handler(): true {}

/**
 * Restores the previously defined exception handler function
 * @link https://www.php.net/manual/en/function.restore-exception-handler.php
 */
function restore_exception_handler(): true {}

/**
 * Sets a user-defined error handler function
 * @param ?callable $callback If `null` is passed, no user-defined handler is left active and
 *     errors fall back to the built-in error handler. The handler that was active until then is still
 *     saved on the stack and can be brought back with `restore_error_handler`. Otherwise, the handler
 *     is a callback with the following signature:
 * @param int $error_levels Can be used to mask the triggering of the `callback` function just
 *     like the error_reporting ini setting controls which errors are shown. Without this mask set the
 *     `callback` will be called for every error regardless to the setting of the error_reporting
 *     setting.
 * @return mixed Returns the previously defined error handler (if any), as the exact value that
 *     was passed to `set_error_handler` to define it. If the built-in error handler is used `null` is
 *     returned.
 * @link https://www.php.net/manual/en/function.set-error-handler.php
 */
function set_error_handler(?callable $callback, int $error_levels = E_ALL) {}

/**
 * Sets a user-defined exception handler function
 * @param ?callable $callback The function to be called when an uncaught exception occurs. This
 *     handler function needs to accept one parameter, which will be the `Throwable` object that was
 *     thrown. Both `Error` and `Exception` implement the `Throwable` interface. This is the handler
 *     signature:
 * @return mixed Returns the previously defined exception handler, as the exact value that was
 *     passed to `set_exception_handler` to define it, or `null` on error. If no previous handler was
 *     defined, `null` is also returned.
 * @link https://www.php.net/manual/en/function.set-exception-handler.php
 */
function set_exception_handler(?callable $callback) {}

/**
 * A generic empty class with dynamic properties.
 * @link https://www.php.net/manual/en/class.stdclass.php
 */
class stdClass {}

/**
 * Binary safe case-insensitive string comparison
 * @param string $string1 The first string
 * @param string $string2 The second string
 * @link https://www.php.net/manual/en/function.strcasecmp.php
 */
function strcasecmp(string $string1, string $string2): int {}

/**
 * Binary safe string comparison
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @link https://www.php.net/manual/en/function.strcmp.php
 */
function strcmp(string $string1, string $string2): int {}

/**
 * Return the length in **bytes**. To count characters use `mb_strlen` with the correct encoding.
 * @param string $string The `string` being measured for length.
 * @return int The length of the `string` in bytes.
 * @link https://www.php.net/manual/en/function.strlen.php
 */
function strlen(string $string): int {}

/**
 * Binary safe case-insensitive string comparison of the first n characters
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @param int $length The length of strings to be used in the comparison.
 * @link https://www.php.net/manual/en/function.strncasecmp.php
 */
function strncasecmp(string $string1, string $string2, int $length): int {}

/**
 * Binary safe string comparison of the first n characters
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @param int $length Number of characters to use in the comparison.
 * @link https://www.php.net/manual/en/function.strncmp.php
 */
function strncmp(string $string1, string $string2, int $length): int {}

/**
 * Checks if the trait exists
 * @param string $trait Name of the trait to check
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return bool Returns `true` if trait exists, and `false` otherwise.
 * @link https://www.php.net/manual/en/function.trait-exists.php
 */
function trait_exists(string $trait, bool $autoload = true): bool {}

/**
 * Generates a user-level error/warning/notice message
 * @param string $message The designated error message for this error. It's limited to 1024 bytes
 *     in length. Any additional characters beyond 1024 bytes will be truncated.
 * @param int $error_level The designated error type for this error. It only works with the
 *     `E_USER_*` family of constants, and will default to `E_USER_NOTICE`.
 * @link https://www.php.net/manual/en/function.trigger-error.php
 */
function trigger_error(string $message, int $error_level = E_USER_NOTICE): true {}

/**
 * `trigger_error`
 * @link https://www.php.net/manual/en/function.user-error.php
 */
function user_error(string $message, int $error_level = E_USER_NOTICE): true {}

/**
 * Gets the version of the current Zend engine
 * @return string Returns the Zend Engine version number, as a string.
 * @link https://www.php.net/manual/en/function.zend-version.php
 */
function zend_version(): string {}
