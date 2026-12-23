<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Select the getter or setter when inspecting a property with
 * `ReflectionProperty::getHook()`.
 * @link https://www.php.net/manual/en/enum.propertyhooktype.php
 */
class PropertyHookType
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * Inspect value metadata at runtime. Access the underlying string of an enum case.
     * @var string
     */
    public $value;

    /**
     * Select the corresponding property access hook when inspecting a reflected
     * property.
     * @var PropertyHookType
     */
    public const Get = UNKNOWN;

    /**
     * Select the corresponding property access hook when inspecting a reflected
     * property.
     * @var PropertyHookType
     */
    public const Set = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}

    /**
     * Look up a case by backing value. An unknown value raises `ValueError`.
     */
    public static function from(string|int $value): static {}

    /**
     * Look up a case by backing value, returning `null` if there is no match.
     */
    public static function tryFrom(string|int $value): ?static {}
}

/**
 * The reflection class.
 * @link https://www.php.net/manual/en/class.reflection.php
 */
class Reflection
{
    /**
     * Gets modifier names
     * @param int $modifiers Bitfield of the modifiers to get.
     * @return array An array of modifier names.
     * @link https://www.php.net/manual/en/reflection.getmodifiernames.php
     */
    public static function getModifierNames(int $modifiers): array {}
}

/**
 * The `ReflectionAttribute` class provides information about an Attribute.
 * @link https://www.php.net/manual/en/class.reflectionattribute.php
 */
class ReflectionAttribute
{
    /**
     * The name of the attribute.
     * @var string
     */
    public $name;

    /**
     * Retrieve attributes using an `instanceof` check. Used as the `flags`
     * argument of `ReflectionClass::getAttributes` and the equivalent methods of
     * the other reflection classes.
     * @var int
     */
    public const IS_INSTANCEOF = UNKNOWN;

    /**
     * Format this reflection object for display.
     */
    public function __toString(): string {}

    /**
     * Gets the arguments passed to the attribute
     * @return array The arguments passed to the attribute, with integer keys for positional arguments
     *     and string keys for named arguments.
     * @link https://www.php.net/manual/en/reflectionattribute.getarguments.php
     */
    public function getArguments(): array {}

    /**
     * Gets the name of the attribute
     * @return string The name of the attribute.
     * @link https://www.php.net/manual/en/reflectionattribute.getname.php
     */
    public function getName(): string {}

    /**
     * Returns the target on which the attribute is declared
     * @return int Returns the corresponding `Attribute::TARGET_*` constant. The permitted targets of
     *     the attribute class can instead be obtained from the flags property of its `Attribute`
     *     instance.
     * @link https://www.php.net/manual/en/reflectionattribute.gettarget.php
     */
    public function getTarget(): int {}

    /**
     * Returns whether the attribute of this name has been repeated on a code element
     * @return bool Returns `true` when attribute is used repeatedly, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionattribute.isrepeated.php
     */
    public function isRepeated(): bool {}

    /**
     * Instantiates the attribute class represented by this ReflectionAttribute class and arguments
     * @return object New instance of the attribute.
     * @link https://www.php.net/manual/en/reflectionattribute.newinstance.php
     */
    public function newInstance(): object {}
}

/**
 * The `ReflectionClass` class reports information about a class.
 * @link https://www.php.net/manual/en/class.reflectionclass.php
 */
class ReflectionClass
{
    /**
     * Name of the class. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Indicates the class is abstract because of its definition.
     * @var int
     */
    public const IS_EXPLICIT_ABSTRACT = UNKNOWN;

    /**
     * Indicates the class is final.
     * @var int
     */
    public const IS_FINAL = UNKNOWN;

    /**
     * Indicates the class is abstract because it has some abstract methods.
     * @var int
     */
    public const IS_IMPLICIT_ABSTRACT = UNKNOWN;

    /**
     * Indicates the class is readonly.
     * @var int
     */
    public const IS_READONLY = UNKNOWN;

    /**
     * By default, the object destructor is called (if any) before making it lazy.
     * This provides safety regarding any preexisting state in the object. This
     * flag disables that behavior, allowing objects to be reset as lazy without
     * calling the destructor.
     * @var int
     */
    public const SKIP_DESTRUCTOR = UNKNOWN;

    /**
     * By default, serializing a lazy object triggers its initialization. Setting
     * this flag prevents initialization, allowing lazy objects to be serialized
     * without being initialized.
     * @var int
     */
    public const SKIP_INITIALIZATION_ON_SERIALIZE = UNKNOWN;

    /**
     * Constructs a ReflectionClass
     * @param object|string $objectOrClass Either a `string` containing the name of the class to
     *     reflect, or an `object`.
     * @link https://www.php.net/manual/en/reflectionclass.construct.php
     */
    public function __construct(object|string $objectOrClass) {}

    /**
     * Returns the string representation of the ReflectionClass object
     * @return string A string representation of this `ReflectionClass` instance.
     * @link https://www.php.net/manual/en/reflectionclass.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets Attributes
     * @return array Array of attributes, as a `ReflectionAttribute` object.
     * @link https://www.php.net/manual/en/reflectionclass.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * Gets defined constant
     * @param string $name The name of the class constant to get.
     * @return mixed Value of the constant with the name `name`. Returns `false` if the constant was
     *     not found in the class.
     * @link https://www.php.net/manual/en/reflectionclass.getconstant.php
     */
    public function getConstant(string $name): mixed {}

    /**
     * Gets constants
     * @param ?int $filter The optional filter, for filtering desired constant visibilities. It's
     *     configured using the ReflectionClassConstant constants, and defaults to all constant
     *     visibilities.
     * @return array An `array` of constants, where the keys hold the name and the values the value of
     *     the constants.
     * @link https://www.php.net/manual/en/reflectionclass.getconstants.php
     */
    public function getConstants(?int $filter = NULL): array {}

    /**
     * Gets the constructor of the class
     * @return ?ReflectionMethod A `ReflectionMethod` object reflecting the class' constructor, or
     *     `null` if the class has no constructor.
     * @link https://www.php.net/manual/en/reflectionclass.getconstructor.php
     */
    public function getConstructor(): ?ReflectionMethod {}

    /**
     * Gets default properties
     * @return array An `array` of default properties, with the key being the name of the property and
     *     the value being the default value of the property or `null` if the property doesn't have a
     *     default value. The function does not distinguish between static and non static properties and
     *     does not take visibility modifiers into account.
     * @link https://www.php.net/manual/en/reflectionclass.getdefaultproperties.php
     */
    public function getDefaultProperties(): array {}

    /**
     * Gets doc comments
     * @return string|false The doc comment if it exists, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionclass.getdoccomment.php
     */
    public function getDocComment(): string|false {}

    /**
     * Gets end line
     * @return int|false The ending line number of the user defined class, or `false` if unknown.
     * @link https://www.php.net/manual/en/reflectionclass.getendline.php
     */
    public function getEndLine(): int|false {}

    /**
     * Gets a `ReflectionExtension` object for the extension which defined the class
     * @return ?ReflectionExtension A `ReflectionExtension` object representing the extension which
     *     defined the class, or `null` for user-defined classes.
     * @link https://www.php.net/manual/en/reflectionclass.getextension.php
     */
    public function getExtension(): ?ReflectionExtension {}

    /**
     * Gets the name of the extension which defined the class
     * @return string|false The name of the extension which defined the class, or `false` for
     *     user-defined classes.
     * @link https://www.php.net/manual/en/reflectionclass.getextensionname.php
     */
    public function getExtensionName(): string|false {}

    /**
     * Gets the filename of the file in which the class has been defined
     * @return string|false Returns the filename of the file in which the class has been defined. If
     *     the class is defined in the PHP core or in a PHP extension, `false` is returned.
     * @link https://www.php.net/manual/en/reflectionclass.getfilename.php
     */
    public function getFileName(): string|false {}

    /**
     * Gets the interface names
     * @return array A numerical array with interface names as the values.
     * @link https://www.php.net/manual/en/reflectionclass.getinterfacenames.php
     */
    public function getInterfaceNames(): array {}

    /**
     * Gets the interfaces
     * @return array An associative `array` of interfaces, with keys as interface names and the array
     *     values as `ReflectionClass` objects.
     * @link https://www.php.net/manual/en/reflectionclass.getinterfaces.php
     */
    public function getInterfaces(): array {}

    /**
     * Gets lazy initializer
     * @param object $object The object from which to get the initializer.
     * @return ?callable Returns the initializer if the object is an uninitialized lazy object, `null`
     *     otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.getlazyinitializer.php
     */
    public function getLazyInitializer(object $object): ?callable {}

    /**
     * Gets a `ReflectionMethod` for a class method
     * @param string $name The method name to reflect.
     * @return ReflectionMethod A `ReflectionMethod`.
     * @link https://www.php.net/manual/en/reflectionclass.getmethod.php
     */
    public function getMethod(string $name): ReflectionMethod {}

    /**
     * Gets an array of methods
     * @param ?int $filter Filter the results to include only methods with certain attributes.
     *     Defaults to no filtering.
     * @return array An `array` of `ReflectionMethod` objects reflecting each method.
     * @link https://www.php.net/manual/en/reflectionclass.getmethods.php
     */
    public function getMethods(?int $filter = NULL): array {}

    /**
     * Gets the class modifiers
     * @return int Returns bitmask of modifier constants.
     * @link https://www.php.net/manual/en/reflectionclass.getmodifiers.php
     */
    public function getModifiers(): int {}

    /**
     * Gets class name
     * @return string The class name.
     * @link https://www.php.net/manual/en/reflectionclass.getname.php
     */
    public function getName(): string {}

    /**
     * Gets namespace name
     * @return string The namespace name.
     * @link https://www.php.net/manual/en/reflectionclass.getnamespacename.php
     */
    public function getNamespaceName(): string {}

    /**
     * Gets parent class
     * @return ReflectionClass|false A `ReflectionClass` or `false` if there's no parent.
     * @link https://www.php.net/manual/en/reflectionclass.getparentclass.php
     */
    public function getParentClass(): ReflectionClass|false {}

    /**
     * Gets properties
     * @param ?int $filter The optional filter, for filtering desired property types. It's configured
     *     using the ReflectionProperty constants, and defaults to all property types.
     * @return array An array of `ReflectionProperty` objects.
     * @link https://www.php.net/manual/en/reflectionclass.getproperties.php
     */
    public function getProperties(?int $filter = NULL): array {}

    /**
     * Gets a `ReflectionProperty` for a class's property
     * @param string $name The property name.
     * @return ReflectionProperty A `ReflectionProperty`.
     * @link https://www.php.net/manual/en/reflectionclass.getproperty.php
     */
    public function getProperty(string $name): ReflectionProperty {}

    /**
     * Gets a `ReflectionClassConstant` for a class's constant
     * @param string $name The class constant name.
     * @return ReflectionClassConstant|false A `ReflectionClassConstant`, Returns false on failure..
     * @link https://www.php.net/manual/en/reflectionclass.getreflectionconstant.php
     */
    public function getReflectionConstant(string $name): ReflectionClassConstant|false {}

    /**
     * Gets class constants
     * @param ?int $filter The optional filter, for filtering desired constant visibilities. It's
     *     configured using the ReflectionClassConstant constants, and defaults to all constant
     *     visibilities.
     * @return array An array of `ReflectionClassConstant` objects.
     * @link https://www.php.net/manual/en/reflectionclass.getreflectionconstants.php
     */
    public function getReflectionConstants(?int $filter = NULL): array {}

    /**
     * Gets short name
     * @return string The class short name.
     * @link https://www.php.net/manual/en/reflectionclass.getshortname.php
     */
    public function getShortName(): string {}

    /**
     * Gets starting line number
     * @return int|false The starting line number, as an `int`, or `false` if unknown.
     * @link https://www.php.net/manual/en/reflectionclass.getstartline.php
     */
    public function getStartLine(): int|false {}

    /**
     * Gets static properties
     * @return array The static properties, as an `array`.
     * @link https://www.php.net/manual/en/reflectionclass.getstaticproperties.php
     */
    public function getStaticProperties(): array {}

    /**
     * Gets static property value
     * @param string $name The name of the static property for which to return a value.
     * @param mixed $default A default value to return in case the class does not declare a static
     *     property with the given `name`. If the property does not exist and this argument is omitted, a
     *     `ReflectionException` is thrown.
     * @return mixed The value of the static property.
     * @link https://www.php.net/manual/en/reflectionclass.getstaticpropertyvalue.php
     */
    public function getStaticPropertyValue(string $name, mixed $default = null): mixed {}

    /**
     * Returns an array of trait aliases
     * @return array Returns an array with new method names in keys and original names (in the format
     *     `"TraitName::original"`) in values.
     * @link https://www.php.net/manual/en/reflectionclass.gettraitaliases.php
     */
    public function getTraitAliases(): array {}

    /**
     * Returns an array of names of traits used by this class
     * @return array Returns an array with trait names in values.
     * @link https://www.php.net/manual/en/reflectionclass.gettraitnames.php
     */
    public function getTraitNames(): array {}

    /**
     * Returns an array of traits used by this class
     * @return array Returns an array with trait names in keys and instances of trait's
     *     `ReflectionClass` in values.
     * @link https://www.php.net/manual/en/reflectionclass.gettraits.php
     */
    public function getTraits(): array {}

    /**
     * Checks if constant is defined
     * @param string $name The name of the constant being checked for.
     * @return bool `true` if the constant is defined, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionclass.hasconstant.php
     */
    public function hasConstant(string $name): bool {}

    /**
     * Checks if method is defined
     * @param string $name Name of the method being checked for.
     * @return bool `true` if it has the method, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclass.hasmethod.php
     */
    public function hasMethod(string $name): bool {}

    /**
     * Checks if property is defined
     * @param string $name Name of the property being checked for.
     * @return bool `true` if it has the property, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclass.hasproperty.php
     */
    public function hasProperty(string $name): bool {}

    /**
     * Implements interface
     * @param ReflectionClass|string $interface The interface name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/reflectionclass.implementsinterface.php
     */
    public function implementsInterface(ReflectionClass|string $interface): bool {}

    /**
     * Checks if in namespace
     * @return bool Returns `true` if the class is in specified namespace or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.innamespace.php
     */
    public function inNamespace(): bool {}

    /**
     * Forces initialization of a lazy object
     * @param object $object The object to initialize.
     * @return object If `object` is a lazy proxy, returns its real instance. Otherwise, returns
     *     `object` itself.
     * @link https://www.php.net/manual/en/reflectionclass.initializelazyobject.php
     */
    public function initializeLazyObject(object $object): object {}

    /**
     * Checks if class is abstract
     * @return bool Returns `true` if the class is abstract or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isabstract.php
     */
    public function isAbstract(): bool {}

    /**
     * Checks if class is anonymous
     * @return bool Returns `true` if the class is anonymous or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isanonymous.php
     */
    public function isAnonymous(): bool {}

    /**
     * Returns whether this class is cloneable
     * @return bool Returns `true` if the class is cloneable, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.iscloneable.php
     */
    public function isCloneable(): bool {}

    /**
     * Returns whether this is an enum
     * @return bool Returns `true` if this is an enum, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isenum.php
     */
    public function isEnum(): bool {}

    /**
     * Checks if class is final
     * @return bool Returns `true` if the class is final or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isfinal.php
     */
    public function isFinal(): bool {}

    /**
     * Checks class for instance
     * @param object $object The object being compared to.
     * @return bool Returns `true` if the object is an instance of the class, or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isinstance.php
     */
    public function isInstance(object $object): bool {}

    /**
     * Checks if the class is instantiable
     * @return bool Returns `true` if the class is instantiable or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isinstantiable.php
     */
    public function isInstantiable(): bool {}

    /**
     * Checks if the class is an interface
     * @return bool Returns `true` if the class is an interface or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isinterface.php
     */
    public function isInterface(): bool {}

    /**
     * Checks if class is defined internally by an extension, or the core
     * @return bool Returns `true` if the class is defined internally by an extension or core, or
     *     `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isinternal.php
     */
    public function isInternal(): bool {}

    /**
     * Check whether this class is iterable
     * @return bool Returns `true` if the class is iterable or `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isiterable.php
     */
    public function isIterable(): bool {}

    /**
     * `ReflectionClass::isIterable`
     * @link https://www.php.net/manual/en/reflectionclass.isiterateable.php
     */
    public function isIterateable(): bool {}

    /**
     * Checks if class is readonly
     * @return bool `true` if a class is readonly, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isreadonly.php
     */
    public function isReadOnly(): bool {}

    /**
     * Checks if a subclass
     * @param ReflectionClass|string $class Either the name of the class as `string` or a
     *     `ReflectionClass` object of the class to check against.
     * @return bool Returns `true` if the class is a subclass of the specified class or interface, or
     *     `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.issubclassof.php
     */
    public function isSubclassOf(ReflectionClass|string $class): bool {}

    /**
     * Returns whether this is a trait
     * @return bool Returns `true` if this is a trait, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.istrait.php
     */
    public function isTrait(): bool {}

    /**
     * Checks if an object is lazy and uninitialized
     * @param object $object The object to check.
     * @return bool Returns `true` if `object` is an uninitialized lazy object, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclass.isuninitializedlazyobject.php
     */
    public function isUninitializedLazyObject(object $object): bool {}

    /**
     * Checks if user defined
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/reflectionclass.isuserdefined.php
     */
    public function isUserDefined(): bool {}

    /**
     * Marks a lazy object as initialized without calling the initializer or factory
     * @param object $object The object to mark as initialized.
     * @return object Returns `object`.
     * @link https://www.php.net/manual/en/reflectionclass.marklazyobjectasinitialized.php
     */
    public function markLazyObjectAsInitialized(object $object): object {}

    /**
     * Creates a new class instance from given arguments
     * @param mixed $args Accepts a variable number of arguments which are passed to the class
     *     constructor, much like `call_user_func`.
     * @link https://www.php.net/manual/en/reflectionclass.newinstance.php
     */
    public function newInstance(mixed ...$args): object {}

    /**
     * Creates a new class instance from given arguments
     * @param array $args The parameters to be passed to the class constructor as an `array`.
     * @return ?object Returns a new instance of the class, or `null` on failure.
     * @link https://www.php.net/manual/en/reflectionclass.newinstanceargs.php
     */
    public function newInstanceArgs(array $args = []): ?object {}

    /**
     * Creates a new class instance without invoking the constructor
     * @link https://www.php.net/manual/en/reflectionclass.newinstancewithoutconstructor.php
     */
    public function newInstanceWithoutConstructor(): object {}

    /**
     * Creates a new lazy ghost instance
     * @param callable $initializer The initializer is a callback with the following signature:
     * @param int $options `options` can be a combination of the following flags:
     *     `ReflectionClass::SKIP_INITIALIZATION_ON_SERIALIZE` By default, serializing a lazy object
     *     triggers its initialization. Setting this flag prevents initialization, allowing lazy objects
     *     to be serialized without being initialized.
     * @return object Returns a lazy ghost instance. If the object has no properties, or if all its
     *     properties are static or virtual, a normal (non-lazy) instance is returned. See also Lifecycle
     *     of Lazy Objects.
     * @link https://www.php.net/manual/en/reflectionclass.newlazyghost.php
     */
    public function newLazyGhost(callable $initializer, int $options = 0): object {}

    /**
     * Creates a new lazy proxy instance
     * @param callable $factory The factory is a callback with the following signature:
     * @return object Returns a lazy proxy instance. If the object has no properties, or if all its
     *     properties are static or virtual, a normal (non-lazy) instance is returned. See also Lifecycle
     *     of Lazy Objects.
     * @link https://www.php.net/manual/en/reflectionclass.newlazyproxy.php
     */
    public function newLazyProxy(callable $factory, int $options = 0): object {}

    /**
     * Resets an object and marks it as lazy
     * @param object $object A non-lazy object, or an initialized lazy object.
     * @param callable $initializer An initializer callback with the same signature and purpose as in
     *     `ReflectionClass::newLazyGhost`.
     * @param int $options `options` can be a combination of the following flags:
     *     `ReflectionClass::SKIP_INITIALIZATION_ON_SERIALIZE` By default, serializing a lazy object
     *     triggers its initialization. Setting this flag prevents initialization, allowing lazy objects
     *     to be serialized without being initialized.
     * @link https://www.php.net/manual/en/reflectionclass.resetaslazyghost.php
     */
    public function resetAsLazyGhost(object $object, callable $initializer, int $options = 0): void {}

    /**
     * Resets an object and marks it as lazy
     * @param object $object A non-lazy object, or an initialized lazy object.
     * @param callable $factory An factory callback with the same signature and purpose as in
     *     `ReflectionClass::newLazyProxy`.
     * @link https://www.php.net/manual/en/reflectionclass.resetaslazyproxy.php
     */
    public function resetAsLazyProxy(object $object, callable $factory, int $options = 0): void {}

    /**
     * Sets static property value
     * @param string $name Property name.
     * @param mixed $value New property value.
     * @link https://www.php.net/manual/en/reflectionclass.setstaticpropertyvalue.php
     */
    public function setStaticPropertyValue(string $name, mixed $value): void {}
}

/**
 * The `ReflectionClassConstant` class reports information about a class constant.
 * @link https://www.php.net/manual/en/class.reflectionclassconstant.php
 */
class ReflectionClassConstant
{
    /**
     * Name of the class where the class constant is defined. Read-only, throws
     * `ReflectionException` in attempt to write.
     * @var string
     */
    public $class;

    /**
     * Name of the class constant. Read-only, throws `ReflectionException` in
     * attempt to write.
     * @var string
     */
    public $name;

    /**
     * Indicates final constants. Available as of PHP 8.1.0.
     * @var int
     */
    public const IS_FINAL = UNKNOWN;

    /**
     * Indicates private constants. Prior to PHP 7.4.0, the value was `1024`.
     * @var int
     */
    public const IS_PRIVATE = UNKNOWN;

    /**
     * Indicates protected constants. Prior to PHP 7.4.0, the value was `512`.
     * @var int
     */
    public const IS_PROTECTED = UNKNOWN;

    /**
     * Indicates public constants. Prior to PHP 7.4.0, the value was `256`.
     * @var int
     */
    public const IS_PUBLIC = UNKNOWN;

    /**
     * Constructs a ReflectionClassConstant
     * @param object|string $class Either a `string` containing the name of the class to reflect, or
     *     an `object`.
     * @param string $constant The name of the class constant.
     * @link https://www.php.net/manual/en/reflectionclassconstant.construct.php
     */
    public function __construct(object|string $class, string $constant) {}

    /**
     * Returns the string representation of the ReflectionClassConstant object
     * @return string A string representation of this `ReflectionClassConstant` instance.
     * @link https://www.php.net/manual/en/reflectionclassconstant.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets Attributes
     * @return array Array of attributes, as a `ReflectionAttribute` object.
     * @link https://www.php.net/manual/en/reflectionclassconstant.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * Gets declaring class
     * @return ReflectionClass A `ReflectionClass` object.
     * @link https://www.php.net/manual/en/reflectionclassconstant.getdeclaringclass.php
     */
    public function getDeclaringClass(): ReflectionClass {}

    /**
     * Gets doc comments
     * @return string|false The doc comment if it exists, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.getdoccomment.php
     */
    public function getDocComment(): string|false {}

    /**
     * Gets the class constant modifiers
     * @return int A numeric representation of the modifiers. The actual meaning of these modifiers
     *     are described under predefined constants.
     * @link https://www.php.net/manual/en/reflectionclassconstant.getmodifiers.php
     */
    public function getModifiers(): int {}

    /**
     * Get name of the constant
     * @return string Returns the constant's name.
     * @link https://www.php.net/manual/en/reflectionclassconstant.getname.php
     */
    public function getName(): string {}

    /**
     * Gets a class constant's type
     * @return ?ReflectionType Returns a `ReflectionType` object if a constant type is specified,
     *     `null` otherwise.
     * @link https://www.php.net/manual/en/reflectionclassconstant.gettype.php
     */
    public function getType(): ?ReflectionType {}

    /**
     * Gets value
     * @return mixed The value of the class constant.
     * @link https://www.php.net/manual/en/reflectionclassconstant.getvalue.php
     */
    public function getValue(): mixed {}

    /**
     * Checks if class constant has a type
     * @return bool `true` if a type is specified, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclassconstant.hastype.php
     */
    public function hasType(): bool {}

    /**
     * Checks if deprecated
     * @return bool `true` if it's deprecated, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.isdeprecated.php
     */
    public function isDeprecated(): bool {}

    /**
     * Checks if class constant is an Enum case
     * @return bool `true` if the class constant is an Enum case; `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionclassconstant.isenumcase.php
     */
    public function isEnumCase(): bool {}

    /**
     * Checks if class constant is final
     * @return bool `true` if the class constant is final, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.isfinal.php
     */
    public function isFinal(): bool {}

    /**
     * Checks if class constant is private
     * @return bool `true` if the class constant is private, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.isprivate.php
     */
    public function isPrivate(): bool {}

    /**
     * Checks if class constant is protected
     * @return bool `true` if the class constant is protected, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.isprotected.php
     */
    public function isProtected(): bool {}

    /**
     * Checks if class constant is public
     * @return bool `true` if the class constant is public, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionclassconstant.ispublic.php
     */
    public function isPublic(): bool {}
}

/**
 * Inspect constant metadata at runtime. Available operations include `name`,
 * `__construct`, `__toString` and `getAttributes`.
 * @link https://www.php.net/manual/en/class.reflectionconstant.php
 */
class ReflectionConstant
{
    /**
     * Name of the constant. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Constructs a ReflectionConstant
     * @param string $name The name of the constant.
     * @link https://www.php.net/manual/en/reflectionconstant.construct.php
     */
    public function __construct(string $name) {}

    /**
     * Returns string representation
     * @return string A string representation of this `ReflectionConstant` instance.
     * @link https://www.php.net/manual/en/reflectionconstant.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets Attributes
     * @return array Array of attributes, as `ReflectionAttribute` objects.
     * @link https://www.php.net/manual/en/reflectionconstant.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * Gets `ReflectionExtension` of the defining extension
     * @return ?ReflectionExtension A `ReflectionExtension` object representing the extension which
     *     defined the constant, or `null` for user-defined constants.
     * @link https://www.php.net/manual/en/reflectionconstant.getextension.php
     */
    public function getExtension(): ?ReflectionExtension {}

    /**
     * Gets name of the defining extension
     * @return string|false The name of the extension which defined the constant, or `false` for
     *     user-defined constants.
     * @link https://www.php.net/manual/en/reflectionconstant.getextensionname.php
     */
    public function getExtensionName(): string|false {}

    /**
     * Gets name of the defining file
     * @return string|false Returns the filename of the file in which the constant has been defined.
     *     If the constant is defined in the PHP core or in a PHP extension, `false` is returned.
     * @link https://www.php.net/manual/en/reflectionconstant.getfilename.php
     */
    public function getFileName(): string|false {}

    /**
     * Gets name
     * @return string The constants name, which is composed of its namespace and name.
     * @link https://www.php.net/manual/en/reflectionconstant.getname.php
     */
    public function getName(): string {}

    /**
     * Gets namespace name
     * @return string The namespace name, or an empty string for the global namespace.
     * @link https://www.php.net/manual/en/reflectionconstant.getnamespacename.php
     */
    public function getNamespaceName(): string {}

    /**
     * Gets short name
     * @return string The short name of the constant.
     * @link https://www.php.net/manual/en/reflectionconstant.getshortname.php
     */
    public function getShortName(): string {}

    /**
     * Gets value
     * @return mixed The value of the constant.
     * @link https://www.php.net/manual/en/reflectionconstant.getvalue.php
     */
    public function getValue(): mixed {}

    /**
     * Checks if deprecated
     * @return bool `true` if it's deprecated, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionconstant.isdeprecated.php
     */
    public function isDeprecated(): bool {}
}

/**
 * The `ReflectionEnum` class reports information about an Enum.
 * @link https://www.php.net/manual/en/class.reflectionenum.php
 */
class ReflectionEnum extends ReflectionClass
{
    /**
     * Instantiates a `ReflectionEnum` object
     * @param object|string $objectOrClass An enum instance or a name.
     * @link https://www.php.net/manual/en/reflectionenum.construct.php
     */
    public function __construct(object|string $objectOrClass) {}

    /**
     * Gets the backing type of an Enum, if any
     * @return ?ReflectionNamedType An instance of `ReflectionNamedType`, or `null` if the Enum has no
     *     backing type.
     * @link https://www.php.net/manual/en/reflectionenum.getbackingtype.php
     */
    public function getBackingType(): ?ReflectionNamedType {}

    /**
     * Returns a specific case of an Enum
     * @param string $name The name of the case to retrieve.
     * @return ReflectionEnumUnitCase An instance of `ReflectionEnumUnitCase` or
     *     `ReflectionEnumBackedCase`, as appropriate.
     * @link https://www.php.net/manual/en/reflectionenum.getcase.php
     */
    public function getCase(string $name): ReflectionEnumUnitCase {}

    /**
     * Returns a list of all cases on an Enum
     * @return array An array of Enum reflection objects, one for each case in the Enum. For a Unit
     *     Enum, they will all be instances of `ReflectionEnumUnitCase`. For a Backed Enum, they will all
     *     be instances of `ReflectionEnumBackedCase`.
     * @link https://www.php.net/manual/en/reflectionenum.getcases.php
     */
    public function getCases(): array {}

    /**
     * Checks for a case on an Enum
     * @param string $name The case to check for.
     * @return bool `true` if the case is defined, `false` if not.
     * @link https://www.php.net/manual/en/reflectionenum.hascase.php
     */
    public function hasCase(string $name): bool {}

    /**
     * Determines if an Enum is a Backed Enum
     * @return bool `true` if the Enum has a backing scalar, `false` if not.
     * @link https://www.php.net/manual/en/reflectionenum.isbacked.php
     */
    public function isBacked(): bool {}
}

/**
 * The `ReflectionEnumBackedCase` class reports information about an Enum backed case, which has a
 *     scalar equivalent.
 * @link https://www.php.net/manual/en/class.reflectionenumbackedcase.php
 */
class ReflectionEnumBackedCase extends ReflectionEnumUnitCase
{
    /**
     * Instantiates a `ReflectionEnumBackedCase` object
     * @param object|string $class An enum instance or a name.
     * @param string $constant An enum constant name.
     * @link https://www.php.net/manual/en/reflectionenumbackedcase.construct.php
     */
    public function __construct(object|string $class, string $constant) {}

    /**
     * Gets the scalar value backing this Enum case
     * @return string|int The scalar equivalent of this enum case.
     * @link https://www.php.net/manual/en/reflectionenumbackedcase.getbackingvalue.php
     */
    public function getBackingValue(): string|int {}
}

/**
 * The `ReflectionEnumUnitCase` class reports information about an Enum unit case, which has no
 *     scalar equivalent.
 * @link https://www.php.net/manual/en/class.reflectionenumunitcase.php
 */
class ReflectionEnumUnitCase extends ReflectionClassConstant
{
    /**
     * Instantiates a `ReflectionEnumUnitCase` object
     * @param object|string $class An enum instance or a name.
     * @param string $constant An enum constant name.
     * @link https://www.php.net/manual/en/reflectionenumunitcase.construct.php
     */
    public function __construct(object|string $class, string $constant) {}

    /**
     * Gets the reflection of the enum of this case
     * @return ReflectionEnum A `ReflectionEnum` instance describing the Enum this case belongs to.
     * @link https://www.php.net/manual/en/reflectionenumunitcase.getenum.php
     */
    public function getEnum(): ReflectionEnum {}

    /**
     * Gets the enum case object described by this reflection object
     * @return UnitEnum The enum case object described by this reflection object.
     * @link https://www.php.net/manual/en/reflectionenumunitcase.getvalue.php
     */
    public function getValue(): UnitEnum {}
}

/**
 * The ReflectionException class.
 * @link https://www.php.net/manual/en/class.reflectionexception.php
 */
class ReflectionException extends Exception {}

/**
 * The `ReflectionExtension` class reports information about an extension.
 * @link https://www.php.net/manual/en/class.reflectionextension.php
 */
class ReflectionExtension
{
    /**
     * Name of the extension, same as calling the `ReflectionExtension::getName`
     * method.
     * @var string
     */
    public $name;

    /**
     * Constructs a ReflectionExtension
     * @param string $name Name of the extension.
     * @link https://www.php.net/manual/en/reflectionextension.construct.php
     */
    public function __construct(string $name) {}

    /**
     * To string
     * @return string Returns the exported extension as a string, in the same way as the
     *     `ReflectionExtension::export`.
     * @link https://www.php.net/manual/en/reflectionextension.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets class names
     * @return array An `array` of class names, as defined in the extension. If no classes are
     *     defined, an empty array is returned.
     * @link https://www.php.net/manual/en/reflectionextension.getclassnames.php
     */
    public function getClassNames(): array {}

    /**
     * Gets classes
     * @return array An array of `ReflectionClass` objects, one for each class within the extension.
     *     If no classes are defined, an empty array is returned.
     * @link https://www.php.net/manual/en/reflectionextension.getclasses.php
     */
    public function getClasses(): array {}

    /**
     * Gets constants
     * @return array An associative array with constant names as keys.
     * @link https://www.php.net/manual/en/reflectionextension.getconstants.php
     */
    public function getConstants(): array {}

    /**
     * Gets dependencies
     * @return array An associative `array` with dependencies as keys and either `Required`,
     *     `Optional` or `Conflicts` as the values.
     * @link https://www.php.net/manual/en/reflectionextension.getdependencies.php
     */
    public function getDependencies(): array {}

    /**
     * Gets extension functions
     * @return array An associative array of `ReflectionFunction` objects, for each function defined
     *     in the extension with the keys being the function names. If no function are defined, an empty
     *     array is returned.
     * @link https://www.php.net/manual/en/reflectionextension.getfunctions.php
     */
    public function getFunctions(): array {}

    /**
     * Gets extension ini entries
     * @return array An associative `array` with the ini entries as keys, with their defined values as
     *     values.
     * @link https://www.php.net/manual/en/reflectionextension.getinientries.php
     */
    public function getINIEntries(): array {}

    /**
     * Gets extension name
     * @return string The extensions name.
     * @link https://www.php.net/manual/en/reflectionextension.getname.php
     */
    public function getName(): string {}

    /**
     * Gets extension version
     * @return ?string The version of the extension, or `null` if the extension has no version.
     * @link https://www.php.net/manual/en/reflectionextension.getversion.php
     */
    public function getVersion(): ?string {}

    /**
     * Print extension info
     * @return void Information about the extension.
     * @link https://www.php.net/manual/en/reflectionextension.info.php
     */
    public function info(): void {}

    /**
     * Returns whether this extension is persistent
     * @return bool Returns `true` for extensions loaded by `extension`, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionextension.ispersistent.php
     */
    public function isPersistent(): bool {}

    /**
     * Returns whether this extension is temporary
     * @return bool Returns `true` for extensions loaded by `dl`, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionextension.istemporary.php
     */
    public function isTemporary(): bool {}
}

/**
 * Inspect fiber metadata at runtime. Available operations include `__construct`,
 * `getCallable`, `getExecutingFile` and `getExecutingLine`.
 * @link https://www.php.net/manual/en/class.reflectionfiber.php
 */
class ReflectionFiber
{
    /**
     * Constructs a ReflectionFiber object
     * @param Fiber $fiber The `Fiber` to reflect.
     * @link https://www.php.net/manual/en/reflectionfiber.construct.php
     */
    public function __construct(Fiber $fiber) {}

    /**
     * Gets the callable used to create the Fiber
     * @return callable The callable used to create the `Fiber`.
     * @link https://www.php.net/manual/en/reflectionfiber.getcallable.php
     */
    public function getCallable(): callable {}

    /**
     * Get the file name of the current execution point
     * @return ?string The full path and file name of the reflected fiber. If the reflected fiber is
     *     used outside a user-defined function, `null` is returned.
     * @link https://www.php.net/manual/en/reflectionfiber.getexecutingfile.php
     */
    public function getExecutingFile(): ?string {}

    /**
     * Get the line number of the current execution point
     * @return ?int The line number of the current execution point in the fiber.
     * @link https://www.php.net/manual/en/reflectionfiber.getexecutingline.php
     */
    public function getExecutingLine(): ?int {}

    /**
     * Get the reflected Fiber instance
     * @return Fiber The `Fiber` instance being reflected.
     * @link https://www.php.net/manual/en/reflectionfiber.getfiber.php
     */
    public function getFiber(): Fiber {}

    /**
     * Get the backtrace of the current execution point
     * @param int $options The value of `options` can be any of the following flags.
     * @return array The backtrace of the current execution point in the fiber.
     * @link https://www.php.net/manual/en/reflectionfiber.gettrace.php
     */
    public function getTrace(int $options = DEBUG_BACKTRACE_PROVIDE_OBJECT): array {}
}

/**
 * The `ReflectionFunction` class reports information about a function.
 * @link https://www.php.net/manual/en/class.reflectionfunction.php
 */
class ReflectionFunction extends ReflectionFunctionAbstract
{
    /**
     * Indicates deprecated functions.
     * @var int
     */
    public const IS_DEPRECATED = UNKNOWN;

    /**
     * Constructs a ReflectionFunction object
     * @param Closure|string $function The name of the function to reflect or a closure.
     * @link https://www.php.net/manual/en/reflectionfunction.construct.php
     */
    public function __construct(Closure|string $function) {}

    /**
     * Returns the string representation of the ReflectionFunction object
     * @return string The string.
     * @link https://www.php.net/manual/en/reflectionfunction.tostring.php
     */
    public function __toString(): string {}

    /**
     * Returns a dynamically created closure for the function
     * @return Closure Returns the newly created `Closure`.
     * @link https://www.php.net/manual/en/reflectionfunction.getclosure.php
     */
    public function getClosure(): Closure {}

    /**
     * Invokes function
     * @param mixed $args The passed in argument list. It accepts a variable number of arguments which
     *     are passed to the function much like `call_user_func` is.
     * @return mixed Returns the result of the invoked function call.
     * @link https://www.php.net/manual/en/reflectionfunction.invoke.php
     */
    public function invoke(mixed ...$args): mixed {}

    /**
     * Invokes function args
     * @param array $args The parameters to be passed to the function, as an `array`, much like
     *     `call_user_func_array` works.
     * @return mixed Returns the result of the invoked function
     * @link https://www.php.net/manual/en/reflectionfunction.invokeargs.php
     */
    public function invokeArgs(array $args): mixed {}

    /**
     * Checks if a function is anonymous
     * @return bool Returns `true` if the function is anonymous, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionfunction.isanonymous.php
     */
    public function isAnonymous(): bool {}

    /**
     * **Deprecated since 8.0.** as ReflectionFunction can no longer be constructed for disabled
     *     functions
     * Checks if function is disabled
     * @return bool `true` if it's disabled, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunction.isdisabled.php
     */
    public function isDisabled(): bool {}
}

/**
 * A parent class to `ReflectionFunction`, read its description for details.
 * @link https://www.php.net/manual/en/class.reflectionfunctionabstract.php
 */
class ReflectionFunctionAbstract
{
    /**
     * Name of the function. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Gets Attributes
     * @return array Array of attributes, as a `ReflectionAttribute` object.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * Returns the class corresponding to static:: inside a closure
     * @return ?ReflectionClass Returns a `ReflectionClass` corresponding to the class represented by
     *     `static::` in the `Closure`. If the function is not a closure or if it has global scope `null`
     *     is returned instead.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getclosurecalledclass.php
     */
    public function getClosureCalledClass(): ?ReflectionClass {}

    /**
     * Returns the class corresponding to the scope inside a closure
     * @return ?ReflectionClass Returns a `ReflectionClass` corresponding to the class whose scope is
     *     being used inside the `Closure`. If the function is not a closure or if it has global scope
     *     `null` is returned instead.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getclosurescopeclass.php
     */
    public function getClosureScopeClass(): ?ReflectionClass {}

    /**
     * Returns the object which corresponds to $this inside a closure
     * @return ?object Return the object instance represented by `$this` inside the `Closure`. If the
     *     function is not a closure or if it has no `$this` `null` is returned instead.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getclosurethis.php
     */
    public function getClosureThis(): ?object {}

    /**
     * Returns an array of the used variables in the Closure
     * @return array Returns an `array` of the used variables in the `Closure`.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getclosureusedvariables.php
     */
    public function getClosureUsedVariables(): array {}

    /**
     * Gets doc comment
     * @return string|false The doc comment if it exists, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getdoccomment.php
     */
    public function getDocComment(): string|false {}

    /**
     * Gets end line number
     * @return int|false The ending line number of the user defined function, or `false` if unknown.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getendline.php
     */
    public function getEndLine(): int|false {}

    /**
     * Gets extension info
     * @return ?ReflectionExtension The extension information, as a `ReflectionExtension` object, or
     *     `null` for user-defined functions.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getextension.php
     */
    public function getExtension(): ?ReflectionExtension {}

    /**
     * Gets extension name
     * @return string|false The name of the extension which defined the function, or `false` for
     *     user-defined functions.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getextensionname.php
     */
    public function getExtensionName(): string|false {}

    /**
     * Gets file name
     * @return string|false Returns the filename of the file in which the function has been defined.
     *     If the class is defined in the PHP core or in a PHP extension, `false` is returned.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getfilename.php
     */
    public function getFileName(): string|false {}

    /**
     * Gets function name
     * @return string The name of the function.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getname.php
     */
    public function getName(): string {}

    /**
     * Gets namespace name
     * @return string The namespace name.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getnamespacename.php
     */
    public function getNamespaceName(): string {}

    /**
     * Gets number of parameters
     * @return int The number of parameters.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getnumberofparameters.php
     */
    public function getNumberOfParameters(): int {}

    /**
     * Gets number of required parameters
     * @return int The number of required parameters.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getnumberofrequiredparameters.php
     */
    public function getNumberOfRequiredParameters(): int {}

    /**
     * Gets parameters
     * @return array The parameters, as a `ReflectionParameter` object.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getparameters.php
     */
    public function getParameters(): array {}

    /**
     * Gets the specified return type of a function
     * @return ?ReflectionType Returns a `ReflectionType` object if a return type is specified, `null`
     *     otherwise.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getreturntype.php
     */
    public function getReturnType(): ?ReflectionType {}

    /**
     * Gets function short name
     * @return string The short name of the function.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getshortname.php
     */
    public function getShortName(): string {}

    /**
     * Gets starting line number
     * @return int|false The starting line number, or `false` if unknown.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getstartline.php
     */
    public function getStartLine(): int|false {}

    /**
     * Gets static variables
     * @return array An `array` of static variables.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.getstaticvariables.php
     */
    public function getStaticVariables(): array {}

    /**
     * Returns the tentative return type associated with the function
     * @return ?ReflectionType Returns a `ReflectionType` object if a tentative return type is
     *     specified, `null` otherwise.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.gettentativereturntype.php
     */
    public function getTentativeReturnType(): ?ReflectionType {}

    /**
     * Checks if the function has a specified return type
     * @return bool Returns `true` if the function is a specified return type, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.hasreturntype.php
     */
    public function hasReturnType(): bool {}

    /**
     * Returns whether the function has a tentative return type
     * @return bool Returns `true` if the function has a tentative return type, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.hastentativereturntype.php
     */
    public function hasTentativeReturnType(): bool {}

    /**
     * Checks if function in namespace
     * @return bool `true` if it's in a namespace, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.innamespace.php
     */
    public function inNamespace(): bool {}

    /**
     * Checks if closure
     * @return bool Returns `true` if the function is a `Closure`, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isclosure.php
     */
    public function isClosure(): bool {}

    /**
     * Checks if deprecated
     * @return bool `true` if it's deprecated, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isdeprecated.php
     */
    public function isDeprecated(): bool {}

    /**
     * Returns whether this function is a generator
     * @return bool Returns `true` if the function is generator, `false` if it is not or `null` on
     *     failure.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isgenerator.php
     */
    public function isGenerator(): bool {}

    /**
     * Checks if is internal
     * @return bool `true` if it's internal, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isinternal.php
     */
    public function isInternal(): bool {}

    /**
     * Checks if the function is static
     * @return bool `true` if the function is static, otherwise `false`
     * @link https://www.php.net/manual/en/reflectiofunctionabstract.isstatic.php
     */
    public function isStatic(): bool {}

    /**
     * Checks if user defined
     * @return bool `true` if it's user-defined, otherwise false;
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isuserdefined.php
     */
    public function isUserDefined(): bool {}

    /**
     * Checks if the function is variadic
     * @return bool Returns `true` if the function is variadic, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.isvariadic.php
     */
    public function isVariadic(): bool {}

    /**
     * Checks if returns reference
     * @return bool `true` if it returns a reference, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionfunctionabstract.returnsreference.php
     */
    public function returnsReference(): bool {}
}

/**
 * The `ReflectionGenerator` class reports information about a generator.
 * @link https://www.php.net/manual/en/class.reflectiongenerator.php
 */
class ReflectionGenerator
{
    /**
     * Constructs a ReflectionGenerator object
     * @param Generator $generator A generator object.
     * @link https://www.php.net/manual/en/reflectiongenerator.construct.php
     */
    public function __construct(Generator $generator) {}

    /**
     * Gets the file name of the currently executing generator
     * @return string Returns the full path and file name of the currently executing generator.
     * @link https://www.php.net/manual/en/reflectiongenerator.getexecutingfile.php
     */
    public function getExecutingFile(): string {}

    /**
     * Gets the executing `Generator` object
     * @return Generator Returns the currently executing `Generator` object.
     * @link https://www.php.net/manual/en/reflectiongenerator.getexecutinggenerator.php
     */
    public function getExecutingGenerator(): Generator {}

    /**
     * Gets the currently executing line of the generator
     * @return int Returns the line number of the currently executing statement in the generator.
     * @link https://www.php.net/manual/en/reflectiongenerator.getexecutingline.php
     */
    public function getExecutingLine(): int {}

    /**
     * Gets the function name of the generator
     * @return ReflectionFunctionAbstract Returns a `ReflectionFunctionAbstract` class. This will be
     *     `ReflectionFunction` for functions, or `ReflectionMethod` for methods.
     * @link https://www.php.net/manual/en/reflectiongenerator.getfunction.php
     */
    public function getFunction(): ReflectionFunctionAbstract {}

    /**
     * Gets the `$this` value of the generator
     * @return ?object Returns the `$this` value, or `null` if the generator was not created in a
     *     class context.
     * @link https://www.php.net/manual/en/reflectiongenerator.getthis.php
     */
    public function getThis(): ?object {}

    /**
     * Gets the trace of the executing generator
     * @param int $options The value of `options` can be any of the following flags.
     * @return array Returns the trace of the currently executing generator.
     * @link https://www.php.net/manual/en/reflectiongenerator.gettrace.php
     */
    public function getTrace(int $options = DEBUG_BACKTRACE_PROVIDE_OBJECT): array {}

    /**
     * Checks if execution finished
     * @return bool Returns whether the generator finished executing.
     * @link https://www.php.net/manual/en/reflectiongenerator.isclosed.php
     */
    public function isClosed(): bool {}
}

/**
 * Inspect intersection type metadata at runtime. Available operations include
 * `getTypes`.
 * @link https://www.php.net/manual/en/class.reflectionintersectiontype.php
 */
class ReflectionIntersectionType extends ReflectionType
{
    /**
     * Returns the types included in the intersection type
     * @return array An array of `ReflectionType` objects.
     * @link https://www.php.net/manual/en/reflectionintersectiontype.gettypes.php
     */
    public function getTypes(): array {}
}

/**
 * The `ReflectionMethod` class reports information about a method.
 * @link https://www.php.net/manual/en/class.reflectionmethod.php
 */
class ReflectionMethod extends ReflectionFunctionAbstract
{
    /**
     * Class name
     * @var string
     */
    public $class;

    /**
     * Indicates that the method is abstract. Prior to PHP 7.4.0, the value was
     * `2`.
     * @var int
     */
    public const IS_ABSTRACT = UNKNOWN;

    /**
     * Indicates that the method is final. Prior to PHP 7.4.0, the value was `4`.
     * @var int
     */
    public const IS_FINAL = UNKNOWN;

    /**
     * Indicates that the method is private. Prior to PHP 7.4.0, the value was
     * `1024`.
     * @var int
     */
    public const IS_PRIVATE = UNKNOWN;

    /**
     * Indicates that the method is protected. Prior to PHP 7.4.0, the value was
     * `512`.
     * @var int
     */
    public const IS_PROTECTED = UNKNOWN;

    /**
     * Indicates that the method is public. Prior to PHP 7.4.0, the value was
     * `256`.
     * @var int
     */
    public const IS_PUBLIC = UNKNOWN;

    /**
     * Indicates that the method is static. Prior to PHP 7.4.0, the value was `1`.
     * @var int
     */
    public const IS_STATIC = UNKNOWN;

    /**
     * Constructs a ReflectionMethod
     * @param object|string $objectOrMethod Classname or object (instance of the class) that contains
     *     the method.
     * @param ?string $method Name of the method.
     * @link https://www.php.net/manual/en/reflectionmethod.construct.php
     */
    public function __construct(object|string $objectOrMethod, ?string $method = NULL) {}

    /**
     * Returns the string representation of the Reflection method object
     * @return string A string representation of this `ReflectionMethod` instance.
     * @link https://www.php.net/manual/en/reflectionmethod.tostring.php
     */
    public function __toString(): string {}

    /**
     * Creates a new ReflectionMethod
     * @param string $method Class name and method name delimited by `::`.
     * @return static Returns a new `ReflectionMethod` on success.
     * @link https://www.php.net/manual/en/reflectionmethod.createfrommethodname.php
     */
    public static function createFromMethodName(string $method): static {}

    /**
     * Returns a dynamically created closure for the method
     * @param ?object $object Forbidden for static methods, required for other methods.
     * @return Closure Returns the newly created `Closure`.
     * @link https://www.php.net/manual/en/reflectionmethod.getclosure.php
     */
    public function getClosure(?object $object = NULL): Closure {}

    /**
     * Gets declaring class for the reflected method
     * @return ReflectionClass A `ReflectionClass` object of the class that the reflected method is
     *     part of.
     * @link https://www.php.net/manual/en/reflectionmethod.getdeclaringclass.php
     */
    public function getDeclaringClass(): ReflectionClass {}

    /**
     * Gets the method modifiers
     * @return int A numeric representation of the modifiers. The actual meaning of these modifiers
     *     are described under predefined constants.
     * @link https://www.php.net/manual/en/reflectionmethod.getmodifiers.php
     */
    public function getModifiers(): int {}

    /**
     * Gets the method prototype (if there is one)
     * @return ReflectionMethod A `ReflectionMethod` instance of the method prototype.
     * @link https://www.php.net/manual/en/reflectionmethod.getprototype.php
     */
    public function getPrototype(): ReflectionMethod {}

    /**
     * Returns whether a method has a prototype
     * @return bool Returns `true` if the method has a prototype, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionmethod.hasprototype.php
     */
    public function hasPrototype(): bool {}

    /**
     * Invoke
     * @param ?object $object The object to invoke the method on. For static methods, pass `null` to
     *     this parameter.
     * @param mixed $args Zero or more parameters to be passed to the method. It accepts a variable
     *     number of parameters which are passed to the method.
     * @return mixed Returns the method result.
     * @link https://www.php.net/manual/en/reflectionmethod.invoke.php
     */
    public function invoke(?object $object, mixed ...$args): mixed {}

    /**
     * Invoke args
     * @param ?object $object The object to invoke the method on. In case of static methods, you can
     *     pass `null` to this parameter.
     * @param array $args The parameters to be passed to the method, as an `array`.
     * @return mixed Returns the method result.
     * @link https://www.php.net/manual/en/reflectionmethod.invokeargs.php
     */
    public function invokeArgs(?object $object, array $args): mixed {}

    /**
     * Checks if method is abstract
     * @return bool `true` if the method is abstract, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isabstract.php
     */
    public function isAbstract(): bool {}

    /**
     * Checks if method is a constructor
     * @return bool `true` if the method is a constructor, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isconstructor.php
     */
    public function isConstructor(): bool {}

    /**
     * Checks if method is a destructor
     * @return bool `true` if the method is a destructor, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isdestructor.php
     */
    public function isDestructor(): bool {}

    /**
     * Checks if method is final
     * @return bool `true` if the method is final, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isfinal.php
     */
    public function isFinal(): bool {}

    /**
     * Checks if method is private
     * @return bool `true` if the method is private, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isprivate.php
     */
    public function isPrivate(): bool {}

    /**
     * Checks if method is protected
     * @return bool `true` if the method is protected, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.isprotected.php
     */
    public function isProtected(): bool {}

    /**
     * Checks if method is public
     * @return bool `true` if the method is public, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionmethod.ispublic.php
     */
    public function isPublic(): bool {}

    /**
     * **Deprecated since 8.5.** as it has no effect since PHP 8.1
     * Set method accessibility
     * @param bool $accessible `true` to allow accessibility, or `false`.
     * @link https://www.php.net/manual/en/reflectionmethod.setaccessible.php
     */
    public function setAccessible(bool $accessible): void {}
}

/**
 * Inspect named type metadata at runtime. Available operations include `getName` and
 * `isBuiltin`.
 * @link https://www.php.net/manual/en/class.reflectionnamedtype.php
 */
class ReflectionNamedType extends ReflectionType
{
    /**
     * Get the name of the type as a string
     * @return string Returns the name of the type being reflected.
     * @link https://www.php.net/manual/en/reflectionnamedtype.getname.php
     */
    public function getName(): string {}

    /**
     * Checks if it is a built-in type
     * @return bool `true` if it's a built-in type, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionnamedtype.isbuiltin.php
     */
    public function isBuiltin(): bool {}
}

/**
 * The `ReflectionObject` class reports information about an `object`.
 * @link https://www.php.net/manual/en/class.reflectionobject.php
 */
class ReflectionObject extends ReflectionClass
{
    /**
     * Constructs a ReflectionObject
     * @param object $object An object instance.
     * @link https://www.php.net/manual/en/reflectionobject.construct.php
     */
    public function __construct(object $object) {}
}

/**
 * The `ReflectionParameter` class retrieves information about function's or method's parameters.
 * @link https://www.php.net/manual/en/class.reflectionparameter.php
 */
class ReflectionParameter
{
    /**
     * Name of the parameter. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Construct
     * @param mixed $function The function to reflect parameters from.
     * @param string|int $param Either an `integer` specifying the position of the parameter (starting
     *     with zero), or the parameter name as `string`.
     * @link https://www.php.net/manual/en/reflectionparameter.construct.php
     */
    public function __construct($function, string|int $param) {}

    /**
     * To string
     * @return string The string.
     * @link https://www.php.net/manual/en/reflectionparameter.tostring.php
     */
    public function __toString(): string {}

    /**
     * Checks if null is allowed
     * @return bool `true` if `null` is allowed, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionparameter.allowsnull.php
     */
    public function allowsNull(): bool {}

    /**
     * Returns whether this parameter can be passed by value
     * @return bool Returns `true` if the parameter can be passed by value, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.canbepassedbyvalue.php
     */
    public function canBePassedByValue(): bool {}

    /**
     * Gets Attributes
     * @return array Array of attributes, as a `ReflectionAttribute` object.
     * @link https://www.php.net/manual/en/reflectionparameter.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * **Deprecated since 8.0.** use ReflectionParameter::getType() instead
     * Get a `ReflectionClass` object for the parameter being reflected or `null`
     * @return ?ReflectionClass A `ReflectionClass` object, or `null` if no type is declared, or the
     *     declared type is not a class or interface.
     * @link https://www.php.net/manual/en/reflectionparameter.getclass.php
     */
    public function getClass(): ?ReflectionClass {}

    /**
     * Gets declaring class
     * @return ?ReflectionClass A `ReflectionClass` object or `null` if called on function.
     * @link https://www.php.net/manual/en/reflectionparameter.getdeclaringclass.php
     */
    public function getDeclaringClass(): ?ReflectionClass {}

    /**
     * Gets declaring function
     * @return ReflectionFunctionAbstract A `ReflectionFunction` object.
     * @link https://www.php.net/manual/en/reflectionparameter.getdeclaringfunction.php
     */
    public function getDeclaringFunction(): ReflectionFunctionAbstract {}

    /**
     * Gets default parameter value
     * @return mixed The parameters default value.
     * @link https://www.php.net/manual/en/reflectionparameter.getdefaultvalue.php
     */
    public function getDefaultValue(): mixed {}

    /**
     * Returns the default value's constant name if default value is constant or null
     * @return ?string Returns string on success or `null` on failure.
     * @link https://www.php.net/manual/en/reflectionparameter.getdefaultvalueconstantname.php
     */
    public function getDefaultValueConstantName(): ?string {}

    /**
     * Gets parameter name
     * @return string The name of the reflected parameter.
     * @link https://www.php.net/manual/en/reflectionparameter.getname.php
     */
    public function getName(): string {}

    /**
     * Gets parameter position
     * @return int The position of the parameter, left to right, starting at position #0.
     * @link https://www.php.net/manual/en/reflectionparameter.getposition.php
     */
    public function getPosition(): int {}

    /**
     * Gets a parameter's type
     * @return ?ReflectionType Returns a `ReflectionType` object if a parameter type is specified,
     *     `null` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.gettype.php
     */
    public function getType(): ?ReflectionType {}

    /**
     * Checks if parameter has a type
     * @return bool `true` if a type is specified, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.hastype.php
     */
    public function hasType(): bool {}

    /**
     * **Deprecated since 8.0.** use ReflectionParameter::getType() instead
     * Checks if parameter expects an array
     * @return bool `true` if an `array` is expected, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.isarray.php
     */
    public function isArray(): bool {}

    /**
     * **Deprecated since 8.0.** use ReflectionParameter::getType() instead
     * Returns whether parameter MUST be callable
     * @return bool Returns `true` if the parameter is `callable`, `false` if it is not or `null` on
     *     failure.
     * @link https://www.php.net/manual/en/reflectionparameter.iscallable.php
     */
    public function isCallable(): bool {}

    /**
     * Checks if a default value is available
     * @return bool `true` if a default value is available, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionparameter.isdefaultvalueavailable.php
     */
    public function isDefaultValueAvailable(): bool {}

    /**
     * Returns whether the default value of this parameter is a constant
     * @return bool Returns `true` if the default value is constant, and `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.isdefaultvalueconstant.php
     */
    public function isDefaultValueConstant(): bool {}

    /**
     * Checks if optional
     * @return bool `true` if the parameter is optional, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionparameter.isoptional.php
     */
    public function isOptional(): bool {}

    /**
     * Checks if passed by reference
     * @return bool `true` if the parameter is passed in by reference, otherwise `false`
     * @link https://www.php.net/manual/en/reflectionparameter.ispassedbyreference.php
     */
    public function isPassedByReference(): bool {}

    /**
     * Checks if a parameter is promoted to a property
     * @return bool `true` if the parameter is promoted to a property, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionparameter.ispromoted.php
     */
    public function isPromoted(): bool {}

    /**
     * Checks if the parameter is variadic
     * @return bool Returns `true` if the parameter is variadic, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionparameter.isvariadic.php
     */
    public function isVariadic(): bool {}
}

/**
 * The `ReflectionProperty` class reports information about class properties.
 * @link https://www.php.net/manual/en/class.reflectionproperty.php
 */
class ReflectionProperty
{
    /**
     * Name of the class where the property is defined. Read-only, throws
     * `ReflectionException` in attempt to write.
     * @var string
     */
    public $class;

    /**
     * Name of the property. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Indicates the property is abstract. Available as of PHP 8.4.0.
     * @var int
     */
    public const IS_ABSTRACT = UNKNOWN;

    /**
     * Indicates the property is final. Available as of PHP 8.4.0.
     * @var int
     */
    public const IS_FINAL = UNKNOWN;

    /**
     * Indicates private properties. Prior to PHP 7.4.0, the value was `1024`.
     * @var int
     */
    public const IS_PRIVATE = UNKNOWN;

    /**
     * Available as of PHP 8.4.0.
     * @var int
     */
    public const IS_PRIVATE_SET = UNKNOWN;

    /**
     * Indicates protected properties. Prior to PHP 7.4.0, the value was `512`.
     * @var int
     */
    public const IS_PROTECTED = UNKNOWN;

    /**
     * Available as of PHP 8.4.0.
     * @var int
     */
    public const IS_PROTECTED_SET = UNKNOWN;

    /**
     * Indicates public properties. Prior to PHP 7.4.0, the value was `256`.
     * @var int
     */
    public const IS_PUBLIC = UNKNOWN;

    /**
     * Indicates readonly properties. Available as of PHP 8.1.0.
     * @var int
     */
    public const IS_READONLY = UNKNOWN;

    /**
     * Indicates static properties. Prior to PHP 7.4.0, the value was `1`.
     * @var int
     */
    public const IS_STATIC = UNKNOWN;

    /**
     * Available as of PHP 8.4.0.
     * @var int
     */
    public const IS_VIRTUAL = UNKNOWN;

    /**
     * Construct a ReflectionProperty object
     * @param object|string $class Either a string containing the name of the class to reflect, or an
     *     object.
     * @param string $property The name of the property being reflected.
     * @link https://www.php.net/manual/en/reflectionproperty.construct.php
     */
    public function __construct(object|string $class, string $property) {}

    /**
     * To string
     * @return string A string representation of this `ReflectionProperty` instance.
     * @link https://www.php.net/manual/en/reflectionproperty.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets Attributes
     * @return array Array of attributes, as a `ReflectionAttribute` object.
     * @link https://www.php.net/manual/en/reflectionproperty.getattributes.php
     */
    public function getAttributes(?string $name = NULL, int $flags = 0): array {}

    /**
     * Gets declaring class
     * @return ReflectionClass A `ReflectionClass` object.
     * @link https://www.php.net/manual/en/reflectionproperty.getdeclaringclass.php
     */
    public function getDeclaringClass(): ReflectionClass {}

    /**
     * Returns the default value declared for a property
     * @return mixed The default value if the property has any default value (including `null`). If
     *     there is no default value, then `null` is returned. It is not possible to differentiate between
     *     a `null` default value and an uninitialized typed property. Use
     *     `ReflectionProperty::hasDefaultValue` to detect the difference.
     * @link https://www.php.net/manual/en/reflectionproperty.getdefaultvalue.php
     */
    public function getDefaultValue(): mixed {}

    /**
     * Gets the property doc comment
     * @return string|false The doc comment if it exists, otherwise `false`.
     * @link https://www.php.net/manual/en/reflectionproperty.getdoccomment.php
     */
    public function getDocComment(): string|false {}

    /**
     * Returns a reflection object for a specified hook
     * @return ?ReflectionMethod If the requested hook is defined, a `ReflectionMethod` instance will
     *     be returned. If not, the method will return `null`
     * @link https://www.php.net/manual/en/reflectionproperty.gethook.php
     */
    public function getHook(PropertyHookType $type): ?ReflectionMethod {}

    /**
     * Returns an array of all hooks on this property
     * @return array An array of `ReflectionMethod` objects keyed by the hook they are for. For
     *     example, a property with both `get` and `set` hooks will return a 2 element array with string
     *     keys `get` and `set`, each of which are a `ReflectionMethod` object. The order in which they
     *     are returned is explicitly undefined.
     * @link https://www.php.net/manual/en/reflectionproperty.gethooks.php
     */
    public function getHooks(): array {}

    /**
     * Gets the mangled name of the property
     * @return string The mangled name of the reflected property.
     * @link https://www.php.net/manual/en/reflectionproperty.getmangledname.php
     */
    public function getMangledName(): string {}

    /**
     * Gets the property modifiers
     * @return int A numeric representation of the modifiers. The actual meaning of these modifiers
     *     are described under predefined constants.
     * @link https://www.php.net/manual/en/reflectionproperty.getmodifiers.php
     */
    public function getModifiers(): int {}

    /**
     * Gets property name
     * @return string The name of the reflected property.
     * @link https://www.php.net/manual/en/reflectionproperty.getname.php
     */
    public function getName(): string {}

    /**
     * Returns the value of a property, bypassing a get hook if defined
     * @param object $object The object from which to retrieve a value.
     * @return mixed The stored value of the property, bypassing a `get` hook if defined.
     * @link https://www.php.net/manual/en/reflectionproperty.getrawvalue.php
     */
    public function getRawValue(object $object): mixed {}

    /**
     * Returns the parameter type of a setter hook
     * @link https://www.php.net/manual/en/reflectionproperty.getsettabletype.php
     */
    public function getSettableType(): ?ReflectionType {}

    /**
     * Gets a property's type
     * @return ?ReflectionType Returns a `ReflectionType` if the property has a type, and `null`
     *     otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.gettype.php
     */
    public function getType(): ?ReflectionType {}

    /**
     * Gets value
     * @param ?object $object If the property is non-static an object must be provided to fetch the
     *     property from. If you want to fetch the default property without providing an object use
     *     `ReflectionClass::getDefaultProperties` instead.
     * @return mixed The current value of the property.
     * @link https://www.php.net/manual/en/reflectionproperty.getvalue.php
     */
    public function getValue(?object $object = NULL): mixed {}

    /**
     * Checks if property has a default value declared
     * @return bool If the property has any default value (including `null`) `true` is returned; if
     *     the property is typed without a default value declared or is a dynamic property, `false` is
     *     returned.
     * @link https://www.php.net/manual/en/reflectionproperty.hasdefaultvalue.php
     */
    public function hasDefaultValue(): bool {}

    /**
     * Returns whether the property has a given hook defined
     * @return bool Returns `true` if the hook is defined on this property, `false` if not.
     * @link https://www.php.net/manual/en/reflectionproperty.hashook.php
     */
    public function hasHook(PropertyHookType $type): bool {}

    /**
     * Returns whether the property has any hooks defined
     * @return bool Returns `true` if the property has at least one hook defined, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.hashooks.php
     */
    public function hasHooks(): bool {}

    /**
     * Checks if property has a type
     * @return bool `true` if a type is specified, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.hastype.php
     */
    public function hasType(): bool {}

    /**
     * Determines if a property is abstract
     * @return bool Returns `true` if the property is marked `abstract`, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isabstract.php
     */
    public function isAbstract(): bool {}

    /**
     * Checks if property is a default property
     * @return bool `true` if the property was declared at compile-time, or `false` if it was created
     *     at run-time.
     * @link https://www.php.net/manual/en/reflectionproperty.isdefault.php
     */
    public function isDefault(): bool {}

    /**
     * Checks if property is a dynamic property
     * @return bool `true` if the property was declared at run-time, or `false` if it was created at
     *     compile-time.
     * @link https://www.php.net/manual/en/reflectionproperty.isdynamic.php
     */
    public function isDynamic(): bool {}

    /**
     * Determines if this property is final or not
     * @return bool Returns `true` if the property is explicitly marked `final`, or if it is
     *     implicitly `final` due to being `private(set)`. Returns `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isfinal.php
     */
    public function isFinal(): bool {}

    /**
     * Checks whether a property is initialized
     * @param ?object $object If the property is non-static an object must be provided to fetch the
     *     property from.
     * @return bool Returns `false` for typed properties prior to initialization, and for properties
     *     that have been explicitly `unset`. For all other properties `true` will be returned.
     * @link https://www.php.net/manual/en/reflectionproperty.isinitialized.php
     */
    public function isInitialized(?object $object = NULL): bool {}

    /**
     * Checks whether a property is lazy
     * @param object $object The object to check the property on.
     * @return bool Returns `true` if the property is lazy, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.islazy.php
     */
    public function isLazy(object $object): bool {}

    /**
     * Checks if property is private
     * @return bool `true` if the property is private, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isprivate.php
     */
    public function isPrivate(): bool {}

    /**
     * Checks if property is private for writing
     * @return bool `true` if the property is `private(set)`, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isprivateset.php
     */
    public function isPrivateSet(): bool {}

    /**
     * Checks if property is promoted
     * @return bool `true` if the property is promoted, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.ispromoted.php
     */
    public function isPromoted(): bool {}

    /**
     * Checks if property is protected
     * @return bool `true` if the property is protected, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isprotected.php
     */
    public function isProtected(): bool {}

    /**
     * Checks whether the property is protected for writing
     * @return bool `true` if the property is `protected(set)`, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isprotectedset.php
     */
    public function isProtectedSet(): bool {}

    /**
     * Checks if property is public
     * @return bool `true` if the property is marked public, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.ispublic.php
     */
    public function isPublic(): bool {}

    /**
     * Checks if property is readonly
     * @return bool `true` if the property is readonly, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isreadonly.php
     */
    public function isReadOnly(): bool {}

    /**
     * Checks if property is static
     * @return bool `true` if the property is static, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isstatic.php
     */
    public function isStatic(): bool {}

    /**
     * Determines if a property is virtual
     * @return bool Returns `true` if the property is virtual, `false` otherwise.
     * @link https://www.php.net/manual/en/reflectionproperty.isvirtual.php
     */
    public function isVirtual(): bool {}

    /**
     * **Deprecated since 8.5.** as it has no effect since PHP 8.1
     * Set property accessibility
     * @param bool $accessible `true` to allow accessibility, or `false`.
     * @link https://www.php.net/manual/en/reflectionproperty.setaccessible.php
     */
    public function setAccessible(bool $accessible): void {}

    /**
     * Sets the value of a property, bypassing a set hook if defined
     * @param object $object The object on which to set the property value.
     * @param mixed $value The value to write. It must still be valid according to the property's
     *     type.
     * @link https://www.php.net/manual/en/reflectionproperty.setrawvalue.php
     */
    public function setRawValue(object $object, mixed $value): void {}

    /**
     * Set raw property value without triggering lazy initialization
     * @param object $object The object to change the property on.
     * @param mixed $value The new value.
     * @link https://www.php.net/manual/en/reflectionproperty.setrawvaluewithoutlazyinitialization.php
     */
    public function setRawValueWithoutLazyInitialization(object $object, mixed $value): void {}

    /**
     * Set property value
     * @param mixed $value The new value.
     * @link https://www.php.net/manual/en/reflectionproperty.setvalue.php
     */
    public function setValue(mixed $objectOrValue, mixed $value = null): void {}

    /**
     * Marks property as non-lazy
     * @param object $object The object to mark the property on.
     * @link https://www.php.net/manual/en/reflectionproperty.skiplazyinitialization.php
     */
    public function skipLazyInitialization(object $object): void {}
}

/**
 * The `ReflectionReference` class provides information about a reference.
 * @link https://www.php.net/manual/en/class.reflectionreference.php
 */
class ReflectionReference
{
    /**
     * Create a ReflectionReference from an array element
     * @param array $array The `array` which contains the potential reference.
     * @param string|int $key The key; either an `integer` or a `string`.
     * @return ?ReflectionReference Returns a `ReflectionReference` instance if `$array[$key]` is a
     *     reference, or `null` otherwise.
     * @link https://www.php.net/manual/en/reflectionreference.fromarrayelement.php
     */
    public static function fromArrayElement(array $array, string|int $key): ?ReflectionReference {}

    /**
     * Get unique ID of a reference
     * @return string Returns a `string` of unspecified format.
     * @link https://www.php.net/manual/en/reflectionreference.getid.php
     */
    public function getId(): string {}
}

/**
 * The `ReflectionType` class reports information about a function's parameter/return type or a
 *     class's property type. The Reflection extension declares the following subtypes:
 *     `ReflectionNamedType` (as of PHP 7.1.0) `ReflectionUnionType` (as of PHP 8.0.0)
 *     `ReflectionIntersectionType` (as of PHP 8.1.0)
 * @link https://www.php.net/manual/en/class.reflectiontype.php
 */
class ReflectionType
{
    /**
     * To string
     * @return string Returns the type of the parameter.
     * @link https://www.php.net/manual/en/reflectiontype.tostring.php
     */
    public function __toString(): string {}

    /**
     * Checks if null is allowed
     * @return bool `true` if `null` is allowed, otherwise `false`
     * @link https://www.php.net/manual/en/reflectiontype.allowsnull.php
     */
    public function allowsNull(): bool {}
}

/**
 * Inspect union type metadata at runtime. Available operations include `getTypes`.
 * @link https://www.php.net/manual/en/class.reflectionuniontype.php
 */
class ReflectionUnionType extends ReflectionType
{
    /**
     * Returns the types included in the union type
     * @return array An array of `ReflectionType` objects.
     * @link https://www.php.net/manual/en/reflectionuniontype.gettypes.php
     */
    public function getTypes(): array {}
}

/**
 * Inspect zend extension metadata at runtime. Available operations include `name`,
 * `__construct`, `__toString` and `getAuthor`.
 * @link https://www.php.net/manual/en/class.reflectionzendextension.php
 */
class ReflectionZendExtension
{
    /**
     * Name of the extension. Read-only, throws `ReflectionException` in attempt to
     * write.
     * @var string
     */
    public $name;

    /**
     * Constructs a ReflectionZendExtension object
     * @param string $name The extension name.
     * @link https://www.php.net/manual/en/reflectionzendextension.construct.php
     */
    public function __construct(string $name) {}

    /**
     * To string handler
     * @link https://www.php.net/manual/en/reflectionzendextension.tostring.php
     */
    public function __toString(): string {}

    /**
     * Gets author
     * @link https://www.php.net/manual/en/reflectionzendextension.getauthor.php
     */
    public function getAuthor(): string {}

    /**
     * Gets copyright
     * @link https://www.php.net/manual/en/reflectionzendextension.getcopyright.php
     */
    public function getCopyright(): string {}

    /**
     * Gets name
     * @link https://www.php.net/manual/en/reflectionzendextension.getname.php
     */
    public function getName(): string {}

    /**
     * Gets URL
     * @link https://www.php.net/manual/en/reflectionzendextension.geturl.php
     */
    public function getURL(): string {}

    /**
     * Gets version
     * @link https://www.php.net/manual/en/reflectionzendextension.getversion.php
     */
    public function getVersion(): string {}
}

/**
 * `Reflector` is an interface implemented by all exportable Reflection classes.
 * @link https://www.php.net/manual/en/class.reflector.php
 */
interface Reflector {}
