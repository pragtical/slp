<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * An Iterator that iterates over several iterators one after the other.
 * @link https://www.php.net/manual/en/class.appenditerator.php
 */
class AppendIterator extends IteratorIterator
{
    /**
     * Constructs an AppendIterator
     * @link https://www.php.net/manual/en/appenditerator.construct.php
     */
    public function __construct() {}

    /**
     * Appends an iterator
     * @param Iterator $iterator The iterator to append.
     * @link https://www.php.net/manual/en/appenditerator.append.php
     */
    public function append(Iterator $iterator): void {}

    /**
     * Gets the current value
     * @return mixed The current value if it is valid or `null` otherwise.
     * @link https://www.php.net/manual/en/appenditerator.current.php
     */
    public function current(): mixed {}

    /**
     * Gets the ArrayIterator
     * @return ArrayIterator Returns an `ArrayIterator` containing the appended iterators.
     * @link https://www.php.net/manual/en/appenditerator.getarrayiterator.php
     */
    public function getArrayIterator(): ArrayIterator {}

    /**
     * Gets an index of iterators
     * @return ?int Returns the zero-based, integer index of the current inner iterator if it exists,
     *     or `null` otherwise.
     * @link https://www.php.net/manual/en/appenditerator.getiteratorindex.php
     */
    public function getIteratorIndex(): ?int {}

    /**
     * Moves to the next element
     * @link https://www.php.net/manual/en/appenditerator.next.php
     */
    public function next(): void {}

    /**
     * Rewinds the Iterator
     * @link https://www.php.net/manual/en/appenditerator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Checks validity of the current element
     * @return bool Returns `true` if the current iteration is valid, `false` otherwise.
     * @link https://www.php.net/manual/en/appenditerator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Allows the removal of elements, and the modification of keys or values while iterating over
 *     `array`s or `object`s.
 * @link https://www.php.net/manual/en/class.arrayiterator.php
 */
class ArrayIterator
{
    /**
     * Entries can be accessed as properties (read and write).
     * @var int
     */
    public const ARRAY_AS_PROPS = UNKNOWN;

    /**
     * Properties of the object have their normal functionality when accessed as
     * list (`var_dump`, , etc.).
     * @var int
     */
    public const STD_PROP_LIST = UNKNOWN;

    /**
     * Construct an ArrayIterator
     * @param object|array $array The array or object to be iterated on. Passing an `object` is
     *     deprecated as of PHP 8.5.0.
     * @param int $flags Flags to control the behaviour of the `ArrayIterator` object. See
     *     `ArrayIterator::setFlags`.
     * @link https://www.php.net/manual/en/arrayiterator.construct.php
     */
    public function __construct(object|array $array = [], int $flags = 0) {}

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Append an element
     * @param mixed $value The value to append.
     * @link https://www.php.net/manual/en/arrayiterator.append.php
     */
    public function append(mixed $value): void {}

    /**
     * Sort entries by values
     * @link https://www.php.net/manual/en/arrayiterator.asort.php
     */
    public function asort(int $flags = SORT_REGULAR): true {}

    /**
     * Count elements
     * @return int The number of elements or public properties in the associated `array` or `object`,
     *     respectively.
     * @link https://www.php.net/manual/en/arrayiterator.count.php
     */
    public function count(): int {}

    /**
     * Return current array entry
     * @return mixed The current `array` entry.
     * @link https://www.php.net/manual/en/arrayiterator.current.php
     */
    public function current(): mixed {}

    /**
     * Get array copy
     * @return array A copy of the `array`, or array of public properties if ArrayIterator refers to
     *     an `object`.
     * @link https://www.php.net/manual/en/arrayiterator.getarraycopy.php
     */
    public function getArrayCopy(): array {}

    /**
     * Get behavior flags
     * @return int Returns the behavior flags of the ArrayIterator.
     * @link https://www.php.net/manual/en/arrayiterator.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Return current array key
     * @return string|int|null The current `array` key.
     * @link https://www.php.net/manual/en/arrayiterator.key.php
     */
    public function key(): string|int|null {}

    /**
     * Sort entries by keys
     * @link https://www.php.net/manual/en/arrayiterator.ksort.php
     */
    public function ksort(int $flags = SORT_REGULAR): true {}

    /**
     * Sort entries naturally, case insensitive
     * @link https://www.php.net/manual/en/arrayiterator.natcasesort.php
     */
    public function natcasesort(): true {}

    /**
     * Sort entries naturally
     * @link https://www.php.net/manual/en/arrayiterator.natsort.php
     */
    public function natsort(): true {}

    /**
     * Move to next entry
     * @link https://www.php.net/manual/en/arrayiterator.next.php
     */
    public function next(): void {}

    /**
     * Check if offset exists
     * @param mixed $key The offset being checked.
     * @return bool `true` if the offset exists, otherwise `false`
     * @link https://www.php.net/manual/en/arrayiterator.offsetexists.php
     */
    public function offsetExists(mixed $key): bool {}

    /**
     * Get value for an offset
     * @param mixed $key The offset to get the value from.
     * @return mixed The value at offset `key`.
     * @link https://www.php.net/manual/en/arrayiterator.offsetget.php
     */
    public function offsetGet(mixed $key): mixed {}

    /**
     * Set value for an offset
     * @param mixed $key The index to set for.
     * @param mixed $value The new value to store at the index.
     * @link https://www.php.net/manual/en/arrayiterator.offsetset.php
     */
    public function offsetSet(mixed $key, mixed $value): void {}

    /**
     * Unset value for an offset
     * @param mixed $key The offset to unset.
     * @link https://www.php.net/manual/en/arrayiterator.offsetunset.php
     */
    public function offsetUnset(mixed $key): void {}

    /**
     * Rewind array back to the start
     * @link https://www.php.net/manual/en/arrayiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Seeks to a position
     * @param int $offset The position to seek to.
     * @link https://www.php.net/manual/en/arrayiterator.seek.php
     */
    public function seek(int $offset): void {}

    /**
     * Serialize
     * @return string The serialized `ArrayIterator`.
     * @link https://www.php.net/manual/en/arrayiterator.serialize.php
     */
    public function serialize(): string {}

    /**
     * Set behaviour flags
     * @param int $flags The new ArrayIterator behavior. It takes on either a bitmask, or named
     *     constants. Using named constants is strongly encouraged to ensure compatibility for future
     *     versions.
     * @link https://www.php.net/manual/en/arrayiterator.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Sort with a user-defined comparison function and maintain index association
     * @link https://www.php.net/manual/en/arrayiterator.uasort.php
     */
    public function uasort(callable $callback): true {}

    /**
     * Sort by keys using a user-defined comparison function
     * @link https://www.php.net/manual/en/arrayiterator.uksort.php
     */
    public function uksort(callable $callback): true {}

    /**
     * Unserialize
     * @param string $data The serialized ArrayIterator object to be unserialized.
     * @link https://www.php.net/manual/en/arrayiterator.unserialize.php
     */
    public function unserialize(string $data): void {}

    /**
     * Check whether array contains more entries
     * @return bool Returns `true` if the iterator is valid, otherwise `false`
     * @link https://www.php.net/manual/en/arrayiterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * This class allows objects to work as arrays.
 * @link https://www.php.net/manual/en/class.arrayobject.php
 */
class ArrayObject
{
    /**
     * Entries can be accessed as properties (read and write). The `ArrayObject`
     * class uses its own logic to access properties, thus no warning or error is
     * raised when trying to read or write dynamic properties.
     * @var int
     */
    public const ARRAY_AS_PROPS = UNKNOWN;

    /**
     * Properties of the object have their normal functionality when accessed as
     * list (`var_dump`, , etc.).
     * @var int
     */
    public const STD_PROP_LIST = UNKNOWN;

    /**
     * Construct a new array object
     * @param object|array $array The `array` parameter accepts an `array` or an `object`. Passing an
     *     `object` is deprecated as of PHP 8.5.0.
     * @param int $flags Flags to control the behaviour of the `ArrayObject` object. See
     *     `ArrayObject::setFlags`.
     * @param string $iteratorClass Specify the class that will be used for iteration of the
     *     `ArrayObject` object. The class must be a subtype of the `ArrayIterator` class.
     * @link https://www.php.net/manual/en/arrayobject.construct.php
     */
    public function __construct(object|array $array = [], int $flags = 0, string $iteratorClass = 'ArrayIterator') {}

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Appends the value
     * @param mixed $value The value being appended.
     * @link https://www.php.net/manual/en/arrayobject.append.php
     */
    public function append(mixed $value): void {}

    /**
     * Sort the entries by value
     * @link https://www.php.net/manual/en/arrayobject.asort.php
     */
    public function asort(int $flags = SORT_REGULAR): true {}

    /**
     * Get the number of public properties in the ArrayObject
     * @return int The number of public properties in the `ArrayObject`.
     * @link https://www.php.net/manual/en/arrayobject.count.php
     */
    public function count(): int {}

    /**
     * Exchange the array for another one
     * @param object|array $array The new `array` or `object` to exchange with the current array.
     * @return array Returns the old `array`.
     * @link https://www.php.net/manual/en/arrayobject.exchangearray.php
     */
    public function exchangeArray(object|array $array): array {}

    /**
     * Creates a copy of the ArrayObject
     * @return array Returns a copy of the array. When the `ArrayObject` refers to an object, an array
     *     of the properties of that object will be returned.
     * @link https://www.php.net/manual/en/arrayobject.getarraycopy.php
     */
    public function getArrayCopy(): array {}

    /**
     * Gets the behavior flags
     * @return int Returns the behavior flags of the ArrayObject.
     * @link https://www.php.net/manual/en/arrayobject.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Create a new iterator from an ArrayObject instance
     * @return Iterator An iterator from an `ArrayObject`.
     * @link https://www.php.net/manual/en/arrayobject.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Gets the iterator classname for the ArrayObject
     * @return string Returns the iterator class name that is used to iterate over this object.
     * @link https://www.php.net/manual/en/arrayobject.getiteratorclass.php
     */
    public function getIteratorClass(): string {}

    /**
     * Sort the entries by key
     * @link https://www.php.net/manual/en/arrayobject.ksort.php
     */
    public function ksort(int $flags = SORT_REGULAR): true {}

    /**
     * Sort an array using a case insensitive "natural order" algorithm
     * @link https://www.php.net/manual/en/arrayobject.natcasesort.php
     */
    public function natcasesort(): true {}

    /**
     * Sort entries using a "natural order" algorithm
     * @link https://www.php.net/manual/en/arrayobject.natsort.php
     */
    public function natsort(): true {}

    /**
     * Returns whether the requested index exists
     * @param mixed $key The index being checked.
     * @return bool `true` if the requested index exists, otherwise `false`
     * @link https://www.php.net/manual/en/arrayobject.offsetexists.php
     */
    public function offsetExists(mixed $key): bool {}

    /**
     * Returns the value at the specified index
     * @param mixed $key The index with the value.
     * @return mixed The value at the specified index or `null`.
     * @link https://www.php.net/manual/en/arrayobject.offsetget.php
     */
    public function offsetGet(mixed $key): mixed {}

    /**
     * Sets the value at the specified index to newval
     * @param mixed $key The index being set.
     * @param mixed $value The new value for the `key`.
     * @link https://www.php.net/manual/en/arrayobject.offsetset.php
     */
    public function offsetSet(mixed $key, mixed $value): void {}

    /**
     * Unsets the value at the specified index
     * @param mixed $key The index being unset.
     * @link https://www.php.net/manual/en/arrayobject.offsetunset.php
     */
    public function offsetUnset(mixed $key): void {}

    /**
     * Serialize an ArrayObject
     * @return string The serialized representation of the `ArrayObject`.
     * @link https://www.php.net/manual/en/arrayobject.serialize.php
     */
    public function serialize(): string {}

    /**
     * Sets the behavior flags
     * @param int $flags The new ArrayObject behavior. It takes on either a bitmask, or named
     *     constants. Using named constants is strongly encouraged to ensure compatibility for future
     *     versions.
     * @link https://www.php.net/manual/en/arrayobject.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Sets the iterator classname for the ArrayObject
     * @param string $iteratorClass The classname of the array iterator to use when iterating over
     *     this object.
     * @link https://www.php.net/manual/en/arrayobject.setiteratorclass.php
     */
    public function setIteratorClass(string $iteratorClass): void {}

    /**
     * Sort the entries with a user-defined comparison function and maintain key association
     * @link https://www.php.net/manual/en/arrayobject.uasort.php
     */
    public function uasort(callable $callback): true {}

    /**
     * Sort the entries by keys using a user-defined comparison function
     * @link https://www.php.net/manual/en/arrayobject.uksort.php
     */
    public function uksort(callable $callback): true {}

    /**
     * Unserialize an ArrayObject
     * @param string $data The serialized `ArrayObject`.
     * @link https://www.php.net/manual/en/arrayobject.unserialize.php
     */
    public function unserialize(string $data): void {}
}

/**
 * Exception thrown if a callback refers to an undefined function or if some arguments are
 *     missing.
 * @link https://www.php.net/manual/en/class.badfunctioncallexception.php
 */
class BadFunctionCallException extends LogicException {}

/**
 * Exception thrown if a callback refers to an undefined method or if some arguments are missing.
 * @link https://www.php.net/manual/en/class.badmethodcallexception.php
 */
class BadMethodCallException extends BadFunctionCallException {}

/**
 * Wrap an iterator with lookahead so `hasNext()` can test whether another item
 * follows.
 * @link https://www.php.net/manual/en/class.cachingiterator.php
 */
class CachingIterator extends IteratorIterator
{
    /**
     * The current element converted to a `string`. The conversion is done when the
     * iterator moves to the element.
     * @var int
     */
    public const CALL_TOSTRING = UNKNOWN;

    /**
     * Don't throw exception in accessing children.
     * @var int
     */
    public const CATCH_GET_CHILD = UNKNOWN;

    /**
     * Cache all read data.
     * @var int
     */
    public const FULL_CACHE = UNKNOWN;

    /**
     * The current element converted to a `string`. The conversion is done when
     * this method is called.
     * @var int
     */
    public const TOSTRING_USE_CURRENT = UNKNOWN;

    /**
     * The inner iterator converted to a `string`. The conversion is done when the
     * iterator moves to the element, before the inner iterator is moved forward.
     * @var int
     */
    public const TOSTRING_USE_INNER = UNKNOWN;

    /**
     * The key of the current element converted to a `string`.
     * @var int
     */
    public const TOSTRING_USE_KEY = UNKNOWN;

    /**
     * Construct a new CachingIterator object for the iterator
     * @param Iterator $iterator The iterator to cache.
     * @param int $flags A bitmask of the CachingIterator constants.
     * @link https://www.php.net/manual/en/cachingiterator.construct.php
     */
    public function __construct(Iterator $iterator, int $flags = CachingIterator::CALL_TOSTRING) {}

    /**
     * Return the string representation of the current element
     * @return string The `string` representation of the current element.
     * @link https://www.php.net/manual/en/cachingiterator.tostring.php
     */
    public function __toString(): string {}

    /**
     * Return the number of elements in the cache
     * @return int Returns the number of elements in the cache.
     * @link https://www.php.net/manual/en/cachingiterator.count.php
     */
    public function count(): int {}

    /**
     * Retrieve the contents of the cache
     * @return array An `array` containing the cache items.
     * @link https://www.php.net/manual/en/cachingiterator.getcache.php
     */
    public function getCache(): array {}

    /**
     * Get flags used
     * @return int Returns a bitmask of the CachingIterator constants. Use the bitwise & operator to
     *     check whether a given flag is set.
     * @link https://www.php.net/manual/en/cachingiterator.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Check whether the inner iterator has a valid next element
     * @return bool Returns `true` if there is an element after the current one, `false` otherwise.
     * @link https://www.php.net/manual/en/cachingiterator.hasnext.php
     */
    public function hasNext(): bool {}

    /**
     * Move the iterator forward
     * @link https://www.php.net/manual/en/cachingiterator.next.php
     */
    public function next(): void {}

    /**
     * Check whether an element exists in the cache
     * @param mixed $key The key being checked.
     * @return bool Returns `true` if an element is stored under `key` in the cache, `false`
     *     otherwise.
     * @link https://www.php.net/manual/en/cachingiterator.offsetexists.php
     */
    public function offsetExists($key): bool {}

    /**
     * Return an element from the cache
     * @param mixed $key The key of the element to retrieve.
     * @return mixed Returns the cached element, or `null` if there is no element with the given `key`
     *     in the cache.
     * @link https://www.php.net/manual/en/cachingiterator.offsetget.php
     */
    public function offsetGet($key): mixed {}

    /**
     * Set an element in the cache
     * @param mixed $key The key of the element to be set.
     * @param mixed $value The new value for the `key`.
     * @link https://www.php.net/manual/en/cachingiterator.offsetset.php
     */
    public function offsetSet($key, mixed $value): void {}

    /**
     * Remove an element from the cache
     * @param mixed $key The key of the element to be removed.
     * @link https://www.php.net/manual/en/cachingiterator.offsetunset.php
     */
    public function offsetUnset($key): void {}

    /**
     * Rewind the iterator
     * @link https://www.php.net/manual/en/cachingiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Set the flags for the CachingIterator object
     * @param int $flags A bitmask of the CachingIterator constants. At most one of
     *     `CachingIterator::CALL_TOSTRING`, `CachingIterator::TOSTRING_USE_KEY`,
     *     `CachingIterator::TOSTRING_USE_CURRENT` and `CachingIterator::TOSTRING_USE_INNER` may be given.
     * @link https://www.php.net/manual/en/cachingiterator.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Check whether the current element is valid
     * @return bool Returns `true` if the current element is valid, `false` otherwise.
     * @link https://www.php.net/manual/en/cachingiterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Keep entries for which the callback accepts the current value, key and inner
 * iterator.
 * @link https://www.php.net/manual/en/class.callbackfilteriterator.php
 */
class CallbackFilterIterator extends FilterIterator
{
    /**
     * Create a filtered iterator from another iterator
     * @param Iterator $iterator The iterator to be filtered.
     * @param callable $callback The callback, which should return `true` to accept the current item
     *     or `false` otherwise. See Examples.
     * @link https://www.php.net/manual/en/callbackfilteriterator.construct.php
     */
    public function __construct(Iterator $iterator, callable $callback) {}

    /**
     * Calls the callback with the current value, the current key and the inner iterator as arguments
     * @return bool Returns `true` to accept the current item, or `false` otherwise.
     * @link https://www.php.net/manual/en/callbackfilteriterator.accept.php
     */
    public function accept(): bool {}
}

/**
 * The DirectoryIterator class provides a simple interface for viewing the contents of filesystem
 *     directories.
 * @link https://www.php.net/manual/en/class.directoryiterator.php
 */
class DirectoryIterator extends SplFileInfo
{
    /**
     * Constructs a new directory iterator from a path
     * @param string $directory The path of the directory to traverse.
     * @link https://www.php.net/manual/en/directoryiterator.construct.php
     */
    public function __construct(string $directory) {}

    /**
     * Get file name as a string
     * @return string Returns the file name of the current `DirectoryIterator` item.
     * @link https://www.php.net/manual/en/directoryiterator.tostring.php
     */
    public function __toString(): string {}

    /**
     * Return the current DirectoryIterator item
     * @return mixed The current `DirectoryIterator` item.
     * @link https://www.php.net/manual/en/directoryiterator.current.php
     */
    public function current(): mixed {}

    /**
     * Get base name of current DirectoryIterator item
     * @param string $suffix If the base name ends in `suffix`, this will be cut.
     * @return string The base name of the current `DirectoryIterator` item.
     * @link https://www.php.net/manual/en/directoryiterator.getbasename.php
     */
    public function getBasename(string $suffix = ''): string {}

    /**
     * Gets the file extension
     * @return string Returns a `string` containing the file extension, or an empty `string` if the
     *     file has no extension.
     * @link https://www.php.net/manual/en/directoryiterator.getextension.php
     */
    public function getExtension(): string {}

    /**
     * Return file name of current DirectoryIterator item
     * @return string Returns the file name of the current `DirectoryIterator` item.
     * @link https://www.php.net/manual/en/directoryiterator.getfilename.php
     */
    public function getFilename(): string {}

    /**
     * Determine if current DirectoryIterator item is '.' or '..'
     * @return bool `true` if the entry is `.` or `..`, otherwise `false`
     * @link https://www.php.net/manual/en/directoryiterator.isdot.php
     */
    public function isDot(): bool {}

    /**
     * Return the key for the current DirectoryIterator item
     * @return mixed The key for the current `DirectoryIterator` item as an `integer`.
     * @link https://www.php.net/manual/en/directoryiterator.key.php
     */
    public function key(): mixed {}

    /**
     * Move forward to next DirectoryIterator item
     * @link https://www.php.net/manual/en/directoryiterator.next.php
     */
    public function next(): void {}

    /**
     * Rewind the DirectoryIterator back to the start
     * @link https://www.php.net/manual/en/directoryiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Seek to a DirectoryIterator item
     * @param int $offset The zero-based numeric position to seek to.
     * @link https://www.php.net/manual/en/directoryiterator.seek.php
     */
    public function seek(int $offset): void {}

    /**
     * Check whether current DirectoryIterator position is a valid file
     * @return bool Returns `true` if the position is valid, otherwise `false`
     * @link https://www.php.net/manual/en/directoryiterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Exception thrown if a value does not adhere to a defined valid data domain.
 * @link https://www.php.net/manual/en/class.domainexception.php
 */
class DomainException extends LogicException {}

/**
 * The EmptyIterator class for an empty iterator.
 * @link https://www.php.net/manual/en/class.emptyiterator.php
 */
class EmptyIterator
{
    /**
     * Return the current element
     * @return never This method never returns.
     * @link https://www.php.net/manual/en/emptyiterator.current.php
     */
    public function current(): never {}

    /**
     * Return the key of the current element
     * @return never This method never returns.
     * @link https://www.php.net/manual/en/emptyiterator.key.php
     */
    public function key(): never {}

    /**
     * Advance to the next element
     * @link https://www.php.net/manual/en/emptyiterator.next.php
     */
    public function next(): void {}

    /**
     * Rewind to the first element
     * @link https://www.php.net/manual/en/emptyiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Checks whether the current element is valid
     * @return false `false`
     * @link https://www.php.net/manual/en/emptyiterator.valid.php
     */
    public function valid(): false {}
}

/**
 * The Filesystem iterator
 * @link https://www.php.net/manual/en/class.filesystemiterator.php
 */
class FilesystemIterator extends DirectoryIterator
{
    /**
     * Makes `FilesystemIterator::current` return an `SplFileInfo` instance.
     * @var int
     */
    public const CURRENT_AS_FILEINFO = UNKNOWN;

    /**
     * Makes `FilesystemIterator::current` return the pathname.
     * @var int
     */
    public const CURRENT_AS_PATHNAME = UNKNOWN;

    /**
     * Makes `FilesystemIterator::current` return $this (the FilesystemIterator).
     * @var int
     */
    public const CURRENT_AS_SELF = UNKNOWN;

    /**
     * Masks `FilesystemIterator::current`
     * @var int
     */
    public const CURRENT_MODE_MASK = UNKNOWN;

    /**
     * Makes `RecursiveDirectoryIterator::hasChildren` follow symlinks.
     * @var int
     */
    public const FOLLOW_SYMLINKS = UNKNOWN;

    /**
     * Makes `FilesystemIterator::key` return the filename.
     * @var int
     */
    public const KEY_AS_FILENAME = UNKNOWN;

    /**
     * Makes `FilesystemIterator::key` return the pathname.
     * @var int
     */
    public const KEY_AS_PATHNAME = UNKNOWN;

    /**
     * Masks `FilesystemIterator::key`
     * @var int
     */
    public const KEY_MODE_MASK = UNKNOWN;

    /**
     * Same as `FilesystemIterator::KEY_AS_FILENAME |
     * FilesystemIterator::CURRENT_AS_FILEINFO`.
     * @var int
     */
    public const NEW_CURRENT_AND_KEY = UNKNOWN;

    /**
     * Mask used for `FilesystemIterator::getFlags` and
     * `FilesystemIterator::setFlags`.
     * @var int
     */
    public const OTHER_MODE_MASK = UNKNOWN;

    /**
     * Skips dot files (`.` and `..`).
     * @var int
     */
    public const SKIP_DOTS = UNKNOWN;

    /**
     * Makes paths use Unix-style forward slash irrespective of system default.
     * Note that the `path` that is passed to the constructor is not modified.
     * @var int
     */
    public const UNIX_PATHS = UNKNOWN;

    /**
     * Constructs a new filesystem iterator
     * @param string $directory The path of the filesystem item to be iterated over.
     * @param int $flags Flags may be provided which will affect the behavior of some methods. A list
     *     of the flags can found under FilesystemIterator predefined constants. They can also be set
     *     later with `FilesystemIterator::setFlags`
     * @link https://www.php.net/manual/en/filesystemiterator.construct.php
     */
    public function __construct(string $directory, int $flags = 4096) {}

    /**
     * The current file
     * @return SplFileInfo|FilesystemIterator|string The filename, file information, or $this
     *     depending on the set flags. See the FilesystemIterator constants.
     * @link https://www.php.net/manual/en/filesystemiterator.current.php
     */
    public function current(): SplFileInfo|FilesystemIterator|string {}

    /**
     * Get the handling flags
     * @return int The integer value of the set flags.
     * @link https://www.php.net/manual/en/filesystemiterator.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Retrieve the key for the current file
     * @return string Returns the pathname or filename depending on the set flags. See the
     *     FilesystemIterator constants.
     * @link https://www.php.net/manual/en/filesystemiterator.key.php
     */
    public function key(): string {}

    /**
     * Rewinds back to the beginning
     * @link https://www.php.net/manual/en/filesystemiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Sets handling flags
     * @param int $flags The handling flags to set. See the FilesystemIterator constants.
     * @link https://www.php.net/manual/en/filesystemiterator.setflags.php
     */
    public function setFlags(int $flags): void {}
}

/**
 * This abstract iterator filters out unwanted values. This class should be extended to implement
 *     custom iterator filters. The `FilterIterator::accept` must be implemented in the subclass.
 * @link https://www.php.net/manual/en/class.filteriterator.php
 */
class FilterIterator extends IteratorIterator
{
    /**
     * Construct a filterIterator
     * @param Iterator $iterator The iterator that is being filtered.
     * @link https://www.php.net/manual/en/filteriterator.construct.php
     */
    public function __construct(Iterator $iterator) {}

    /**
     * Check whether the current element of the iterator is acceptable
     * @return bool `true` if the current element is acceptable, otherwise `false`.
     * @link https://www.php.net/manual/en/filteriterator.accept.php
     */
    public function accept(): bool {}

    /**
     * Move the iterator forward
     * @link https://www.php.net/manual/en/filteriterator.next.php
     */
    public function next(): void {}

    /**
     * Rewind the iterator
     * @link https://www.php.net/manual/en/filteriterator.rewind.php
     */
    public function rewind(): void {}
}

/**
 * Iterates through a file system in a similar fashion to `glob`.
 * @link https://www.php.net/manual/en/class.globiterator.php
 */
class GlobIterator extends FilesystemIterator
{
    /**
     * Construct a directory using glob
     * @param string $pattern A `glob` pattern.
     * @param int $flags Option flags, the flags may be a bitmask of the `FilesystemIterator`
     *     constants.
     * @link https://www.php.net/manual/en/globiterator.construct.php
     */
    public function __construct(string $pattern, int $flags = 0) {}

    /**
     * Get the number of directories and files
     * @return int The number of returned directories and files, as an `int`.
     * @link https://www.php.net/manual/en/globiterator.count.php
     */
    public function count(): int {}
}

/**
 * The `InfiniteIterator` allows one to infinitely iterate over an iterator without having to
 *     manually rewind the iterator upon reaching its end.
 * @link https://www.php.net/manual/en/class.infiniteiterator.php
 */
class InfiniteIterator extends IteratorIterator
{
    /**
     * Constructs an InfiniteIterator
     * @param Iterator $iterator The iterator to infinitely iterate over.
     * @link https://www.php.net/manual/en/infiniteiterator.construct.php
     */
    public function __construct(Iterator $iterator) {}

    /**
     * Moves the inner Iterator forward or rewinds it
     * @link https://www.php.net/manual/en/infiniteiterator.next.php
     */
    public function next(): void {}
}

/**
 * Exception thrown if an argument is not of the expected type.
 * @link https://www.php.net/manual/en/class.invalidargumentexception.php
 */
class InvalidArgumentException extends LogicException {}

/**
 * This iterator wrapper allows the conversion of anything that is Traversable into an Iterator.
 *     It is important to understand that most classes that do not implement Iterators have reasons as
 *     most likely they do not allow the full Iterator feature set.
 * @link https://www.php.net/manual/en/class.iteratoriterator.php
 */
class IteratorIterator
{
    /**
     * Create an iterator from anything that is traversable
     * @param Traversable $iterator The traversable iterator.
     * @param ?string $class The class name to use for the inner iterator. It allows to specify a
     *     different iterator class to wrap the provided iterator. By default, it will use the
     *     `IteratorIterator` class itself.
     * @link https://www.php.net/manual/en/iteratoriterator.construct.php
     */
    public function __construct(Traversable $iterator, ?string $class = NULL) {}

    /**
     * Get the current value
     * @return mixed The value of the current element.
     * @link https://www.php.net/manual/en/iteratoriterator.current.php
     */
    public function current(): mixed {}

    /**
     * Get the inner iterator
     * @return ?Iterator The inner iterator as passed to `IteratorIterator::__construct`, or `null`
     *     when there is no inner iterator.
     * @link https://www.php.net/manual/en/iteratoriterator.getinneriterator.php
     */
    public function getInnerIterator(): ?Iterator {}

    /**
     * Get the key of the current element
     * @return mixed The key of the current element.
     * @link https://www.php.net/manual/en/iteratoriterator.key.php
     */
    public function key(): mixed {}

    /**
     * Forward to the next element
     * @link https://www.php.net/manual/en/iteratoriterator.next.php
     */
    public function next(): void {}

    /**
     * Rewind to the first element
     * @link https://www.php.net/manual/en/iteratoriterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Checks if the current element is valid
     * @return bool Returns `true` if the current element is valid, otherwise `false`
     * @link https://www.php.net/manual/en/iteratoriterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Exception thrown if a length is invalid.
 * @link https://www.php.net/manual/en/class.lengthexception.php
 */
class LengthException extends LogicException {}

/**
 * The `LimitIterator` class allows iteration over a limited subset of items in an `Iterator`.
 * @link https://www.php.net/manual/en/class.limititerator.php
 */
class LimitIterator extends IteratorIterator
{
    /**
     * Construct a LimitIterator
     * @param Iterator $iterator The `Iterator` to limit.
     * @param int $offset Optional offset of the limit.
     * @param int $limit Optional count of the limit.
     * @link https://www.php.net/manual/en/limititerator.construct.php
     */
    public function __construct(Iterator $iterator, int $offset = 0, int $limit = -1) {}

    /**
     * Return the current position
     * @return int The current position.
     * @link https://www.php.net/manual/en/limititerator.getposition.php
     */
    public function getPosition(): int {}

    /**
     * Move the iterator forward
     * @link https://www.php.net/manual/en/limititerator.next.php
     */
    public function next(): void {}

    /**
     * Rewind the iterator to the specified starting offset
     * @link https://www.php.net/manual/en/limititerator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Seek to the given position
     * @param int $offset The position to seek to.
     * @return int Returns the offset position after seeking.
     * @link https://www.php.net/manual/en/limititerator.seek.php
     */
    public function seek(int $offset): int {}

    /**
     * Check whether the current element is valid
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/limititerator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Exception that represents error in the program logic. This kind of exception should lead
 *     directly to a fix in your code.
 * @link https://www.php.net/manual/en/class.logicexception.php
 */
class LogicException extends Exception {}

/**
 * Advance several attached iterators together. Flags determine whether all iterators
 * must remain valid.
 * @link https://www.php.net/manual/en/class.multipleiterator.php
 */
class MultipleIterator
{
    /**
     * Keys are created from sub iterators associated information.
     * @var int
     */
    public const MIT_KEYS_ASSOC = UNKNOWN;

    /**
     * Keys are created from the sub iterators position.
     * @var int
     */
    public const MIT_KEYS_NUMERIC = UNKNOWN;

    /**
     * Require all sub iterators to be valid in iteration.
     * @var int
     */
    public const MIT_NEED_ALL = UNKNOWN;

    /**
     * Do not require all sub iterators to be valid in iteration.
     * @var int
     */
    public const MIT_NEED_ANY = UNKNOWN;

    /**
     * Constructs a new MultipleIterator
     * @param int $flags The flags to set, according to the Flag Constants.
     *     `MultipleIterator::MIT_NEED_ALL` or `MultipleIterator::MIT_NEED_ANY`
     *     `MultipleIterator::MIT_KEYS_NUMERIC` or `MultipleIterator::MIT_KEYS_ASSOC`
     * @link https://www.php.net/manual/en/multipleiterator.construct.php
     */
    public function __construct(int $flags = 1) {}

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Attaches iterator information
     * @param Iterator $iterator The new iterator to attach.
     * @param string|int|null $info The associated information for the iterator, which must be an
     *     `int`, a `string`, or `null`. With `MultipleIterator::MIT_KEYS_ASSOC`, it is used as the key of
     *     the iterator's values in the arrays returned by `MultipleIterator::current` and
     *     `MultipleIterator::key`.
     * @link https://www.php.net/manual/en/multipleiterator.attachiterator.php
     */
    public function attachIterator(Iterator $iterator, string|int|null $info = NULL): void {}

    /**
     * Checks if an iterator is attached
     * @param Iterator $iterator The iterator to check.
     * @return bool Returns `true` if `iterator` is attached, `false` otherwise.
     * @link https://www.php.net/manual/en/multipleiterator.containsiterator.php
     */
    public function containsIterator(Iterator $iterator): bool {}

    /**
     * Gets the number of attached iterator instances
     * @return int The number of attached iterator instances (as an `int`).
     * @link https://www.php.net/manual/en/multipleiterator.countiterators.php
     */
    public function countIterators(): int {}

    /**
     * Gets the current elements of the attached iterators
     * @return array An `array` containing the current elements of each attached iterator. With
     *     `MultipleIterator::MIT_NEED_ANY`, `null` is used for the iterators that are not valid.
     * @link https://www.php.net/manual/en/multipleiterator.current.php
     */
    public function current(): array {}

    /**
     * Detaches an iterator
     * @param Iterator $iterator The iterator to detach.
     * @link https://www.php.net/manual/en/multipleiterator.detachiterator.php
     */
    public function detachIterator(Iterator $iterator): void {}

    /**
     * Gets the flag information
     * @return int Returns a bitmask of the MultipleIterator constants. As
     *     `MultipleIterator::MIT_NEED_ANY` and `MultipleIterator::MIT_KEYS_NUMERIC` are `0`, use the
     *     bitwise & operator to check for `MultipleIterator::MIT_NEED_ALL` and
     *     `MultipleIterator::MIT_KEYS_ASSOC`.
     * @link https://www.php.net/manual/en/multipleiterator.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Gets the keys of the attached iterators
     * @return array An `array` containing the current keys of each attached iterator. With
     *     `MultipleIterator::MIT_NEED_ANY`, `null` is used for the iterators that are not valid.
     * @link https://www.php.net/manual/en/multipleiterator.key.php
     */
    public function key(): array {}

    /**
     * Moves all attached iterator instances forward
     * @link https://www.php.net/manual/en/multipleiterator.next.php
     */
    public function next(): void {}

    /**
     * Rewinds all attached iterator instances
     * @link https://www.php.net/manual/en/multipleiterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Sets flags
     * @param int $flags A bitmask of the MultipleIterator constants: `MultipleIterator::MIT_NEED_ALL`
     *     or `MultipleIterator::MIT_NEED_ANY`, combined with `MultipleIterator::MIT_KEYS_NUMERIC` or
     *     `MultipleIterator::MIT_KEYS_ASSOC`.
     * @link https://www.php.net/manual/en/multipleiterator.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Checks the validity of sub iterators
     * @return bool Returns `true` if all attached iterators are valid
     *     (`MultipleIterator::MIT_NEED_ALL`) or at least one is valid (`MultipleIterator::MIT_NEED_ANY`),
     *     otherwise `false`. If no iterator is attached, `false` is returned.
     * @link https://www.php.net/manual/en/multipleiterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * This iterator ignores rewind operations. This allows processing an iterator in multiple partial
 *     foreach loops.
 * @link https://www.php.net/manual/en/class.norewinditerator.php
 */
class NoRewindIterator extends IteratorIterator
{
    /**
     * Construct a NoRewindIterator
     * @param Iterator $iterator The iterator being used.
     * @link https://www.php.net/manual/en/norewinditerator.construct.php
     */
    public function __construct(Iterator $iterator) {}

    /**
     * Get the current value
     * @return mixed The current value.
     * @link https://www.php.net/manual/en/norewinditerator.current.php
     */
    public function current(): mixed {}

    /**
     * Get the current key
     * @return mixed The current key.
     * @link https://www.php.net/manual/en/norewinditerator.key.php
     */
    public function key(): mixed {}

    /**
     * Forward to the next element
     * @link https://www.php.net/manual/en/norewinditerator.next.php
     */
    public function next(): void {}

    /**
     * Prevents the rewind operation on the inner iterator
     * @link https://www.php.net/manual/en/norewinditerator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Validates the iterator
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/norewinditerator.valid.php
     */
    public function valid(): bool {}
}

/**
 * Exception thrown if a value is not a valid key. This represents errors that cannot be detected
 *     at compile time.
 * @link https://www.php.net/manual/en/class.outofboundsexception.php
 */
class OutOfBoundsException extends RuntimeException {}

/**
 * Exception thrown when an illegal index was requested. This represents errors that should be
 *     detected at compile time.
 * @link https://www.php.net/manual/en/class.outofrangeexception.php
 */
class OutOfRangeException extends LogicException {}

/**
 * Classes implementing `OuterIterator` can be used to iterate over iterators.
 * @link https://www.php.net/manual/en/class.outeriterator.php
 */
interface OuterIterator
{
    /**
     * Returns the inner iterator for the current entry
     * @return ?Iterator Returns the inner iterator for the current entry if it exists, or `null`
     *     otherwise.
     * @link https://www.php.net/manual/en/outeriterator.getinneriterator.php
     */
    public function getInnerIterator(): ?Iterator;
}

/**
 * Exception thrown when adding an element to a full container.
 * @link https://www.php.net/manual/en/class.overflowexception.php
 */
class OverflowException extends RuntimeException {}

/**
 * This extended `FilterIterator` allows a recursive iteration using `RecursiveIteratorIterator`
 *     that only shows those elements which have children.
 * @link https://www.php.net/manual/en/class.parentiterator.php
 */
class ParentIterator extends RecursiveFilterIterator
{
    /**
     * Constructs a ParentIterator
     * @param RecursiveIterator $iterator The iterator being constructed upon.
     * @link https://www.php.net/manual/en/parentiterator.construct.php
     */
    public function __construct(RecursiveIterator $iterator) {}

    /**
     * Determines acceptability
     * @return bool `true` if the current element is acceptable, otherwise `false`.
     * @link https://www.php.net/manual/en/parentiterator.accept.php
     */
    public function accept(): bool {}
}

/**
 * Exception thrown to indicate range errors during program execution. Normally this means there
 *     was an arithmetic error other than under/overflow. This is the runtime version of
 *     `DomainException`.
 * @link https://www.php.net/manual/en/class.rangeexception.php
 */
class RangeException extends RuntimeException {}

/**
 * This iterator allows for unsetting and modifying values and keys while iterating over arrays
 *     and objects, in the same way as the `ArrayIterator`. Additionally, it is possible to iterate
 *     over the current iterator entry.
 * @link https://www.php.net/manual/en/class.recursivearrayiterator.php
 */
class RecursiveArrayIterator extends ArrayIterator
{
    /**
     * Treat only arrays (not objects) as having children for recursive iteration.
     * @var int
     */
    public const CHILD_ARRAYS_ONLY = UNKNOWN;

    /**
     * Returns an iterator for the current entry if it is an `array` or an `object`
     * @return ?RecursiveArrayIterator An iterator for the current entry, if it is an `array` or
     *     `object`; or `null` on failure.
     * @link https://www.php.net/manual/en/recursivearrayiterator.getchildren.php
     */
    public function getChildren(): ?RecursiveArrayIterator {}

    /**
     * Returns whether current entry is an array or an object
     * @return bool Returns `true` if the current entry is an `array` or an `object`, otherwise
     *     `false` is returned.
     * @link https://www.php.net/manual/en/recursivearrayiterator.haschildren.php
     */
    public function hasChildren(): bool {}
}

/**
 * Add lookahead and optional caching while preserving access to child iterators.
 * @link https://www.php.net/manual/en/class.recursivecachingiterator.php
 */
class RecursiveCachingIterator extends CachingIterator
{
    /**
     * Construct
     * @param Iterator $iterator The iterator being used. It must be a RecursiveIterator.
     * @param int $flags A bitmask of the CachingIterator constants, as for
     *     `CachingIterator::__construct`.
     * @link https://www.php.net/manual/en/recursivecachingiterator.construct.php
     */
    public function __construct(Iterator $iterator, int $flags = RecursiveCachingIterator::CALL_TOSTRING) {}

    /**
     * Return the inner iterator's children as a RecursiveCachingIterator
     * @return ?RecursiveCachingIterator The children of the current element, as a
     *     `RecursiveCachingIterator`; or `null` if the current element has no children.
     * @link https://www.php.net/manual/en/recursivecachingiterator.getchildren.php
     */
    public function getChildren(): ?RecursiveCachingIterator {}

    /**
     * Check whether the current element of the inner iterator has children
     * @return bool Returns `true` if the current element has children, `false` otherwise.
     * @link https://www.php.net/manual/en/recursivecachingiterator.haschildren.php
     */
    public function hasChildren(): bool {}
}

/**
 * Filter a tree with a callback. Accept parent entries to allow traversal into their
 * children.
 * @link https://www.php.net/manual/en/class.recursivecallbackfilteriterator.php
 */
class RecursiveCallbackFilterIterator extends CallbackFilterIterator
{
    /**
     * Create a RecursiveCallbackFilterIterator from a RecursiveIterator
     * @param RecursiveIterator $iterator The recursive iterator to be filtered.
     * @param callable $callback The callback, which should return `true` to accept the current item
     *     or `false` otherwise. See Examples.
     * @link https://www.php.net/manual/en/recursivecallbackfilteriterator.construct.php
     */
    public function __construct(RecursiveIterator $iterator, callable $callback) {}

    /**
     * Return the inner iterator's children contained in a RecursiveCallbackFilterIterator
     * @return RecursiveCallbackFilterIterator Returns a `RecursiveCallbackFilterIterator` containing
     *     the children.
     * @link https://www.php.net/manual/en/recursivecallbackfilteriterator.getchildren.php
     */
    public function getChildren(): RecursiveCallbackFilterIterator {}

    /**
     * Check whether the inner iterator's current element has children
     * @return bool Returns `true` if the current element has children, `false` otherwise.
     * @link https://www.php.net/manual/en/recursivecallbackfilteriterator.haschildren.php
     */
    public function hasChildren(): bool {}
}

/**
 * The `RecursiveDirectoryIterator` provides an interface for iterating recursively over
 *     filesystem directories.
 * @link https://www.php.net/manual/en/class.recursivedirectoryiterator.php
 */
class RecursiveDirectoryIterator extends FilesystemIterator
{
    /**
     * Constructs a RecursiveDirectoryIterator
     * @param string $directory The path of the directory to be iterated over.
     * @param int $flags Flags may be provided which will affect the behavior of some methods. A list
     *     of the flags can found under FilesystemIterator predefined constants. They can also be set
     *     later with `FilesystemIterator::setFlags`.
     * @link https://www.php.net/manual/en/recursivedirectoryiterator.construct.php
     */
    public function __construct(string $directory, int $flags = 0) {}

    /**
     * Returns an iterator for the current entry if it is a directory
     * @return RecursiveDirectoryIterator The filename, file information, or $this depending on the
     *     set flags. See the FilesystemIterator constants.
     * @link https://www.php.net/manual/en/recursivedirectoryiterator.getchildren.php
     */
    public function getChildren(): RecursiveDirectoryIterator {}

    /**
     * Get sub path
     * @return string The sub path.
     * @link https://www.php.net/manual/en/recursivedirectoryiterator.getsubpath.php
     */
    public function getSubPath(): string {}

    /**
     * Get sub path and name
     * @return string The sub path (sub directory) and filename.
     * @link https://www.php.net/manual/en/recursivedirectoryiterator.getsubpathname.php
     */
    public function getSubPathname(): string {}

    /**
     * Returns whether current entry is a directory and not '.' or '..'
     * @return bool Returns whether the current entry is a directory, but not '.' or '..'
     * @link https://www.php.net/manual/en/recursivedirectoryiterator.haschildren.php
     */
    public function hasChildren(bool $allowLinks = false): bool {}
}

/**
 * This abstract iterator filters out unwanted values for a `RecursiveIterator`. This class should
 *     be extended to implement custom filters. The `RecursiveFilterIterator::accept` must be
 *     implemented in the subclass.
 * @link https://www.php.net/manual/en/class.recursivefilteriterator.php
 */
class RecursiveFilterIterator extends FilterIterator
{
    /**
     * Create a RecursiveFilterIterator from a RecursiveIterator
     * @param RecursiveIterator $iterator The `RecursiveIterator` to be filtered.
     * @link https://www.php.net/manual/en/recursivefilteriterator.construct.php
     */
    public function __construct(RecursiveIterator $iterator) {}

    /**
     * Return the inner iterator's children contained in a RecursiveFilterIterator
     * @return ?RecursiveFilterIterator Returns a `RecursiveFilterIterator` containing the inner
     *     iterator's children.
     * @link https://www.php.net/manual/en/recursivefilteriterator.getchildren.php
     */
    public function getChildren(): ?RecursiveFilterIterator {}

    /**
     * Check whether the inner iterator's current element has children
     * @return bool `true` if the inner iterator has children, otherwise `false`
     * @link https://www.php.net/manual/en/recursivefilteriterator.haschildren.php
     */
    public function hasChildren(): bool {}
}

/**
 * Classes implementing `RecursiveIterator` can be used to iterate over iterators recursively.
 * @link https://www.php.net/manual/en/class.recursiveiterator.php
 */
interface RecursiveIterator
{
    /**
     * Returns an iterator for the current entry
     * @return ?RecursiveIterator Returns an iterator for the current entry if it exists, or `null`
     *     otherwise.
     * @link https://www.php.net/manual/en/recursiveiterator.getchildren.php
     */
    public function getChildren(): ?RecursiveIterator;

    /**
     * Returns if an iterator can be created for the current entry
     * @return bool Returns `true` if the current entry can be iterated over, otherwise returns
     *     `false`.
     * @link https://www.php.net/manual/en/recursiveiterator.haschildren.php
     */
    public function hasChildren(): bool;
}

/**
 * Can be used to iterate through recursive iterators.
 * @link https://www.php.net/manual/en/class.recursiveiteratoriterator.php
 */
class RecursiveIteratorIterator
{
    /**
     * Continue traversal if retrieving a child iterator throws an exception.
     * @var int
     */
    public const CATCH_GET_CHILD = UNKNOWN;

    /**
     * Visit descendants before yielding their parent entry.
     * @var int
     */
    public const CHILD_FIRST = UNKNOWN;

    /**
     * Yield only entries that have no child iterator.
     * @var int
     */
    public const LEAVES_ONLY = UNKNOWN;

    /**
     * Visit each parent before descending into its child iterator.
     * @var int
     */
    public const SELF_FIRST = UNKNOWN;

    /**
     * Construct a RecursiveIteratorIterator
     * @param Traversable $iterator The iterator being constructed from. Either a `RecursiveIterator`
     *     or `IteratorAggregate`.
     * @param int $mode Optional mode. Possible values are `RecursiveIteratorIterator::LEAVES_ONLY` -
     *     The default. Lists only leaves in iteration. `RecursiveIteratorIterator::SELF_FIRST` - Lists
     *     leaves and parents in iteration with parents coming first.
     * @param int $flags Optional flag. Possible values are
     *     `RecursiveIteratorIterator::CATCH_GET_CHILD` which will then ignore exceptions thrown in calls
     *     to `RecursiveIteratorIterator::callGetChildren`.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.construct.php
     */
    public function __construct(Traversable $iterator, int $mode = RecursiveIteratorIterator::LEAVES_ONLY, int $flags = 0) {}

    /**
     * Begin children
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.beginchildren.php
     */
    public function beginChildren(): void {}

    /**
     * Begin Iteration
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.beginiteration.php
     */
    public function beginIteration(): void {}

    /**
     * Get children
     * @return ?RecursiveIterator A `RecursiveIterator` on success, or `null` on failure.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.callgetchildren.php
     */
    public function callGetChildren(): ?RecursiveIterator {}

    /**
     * Has children
     * @return bool Returns whether the element has children.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.callhaschildren.php
     */
    public function callHasChildren(): bool {}

    /**
     * Access the current element value
     * @return mixed The current elements value.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.current.php
     */
    public function current(): mixed {}

    /**
     * End children
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.endchildren.php
     */
    public function endChildren(): void {}

    /**
     * End Iteration
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.enditeration.php
     */
    public function endIteration(): void {}

    /**
     * Get the current depth of the recursive iteration
     * @return int The current depth of the recursive iteration.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.getdepth.php
     */
    public function getDepth(): int {}

    /**
     * Get inner iterator
     * @return RecursiveIterator The current active sub iterator.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.getinneriterator.php
     */
    public function getInnerIterator(): RecursiveIterator {}

    /**
     * Get max depth
     * @return int|false The maximum accepted depth, or `false` if any depth is allowed.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.getmaxdepth.php
     */
    public function getMaxDepth(): int|false {}

    /**
     * The current active sub iterator
     * @return ?RecursiveIterator The current active sub iterator on success; `null` on failure.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.getsubiterator.php
     */
    public function getSubIterator(?int $level = NULL): ?RecursiveIterator {}

    /**
     * Access the current key
     * @return mixed The current key.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.key.php
     */
    public function key(): mixed {}

    /**
     * Move forward to the next element
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.next.php
     */
    public function next(): void {}

    /**
     * Next element
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.nextelement.php
     */
    public function nextElement(): void {}

    /**
     * Rewind the iterator to the first element of the top level inner iterator
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.rewind.php
     */
    public function rewind(): void {}

    /**
     * Set max depth
     * @param int $maxDepth The maximum allowed depth. `-1` is used for any depth.
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.setmaxdepth.php
     */
    public function setMaxDepth(int $maxDepth = -1): void {}

    /**
     * Check whether the current position is valid
     * @return bool `true` if the current position is valid, otherwise `false`
     * @link https://www.php.net/manual/en/recursiveiteratoriterator.valid.php
     */
    public function valid(): bool {}
}

/**
 * This recursive iterator can filter another recursive iterator via a regular expression.
 * @link https://www.php.net/manual/en/class.recursiveregexiterator.php
 */
class RecursiveRegexIterator extends RegexIterator
{
    /**
     * Creates a new RecursiveRegexIterator
     * @param RecursiveIterator $iterator The recursive iterator to apply this regex filter to.
     * @param string $pattern The regular expression to match.
     * @param int $mode Operation mode, see `RegexIterator::setMode` for a list of modes.
     * @param int $flags Special flags, see `RegexIterator::setFlags` for a list of available flags.
     * @param int $pregFlags The regular expression flags. These flags depend on the operation mode
     *     parameter:
     * @link https://www.php.net/manual/en/recursiveregexiterator.construct.php
     */
    public function __construct(RecursiveIterator $iterator, string $pattern, int $mode = RecursiveRegexIterator::MATCH, int $flags = 0, int $pregFlags = 0) {}

    /**
     * Test whether the current entry matches the recursive iterator filter.
     */
    public function accept(): bool {}

    /**
     * Returns an iterator for the current entry
     * @return RecursiveRegexIterator An iterator for the current entry, if it can be iterated over by
     *     the inner iterator.
     * @link https://www.php.net/manual/en/recursiveregexiterator.getchildren.php
     */
    public function getChildren(): RecursiveRegexIterator {}

    /**
     * Returns whether an iterator can be obtained for the current entry
     * @return bool Returns `true` if an iterator can be obtained for the current entry, otherwise
     *     returns `false`.
     * @link https://www.php.net/manual/en/recursiveregexiterator.haschildren.php
     */
    public function hasChildren(): bool {}
}

/**
 * Allows iterating over a `RecursiveIterator` to generate an ASCII graphic tree.
 * @link https://www.php.net/manual/en/class.recursivetreeiterator.php
 */
class RecursiveTreeIterator extends RecursiveIteratorIterator
{
    /**
     * Use the original current without adding the formatted tree prefix.
     * @var int
     */
    public const BYPASS_CURRENT = UNKNOWN;

    /**
     * Use the original key without adding the formatted tree prefix.
     * @var int
     */
    public const BYPASS_KEY = UNKNOWN;

    /**
     * Select the end has next segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_END_HAS_NEXT = UNKNOWN;

    /**
     * Select the end last segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_END_LAST = UNKNOWN;

    /**
     * Select the left segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_LEFT = UNKNOWN;

    /**
     * Select the mid has next segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_MID_HAS_NEXT = UNKNOWN;

    /**
     * Select the mid last segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_MID_LAST = UNKNOWN;

    /**
     * Select the right segment when customizing a tree with
     * `RecursiveTreeIterator::setPrefixPart()`.
     * @var int
     */
    public const PREFIX_RIGHT = UNKNOWN;

    /**
     * Construct a RecursiveTreeIterator
     * @param RecursiveIterator|IteratorAggregate $iterator The `RecursiveIterator` or
     *     `IteratorAggregate` to iterate over.
     * @param int $flags Flags may be provided which will affect the behavior of some methods. A list
     *     of the flags can found under RecursiveTreeIterator predefined constants.
     * @param int $mode Flags to affect the behavior of the `RecursiveIteratorIterator` used
     *     internally.
     * @link https://www.php.net/manual/en/recursivetreeiterator.construct.php
     */
    public function __construct(RecursiveIterator|IteratorAggregate $iterator, int $flags = RecursiveTreeIterator::BYPASS_KEY, int $cachingIteratorFlags = CachingIterator::CATCH_GET_CHILD, int $mode = RecursiveTreeIterator::SELF_FIRST) {}

    /**
     * Get current element
     * @return mixed Returns the current element prefixed and postfixed.
     * @link https://www.php.net/manual/en/recursivetreeiterator.current.php
     */
    public function current(): mixed {}

    /**
     * Get current entry
     * @return string Returns the part of the tree built for the current element.
     * @link https://www.php.net/manual/en/recursivetreeiterator.getentry.php
     */
    public function getEntry(): string {}

    /**
     * Get the postfix
     * @return string Returns the string to place after the current element.
     * @link https://www.php.net/manual/en/recursivetreeiterator.getpostfix.php
     */
    public function getPostfix(): string {}

    /**
     * Get the prefix
     * @return string Returns the string to place in front of current element
     * @link https://www.php.net/manual/en/recursivetreeiterator.getprefix.php
     */
    public function getPrefix(): string {}

    /**
     * Get the key of the current element
     * @return mixed Returns the current key prefixed and postfixed.
     * @link https://www.php.net/manual/en/recursivetreeiterator.key.php
     */
    public function key(): mixed {}

    /**
     * Set postfix
     * @link https://www.php.net/manual/en/recursivetreeiterator.setpostfix.php
     */
    public function setPostfix(string $postfix): void {}

    /**
     * Set a part of the prefix
     * @param int $part One of the RecursiveTreeIterator::PREFIX_* constants.
     * @param string $value The value to assign to the part of the prefix specified in `part`.
     * @link https://www.php.net/manual/en/recursivetreeiterator.setprefixpart.php
     */
    public function setPrefixPart(int $part, string $value): void {}
}

/**
 * This iterator can be used to filter another iterator based on a regular expression.
 * @link https://www.php.net/manual/en/class.regexiterator.php
 */
class RegexIterator extends FilterIterator
{
    /**
     * Replacement text used when the regex iterator operates in `REPLACE` mode.
     * @var ?string
     */
    public $replacement;

    /**
     * Return all matches for the current entry (see `preg_match_all`).
     * @var int
     */
    public const ALL_MATCHES = UNKNOWN;

    /**
     * Return the first match for the current entry (see `preg_match`).
     * @var int
     */
    public const GET_MATCH = UNKNOWN;

    /**
     * Inverts the return value of `RegexIterator::accept`.
     * @var int
     */
    public const INVERT_MATCH = UNKNOWN;

    /**
     * Only execute match (filter) for the current entry (see `preg_match`).
     * @var int
     */
    public const MATCH = UNKNOWN;

    /**
     * Replace the current entry (see `preg_replace`; Not fully implemented yet)
     * @var int
     */
    public const REPLACE = UNKNOWN;

    /**
     * Returns the split values for the current entry (see `preg_split`).
     * @var int
     */
    public const SPLIT = UNKNOWN;

    /**
     * Special flag: Match the entry key instead of the entry value.
     * @var int
     */
    public const USE_KEY = UNKNOWN;

    /**
     * Create a new RegexIterator
     * @param Iterator $iterator The iterator to apply this regex filter to.
     * @param string $pattern The regular expression to match.
     * @param int $mode Operation mode, see `RegexIterator::setMode` for a list of modes.
     * @param int $flags Special flags, see `RegexIterator::setFlags` for a list of available flags.
     * @param int $pregFlags The regular expression flags. These flags depend on the operation mode
     *     parameter:
     * @link https://www.php.net/manual/en/regexiterator.construct.php
     */
    public function __construct(Iterator $iterator, string $pattern, int $mode = RegexIterator::MATCH, int $flags = 0, int $pregFlags = 0) {}

    /**
     * Get accept status
     * @return bool `true` if a match, `false` otherwise.
     * @link https://www.php.net/manual/en/regexiterator.accept.php
     */
    public function accept(): bool {}

    /**
     * Get flags
     * @return int Returns the set flags.
     * @link https://www.php.net/manual/en/regexiterator.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Returns operation mode
     * @return int Returns the operation mode.
     * @link https://www.php.net/manual/en/regexiterator.getmode.php
     */
    public function getMode(): int {}

    /**
     * Returns the regular expression flags
     * @return int Returns a bitmask of the regular expression flags.
     * @link https://www.php.net/manual/en/regexiterator.getpregflags.php
     */
    public function getPregFlags(): int {}

    /**
     * Returns current regular expression
     * @link https://www.php.net/manual/en/regexiterator.getregex.php
     */
    public function getRegex(): string {}

    /**
     * Sets the flags
     * @param int $flags The flags to set, a bitmask of class constants.
     * @link https://www.php.net/manual/en/regexiterator.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Sets the operation mode
     * @param int $mode The operation mode.
     * @link https://www.php.net/manual/en/regexiterator.setmode.php
     */
    public function setMode(int $mode): void {}

    /**
     * Sets the regular expression flags
     * @param int $pregFlags The regular expression flags. See `RegexIterator::__construct` for an
     *     overview of available flags.
     * @link https://www.php.net/manual/en/regexiterator.setpregflags.php
     */
    public function setPregFlags(int $pregFlags): void {}
}

/**
 * Exception thrown if an error which can only be found on runtime occurs.
 * @link https://www.php.net/manual/en/class.runtimeexception.php
 */
class RuntimeException extends Exception {}

/**
 * The Seekable iterator.
 * @link https://www.php.net/manual/en/class.seekableiterator.php
 */
interface SeekableIterator
{
    /**
     * Seeks to a position
     * @param int $offset The position to seek to.
     * @link https://www.php.net/manual/en/seekableiterator.seek.php
     */
    public function seek(int $offset): void;
}

/**
 * The SplDoublyLinkedList class provides the main functionalities of a doubly linked list.
 * @link https://www.php.net/manual/en/class.spldoublylinkedlist.php
 */
class SplDoublyLinkedList
{
    /**
     * Iteration will remove the iterated elements.
     * @var int
     */
    public const IT_MODE_DELETE = UNKNOWN;

    /**
     * The list will be iterated in a first in, first out order, like a queue.
     * @var int
     */
    public const IT_MODE_FIFO = UNKNOWN;

    /**
     * Iteration will not remove the iterated elements.
     * @var int
     */
    public const IT_MODE_KEEP = UNKNOWN;

    /**
     * The list will be iterated in a last in, first out order, like a stack.
     * @var int
     */
    public const IT_MODE_LIFO = UNKNOWN;

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Add/insert a new value at the specified index
     * @param int $index The index where the new value is to be inserted.
     * @param mixed $value The new value for the `index`.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.add.php
     */
    public function add(int $index, mixed $value): void {}

    /**
     * Peeks at the node from the beginning of the doubly linked list
     * @return mixed The value of the first node.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.bottom.php
     */
    public function bottom(): mixed {}

    /**
     * Counts the number of elements in the doubly linked list
     * @return int Returns the number of elements in the doubly linked list.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.count.php
     */
    public function count(): int {}

    /**
     * Return current array entry
     * @return mixed The current node value.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.current.php
     */
    public function current(): mixed {}

    /**
     * Returns the mode of iteration
     * @return int Returns the different modes and flags that affect the iteration.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.getiteratormode.php
     */
    public function getIteratorMode(): int {}

    /**
     * Checks whether the doubly linked list is empty
     * @return bool Returns whether the doubly linked list is empty.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.isempty.php
     */
    public function isEmpty(): bool {}

    /**
     * Return current node index
     * @return int The current node index.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.key.php
     */
    public function key(): int {}

    /**
     * Move to next entry
     * @link https://www.php.net/manual/en/spldoublylinkedlist.next.php
     */
    public function next(): void {}

    /**
     * Returns whether the requested $index exists
     * @param mixed $index The index being checked.
     * @return bool `true` if the requested `index` exists, otherwise `false`
     * @link https://www.php.net/manual/en/spldoublylinkedlist.offsetexists.php
     */
    public function offsetExists($index): bool {}

    /**
     * Returns the value at the specified $index
     * @param mixed $index The index with the value.
     * @return mixed The value at the specified `index`.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.offsetget.php
     */
    public function offsetGet($index): mixed {}

    /**
     * Sets the value at the specified $index to $value
     * @param mixed $index The index being set. If `null`, the next value will be added after the last
     *     item.
     * @param mixed $value The new value for the `index`.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.offsetset.php
     */
    public function offsetSet($index, mixed $value): void {}

    /**
     * Unsets the value at the specified $index
     * @param mixed $index The index being unset.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.offsetunset.php
     */
    public function offsetUnset($index): void {}

    /**
     * Pops a node from the end of the doubly linked list
     * @return mixed The value of the popped node.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.pop.php
     */
    public function pop(): mixed {}

    /**
     * Move to previous entry
     * @link https://www.php.net/manual/en/spldoublylinkedlist.prev.php
     */
    public function prev(): void {}

    /**
     * Pushes an element at the end of the doubly linked list
     * @param mixed $value The value to push.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.push.php
     */
    public function push(mixed $value): void {}

    /**
     * Rewind iterator back to the start
     * @link https://www.php.net/manual/en/spldoublylinkedlist.rewind.php
     */
    public function rewind(): void {}

    /**
     * Serializes the storage
     * @return string The serialized string.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.serialize.php
     */
    public function serialize(): string {}

    /**
     * Sets the mode of iteration
     * @param int $mode There are two orthogonal sets of modes that can be set:
     * @return int Returns the different modes and flags that affect the iteration.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.setiteratormode.php
     */
    public function setIteratorMode(int $mode): int {}

    /**
     * Shifts a node from the beginning of the doubly linked list
     * @return mixed The value of the shifted node.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.shift.php
     */
    public function shift(): mixed {}

    /**
     * Peeks at the node from the end of the doubly linked list
     * @return mixed The value of the last node.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.top.php
     */
    public function top(): mixed {}

    /**
     * Unserializes the storage
     * @param string $data The serialized string.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.unserialize.php
     */
    public function unserialize(string $data): void {}

    /**
     * Prepends the doubly linked list with an element
     * @param mixed $value The value to unshift.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.unshift.php
     */
    public function unshift(mixed $value): void {}

    /**
     * Check whether the doubly linked list contains more nodes
     * @return bool Returns `true` if the doubly linked list contains any more nodes, `false`
     *     otherwise.
     * @link https://www.php.net/manual/en/spldoublylinkedlist.valid.php
     */
    public function valid(): bool {}
}

/**
 * The SplFileInfo class offers a high-level object-oriented interface to information for an
 *     individual file.
 * @link https://www.php.net/manual/en/class.splfileinfo.php
 */
class SplFileInfo
{
    /**
     * Construct a new SplFileInfo object
     * @param string $filename Path to the file.
     * @link https://www.php.net/manual/en/splfileinfo.construct.php
     */
    public function __construct(string $filename) {}

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Returns the path to the file as a string
     * @return string Returns the path to the file.
     * @link https://www.php.net/manual/en/splfileinfo.tostring.php
     */
    public function __toString(): string {}

    /**
     * **Deprecated since 8.2.**
     */
    public function _bad_state_ex(): void {}

    /**
     * Gets last access time of the file
     * @return int|false Returns the time the file was last accessed on success, or `false` on
     *     failure.
     * @link https://www.php.net/manual/en/splfileinfo.getatime.php
     */
    public function getATime(): int|false {}

    /**
     * Gets the base name of the file
     * @param string $suffix Optional suffix to omit from the base name returned.
     * @return string Returns the base name without path information.
     * @link https://www.php.net/manual/en/splfileinfo.getbasename.php
     */
    public function getBasename(string $suffix = ''): string {}

    /**
     * Gets the inode change time
     * @return int|false The last change time, in a Unix timestamp on success, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getctime.php
     */
    public function getCTime(): int|false {}

    /**
     * Gets the file extension
     * @return string Returns a `string` containing the file extension, or an empty `string` if the
     *     file has no extension.
     * @link https://www.php.net/manual/en/splfileinfo.getextension.php
     */
    public function getExtension(): string {}

    /**
     * Gets an SplFileInfo object for the file
     * @param ?string $class Name of an `SplFileInfo` derived class to use.
     * @return SplFileInfo An `SplFileInfo` object created for the file.
     * @link https://www.php.net/manual/en/splfileinfo.getfileinfo.php
     */
    public function getFileInfo(?string $class = NULL): SplFileInfo {}

    /**
     * Gets the filename
     * @return string The filename.
     * @link https://www.php.net/manual/en/splfileinfo.getfilename.php
     */
    public function getFilename(): string {}

    /**
     * Gets the file group
     * @return int|false The group id in numerical format on success, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getgroup.php
     */
    public function getGroup(): int|false {}

    /**
     * Gets the inode for the file
     * @return int|false Returns the inode number for the filesystem object on success, or `false` on
     *     failure.
     * @link https://www.php.net/manual/en/splfileinfo.getinode.php
     */
    public function getInode(): int|false {}

    /**
     * Gets the target of a link
     * @return string|false Returns the target of the filesystem link on success, or `false` on
     *     failure.
     * @link https://www.php.net/manual/en/splfileinfo.getlinktarget.php
     */
    public function getLinkTarget(): string|false {}

    /**
     * Gets the last modified time
     * @return int|false Returns the last modified time for the file, in a Unix timestamp on success,
     *     or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getmtime.php
     */
    public function getMTime(): int|false {}

    /**
     * Gets the owner of the file
     * @return int|false The owner id in numerical format on success, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getowner.php
     */
    public function getOwner(): int|false {}

    /**
     * Gets the path without filename
     * @return string Returns the path to the file.
     * @link https://www.php.net/manual/en/splfileinfo.getpath.php
     */
    public function getPath(): string {}

    /**
     * Gets an SplFileInfo object for the path
     * @param ?string $class Name of an `SplFileInfo` derived class to use, or itself if `null`.
     * @return ?SplFileInfo Returns an `SplFileInfo` object for the parent path of the file on
     *     success, or `null` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getpathinfo.php
     */
    public function getPathInfo(?string $class = NULL): ?SplFileInfo {}

    /**
     * Gets the path to the file
     * @return string The path to the file.
     * @link https://www.php.net/manual/en/splfileinfo.getpathname.php
     */
    public function getPathname(): string {}

    /**
     * Gets file permissions
     * @return int|false Returns the file permissions on success, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getperms.php
     */
    public function getPerms(): int|false {}

    /**
     * Gets absolute path to file
     * @return string|false Returns the path to the file, or `false` if the file does not exist.
     * @link https://www.php.net/manual/en/splfileinfo.getrealpath.php
     */
    public function getRealPath(): string|false {}

    /**
     * Gets file size
     * @return int|false The filesize in bytes on success, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.getsize.php
     */
    public function getSize(): int|false {}

    /**
     * Gets file type
     * @return string|false A `string` representing the type of the entry. May be one of `file`,
     *     `link`, `dir`, `block`, `fifo`, `char`, `socket`, or `unknown`, or `false` on failure.
     * @link https://www.php.net/manual/en/splfileinfo.gettype.php
     */
    public function getType(): string|false {}

    /**
     * Tells if the file is a directory
     * @return bool Returns `true` if a directory, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileinfo.isdir.php
     */
    public function isDir(): bool {}

    /**
     * Tells if the file is executable
     * @return bool Returns `true` if executable, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileinfo.isexecutable.php
     */
    public function isExecutable(): bool {}

    /**
     * Tells if the object references a regular file
     * @return bool Returns `true` if the file exists and is a regular file (not a link), `false`
     *     otherwise.
     * @link https://www.php.net/manual/en/splfileinfo.isfile.php
     */
    public function isFile(): bool {}

    /**
     * Tells if the file is a link
     * @return bool Returns `true` if the file is a link, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileinfo.islink.php
     */
    public function isLink(): bool {}

    /**
     * Tells if file is readable
     * @return bool Returns `true` if readable, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileinfo.isreadable.php
     */
    public function isReadable(): bool {}

    /**
     * Tells if the entry is writable
     * @return bool Returns `true` if writable, `false` otherwise;
     * @link https://www.php.net/manual/en/splfileinfo.iswritable.php
     */
    public function isWritable(): bool {}

    /**
     * Gets an SplFileObject object for the file
     * @param string $mode The mode for opening the file. See the `fopen` documentation for
     *     descriptions of possible modes. The default is read only.
     * @return SplFileObject The opened file as an `SplFileObject` `object`.
     * @link https://www.php.net/manual/en/splfileinfo.openfile.php
     */
    public function openFile(string $mode = 'r', bool $useIncludePath = false, $context = NULL): SplFileObject {}

    /**
     * Sets the class used with `SplFileInfo::openFile`
     * @param string $class The class name to use when `SplFileInfo::openFile` is called.
     * @link https://www.php.net/manual/en/splfileinfo.setfileclass.php
     */
    public function setFileClass(string $class = 'SplFileObject'): void {}

    /**
     * Sets the class used with `SplFileInfo::getFileInfo` and `SplFileInfo::getPathInfo`
     * @param string $class The class name to use when `SplFileInfo::getFileInfo` and
     *     `SplFileInfo::getPathInfo` are called.
     * @link https://www.php.net/manual/en/splfileinfo.setinfoclass.php
     */
    public function setInfoClass(string $class = 'SplFileInfo'): void {}
}

/**
 * The SplFileObject class offers an object-oriented interface for a file.
 * @link https://www.php.net/manual/en/class.splfileobject.php
 */
class SplFileObject extends SplFileInfo
{
    /**
     * Drop newlines at the end of a line.
     * @var int
     */
    public const DROP_NEW_LINE = UNKNOWN;

    /**
     * Read on rewind/next.
     * @var int
     */
    public const READ_AHEAD = UNKNOWN;

    /**
     * Read lines as CSV rows.
     * @var int
     */
    public const READ_CSV = UNKNOWN;

    /**
     * Skips empty lines in the file. This requires the `READ_AHEAD` flag be
     * enabled, to work as expected.
     * @var int
     */
    public const SKIP_EMPTY = UNKNOWN;

    /**
     * Construct a new file object
     * @param string $filename The file to read.
     * @param string $mode The mode in which to open the file. See `fopen` for a list of allowed
     *     modes.
     * @param bool $useIncludePath Whether to search in the include_path for `filename`.
     * @param mixed $context A valid context resource created with `stream_context_create`.
     * @link https://www.php.net/manual/en/splfileobject.construct.php
     */
    public function __construct(string $filename, string $mode = 'r', bool $useIncludePath = false, $context = NULL) {}

    /**
     * Returns the current line as a string
     * @return string Returns the current line as a string.
     * @link https://www.php.net/manual/en/splfileobject.tostring.php
     */
    public function __toString(): string {}

    /**
     * Retrieve current line of file
     * @return array|string|false Retrieves the current line of the file. If the
     *     `SplFileObject::READ_CSV` flag is set, this method returns an array containing the current line
     *     parsed as CSV data. If the end of the file is reached, `false` is returned.
     * @link https://www.php.net/manual/en/splfileobject.current.php
     */
    public function current(): array|string|false {}

    /**
     * Reached end of file
     * @return bool Returns `true` if file is at EOF, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileobject.eof.php
     */
    public function eof(): bool {}

    /**
     * Flushes the output to the file
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/splfileobject.fflush.php
     */
    public function fflush(): bool {}

    /**
     * Gets character from file
     * @return string|false Returns a string containing a single character read from the file or
     *     `false` on EOF.
     * @link https://www.php.net/manual/en/splfileobject.fgetc.php
     */
    public function fgetc(): string|false {}

    /**
     * Gets line from file and parse as CSV fields
     * @param string $separator The field delimiter (one single-byte character only). By default `,`
     *     or the value set by a prior call to `SplFileObject::setCsvControl`.
     * @param string $enclosure The field enclosure character (one single-byte character only). By
     *     default `"` or the value set by a prior call to `SplFileObject::setCsvControl`.
     * @param string $escape The escape character (at most one single-byte character). By default `\`
     *     or the value set by a prior call to `SplFileObject::setCsvControl`. An empty string (`""`)
     *     disables the proprietary escape mechanism.
     * @return array|false Returns an indexed array containing the fields read, or `false` on error.
     * @link https://www.php.net/manual/en/splfileobject.fgetcsv.php
     */
    public function fgetcsv(string $separator = ',', string $enclosure = '"', string $escape = '\\'): array|false {}

    /**
     * Gets line from file
     * @return string Returns a string containing the next line from the file.
     * @link https://www.php.net/manual/en/splfileobject.fgets.php
     */
    public function fgets(): string {}

    /**
     * Portable file locking
     * @param int $operation `operation` is one of the following: `LOCK_SH` to acquire a shared lock
     *     (reader). `LOCK_EX` to acquire an exclusive lock (writer). `LOCK_UN` to release a lock (shared
     *     or exclusive).
     * @param mixed $wouldBlock Set to `true` if the lock would block (EWOULDBLOCK errno condition).
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/splfileobject.flock.php
     */
    public function flock(int $operation, &$wouldBlock = NULL): bool {}

    /**
     * Output all remaining data on a file pointer
     * @return int Returns the number of characters read from `handle` and passed through to the
     *     output.
     * @link https://www.php.net/manual/en/splfileobject.fpassthru.php
     */
    public function fpassthru(): int {}

    /**
     * Write a field array as a CSV line
     * @param array $fields An array of values.
     * @param string $eol The optional `eol` parameter sets a custom End of Line sequence.
     * @return int|false Returns the length of the written stringReturns false on failure..
     * @link https://www.php.net/manual/en/splfileobject.fputcsv.php
     */
    public function fputcsv(array $fields, string $separator = ',', string $enclosure = '"', string $escape = '\\', string $eol = '
    '): int|false {}

    /**
     * Read from file
     * @param int $length The number of bytes to read.
     * @return string|false Returns the string read from the file Returns false on failure..
     * @link https://www.php.net/manual/en/splfileobject.fread.php
     */
    public function fread(int $length): string|false {}

    /**
     * Parses input from file according to a format
     * @param mixed $vars The optional assigned values.
     * @return array|int|null If only one parameter is passed to this method, the values parsed will
     *     be returned as an `array`. Otherwise, if optional parameters are passed, the method will return
     *     the number of assigned values. The optional parameters must be passed by reference.
     * @link https://www.php.net/manual/en/splfileobject.fscanf.php
     */
    public function fscanf(string $format, mixed &...$vars): array|int|null {}

    /**
     * Seek to a position
     * @param int $offset The offset. A negative value can be used to move backwards through the file
     *     which is useful when SEEK_END is used as the `whence` value.
     * @param int $whence `whence` values are: `SEEK_SET` - Set position equal to `offset` bytes.
     *     `SEEK_CUR` - Set position to current location plus `offset`. `SEEK_END` - Set position to
     *     end-of-file plus `offset`.
     * @return int Returns 0 if the seek was successful, -1 otherwise. Note that seeking past EOF is
     *     not considered an error.
     * @link https://www.php.net/manual/en/splfileobject.fseek.php
     */
    public function fseek(int $offset, int $whence = SEEK_SET): int {}

    /**
     * Gets information about the file
     * @return array Returns an array with the statistics of the file; the format of the array is
     *     described in detail on the `stat` manual page.
     * @link https://www.php.net/manual/en/splfileobject.fstat.php
     */
    public function fstat(): array {}

    /**
     * Return current file position
     * @return int|false Returns the position of the file pointer as an integer, or `false` on error.
     * @link https://www.php.net/manual/en/splfileobject.ftell.php
     */
    public function ftell(): int|false {}

    /**
     * Truncates the file to a given length
     * @param int $size The size to truncate to.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/splfileobject.ftruncate.php
     */
    public function ftruncate(int $size): bool {}

    /**
     * Write to file
     * @param string $data The string to be written to the file.
     * @param ?int $length If the `length` argument is `int`, writing will stop after `length` bytes
     *     have been written or the end of `data` is reached, whichever comes first.
     * @return int|false Returns the number of bytes written, or `false` on error.
     * @link https://www.php.net/manual/en/splfileobject.fwrite.php
     */
    public function fwrite(string $data, ?int $length = NULL): int|false {}

    /**
     * No purpose
     * @return null Returns `null`.
     * @link https://www.php.net/manual/en/splfileobject.getchildren.php
     */
    public function getChildren(): null {}

    /**
     * Get the delimiter, enclosure and escape character for CSV
     * @return array Returns an indexed array containing the delimiter, enclosure and escape
     *     character.
     * @link https://www.php.net/manual/en/splfileobject.getcsvcontrol.php
     */
    public function getCsvControl(): array {}

    /**
     * `SplFileObject::fgets`
     * @link https://www.php.net/manual/en/splfileobject.getcurrentline.php
     */
    public function getCurrentLine(): string {}

    /**
     * Gets flags for the SplFileObject
     * @return int Returns an `int` representing the flags.
     * @link https://www.php.net/manual/en/splfileobject.getflags.php
     */
    public function getFlags(): int {}

    /**
     * Get maximum line length
     * @return int Returns the maximum line length if one has been set with
     *     `SplFileObject::setMaxLineLen`, default is `0`.
     * @link https://www.php.net/manual/en/splfileobject.getmaxlinelen.php
     */
    public function getMaxLineLen(): int {}

    /**
     * SplFileObject does not have children
     * @return false Returns `false`
     * @link https://www.php.net/manual/en/splfileobject.haschildren.php
     */
    public function hasChildren(): false {}

    /**
     * Get line number
     * @return int Returns the current line number.
     * @link https://www.php.net/manual/en/splfileobject.key.php
     */
    public function key(): int {}

    /**
     * Read next line
     * @link https://www.php.net/manual/en/splfileobject.next.php
     */
    public function next(): void {}

    /**
     * Rewind the file to the first line
     * @link https://www.php.net/manual/en/splfileobject.rewind.php
     */
    public function rewind(): void {}

    /**
     * Seek to specified line
     * @param int $line The zero-based line number to seek to.
     * @link https://www.php.net/manual/en/splfileobject.seek.php
     */
    public function seek(int $line): void {}

    /**
     * Set the delimiter, enclosure and escape character for CSV
     * @link https://www.php.net/manual/en/splfileobject.setcsvcontrol.php
     */
    public function setCsvControl(string $separator = ',', string $enclosure = '"', string $escape = '\\'): void {}

    /**
     * Sets flags for the SplFileObject
     * @param int $flags Bit mask of the flags to set. See SplFileObject constants for the available
     *     flags.
     * @link https://www.php.net/manual/en/splfileobject.setflags.php
     */
    public function setFlags(int $flags): void {}

    /**
     * Set maximum line length
     * @param int $maxLength The maximum length of a line.
     * @link https://www.php.net/manual/en/splfileobject.setmaxlinelen.php
     */
    public function setMaxLineLen(int $maxLength): void {}

    /**
     * Not at EOF
     * @return bool Returns `true` if not reached EOF, `false` otherwise.
     * @link https://www.php.net/manual/en/splfileobject.valid.php
     */
    public function valid(): bool {}
}

/**
 * The SplFixedArray class provides the main functionalities of array. The main difference between
 *     a SplFixedArray and a normal PHP array is that the SplFixedArray must be resized manually and
 *     allows only integers within the range as indexes. The advantage is that it uses less memory
 *     than a standard `array`.
 * @link https://www.php.net/manual/en/class.splfixedarray.php
 */
class SplFixedArray
{
    /**
     * Constructs a new fixed array
     * @param int $size The size of the fixed array. This expects a number between `0` and
     *     `PHP_INT_MAX`.
     * @link https://www.php.net/manual/en/splfixedarray.construct.php
     */
    public function __construct(int $size = 0) {}

    /**
     * Serializes the SplFixedArray object
     * @link https://www.php.net/manual/en/splfixedarray.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into an SplFixedArray object
     * @param array $data The value being deserialized.
     * @link https://www.php.net/manual/en/splfixedarray.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.4.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * Reinitialises the array after being unserialised
     * @link https://www.php.net/manual/en/splfixedarray.wakeup.php
     */
    public function __wakeup(): void {}

    /**
     * Returns the size of the array
     * @return int Returns the size of the array.
     * @link https://www.php.net/manual/en/splfixedarray.count.php
     */
    public function count(): int {}

    /**
     * Import a PHP array in a `SplFixedArray` instance
     * @param array $array The array to import.
     * @param bool $preserveKeys Try to save the numeric indexes used in the original array.
     * @return SplFixedArray Returns an instance of `SplFixedArray` containing the array content.
     * @link https://www.php.net/manual/en/splfixedarray.fromarray.php
     */
    public static function fromArray(array $array, bool $preserveKeys = true): SplFixedArray {}

    /**
     * Retrieve the iterator to go through the array
     * @return Iterator An instance of an object implementing `Iterator` to go through the array.
     * @link https://www.php.net/manual/en/splfixedarray.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Gets the size of the array
     * @return int Returns the size of the array, as an `int`.
     * @link https://www.php.net/manual/en/splfixedarray.getsize.php
     */
    public function getSize(): int {}

    /**
     * Returns a representation that can be converted to JSON
     * @return array Returns array data which can be serialized by `json_encode`, which is a value of
     *     any type other than a `resource`.
     * @link https://www.php.net/manual/en/splfixedarray.jsonserialize.php
     */
    public function jsonSerialize(): array {}

    /**
     * Returns whether the requested index exists
     * @param mixed $index The index being checked.
     * @return bool `true` if the requested `index` exists, otherwise `false`
     * @link https://www.php.net/manual/en/splfixedarray.offsetexists.php
     */
    public function offsetExists($index): bool {}

    /**
     * Returns the value at the specified index
     * @param mixed $index The index with the value.
     * @return mixed The value at the specified `index`.
     * @link https://www.php.net/manual/en/splfixedarray.offsetget.php
     */
    public function offsetGet($index): mixed {}

    /**
     * Sets a new value at a specified index
     * @param mixed $index The index being set.
     * @param mixed $value The new value for the `index`.
     * @link https://www.php.net/manual/en/splfixedarray.offsetset.php
     */
    public function offsetSet($index, mixed $value): void {}

    /**
     * Unsets the value at the specified $index
     * @param mixed $index The index being unset.
     * @link https://www.php.net/manual/en/splfixedarray.offsetunset.php
     */
    public function offsetUnset($index): void {}

    /**
     * Change the size of an array
     * @param int $size The new array size. This should be a value between `0` and `PHP_INT_MAX`.
     * @link https://www.php.net/manual/en/splfixedarray.setsize.php
     */
    public function setSize(int $size): true {}

    /**
     * Returns a PHP array from the fixed array
     * @return array Returns a PHP `array`, similar to the fixed array.
     * @link https://www.php.net/manual/en/splfixedarray.toarray.php
     */
    public function toArray(): array {}
}

/**
 * The SplHeap class provides the main functionalities of a Heap.
 * @link https://www.php.net/manual/en/class.splheap.php
 */
class SplHeap
{
    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Counts the number of elements in the heap
     * @return int Returns the number of elements in the heap.
     * @link https://www.php.net/manual/en/splheap.count.php
     */
    public function count(): int {}

    /**
     * Return current node pointed by the iterator
     * @return mixed The current node value.
     * @link https://www.php.net/manual/en/splheap.current.php
     */
    public function current(): mixed {}

    /**
     * Extracts a node from top of the heap and sift up
     * @return mixed The value of the extracted node.
     * @link https://www.php.net/manual/en/splheap.extract.php
     */
    public function extract(): mixed {}

    /**
     * Inserts an element in the heap by sifting it up
     * @param mixed $value The value to insert.
     * @link https://www.php.net/manual/en/splheap.insert.php
     */
    public function insert(mixed $value): true {}

    /**
     * Tells if the heap is in a corrupted state
     * @return bool Returns `true` if the heap is corrupted, `false` otherwise.
     * @link https://www.php.net/manual/en/splheap.iscorrupted.php
     */
    public function isCorrupted(): bool {}

    /**
     * Checks whether the heap is empty
     * @return bool Returns whether the heap is empty.
     * @link https://www.php.net/manual/en/splheap.isempty.php
     */
    public function isEmpty(): bool {}

    /**
     * Return current node index
     * @return int The current node index.
     * @link https://www.php.net/manual/en/splheap.key.php
     */
    public function key(): int {}

    /**
     * Move to the next node
     * @link https://www.php.net/manual/en/splheap.next.php
     */
    public function next(): void {}

    /**
     * Recover from the corrupted state and allow further actions on the heap
     * @link https://www.php.net/manual/en/splheap.recoverfromcorruption.php
     */
    public function recoverFromCorruption(): true {}

    /**
     * Rewind iterator back to the start (no-op)
     * @link https://www.php.net/manual/en/splheap.rewind.php
     */
    public function rewind(): void {}

    /**
     * Peeks at the node from the top of the heap
     * @return mixed The value of the node on the top.
     * @link https://www.php.net/manual/en/splheap.top.php
     */
    public function top(): mixed {}

    /**
     * Check whether the heap contains more nodes
     * @return bool Returns `true` if the heap contains any more nodes, `false` otherwise.
     * @link https://www.php.net/manual/en/splheap.valid.php
     */
    public function valid(): bool {}
}

/**
 * The SplMaxHeap class provides the main functionalities of a heap, keeping the maximum on the
 *     top.
 * @link https://www.php.net/manual/en/class.splmaxheap.php
 */
class SplMaxHeap extends SplHeap {}

/**
 * The SplMinHeap class provides the main functionalities of a heap, keeping the minimum on the
 *     top.
 * @link https://www.php.net/manual/en/class.splminheap.php
 */
class SplMinHeap extends SplHeap {}

/**
 * The SplObjectStorage class provides a map from objects to data or, by ignoring data, an object
 *     set. This dual purpose can be useful in many cases involving the need to uniquely identify
 *     objects.
 * @link https://www.php.net/manual/en/class.splobjectstorage.php
 */
class SplObjectStorage
{
    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Adds all objects from another storage
     * @param SplObjectStorage $storage The storage you want to import.
     * @return int The number of objects in the storage.
     * @link https://www.php.net/manual/en/splobjectstorage.addall.php
     */
    public function addAll(SplObjectStorage $storage): int {}

    /**
     * **Deprecated since 8.5.** use method SplObjectStorage::offsetSet() instead
     * Adds an object in the storage
     * @param object $object The `object` to add.
     * @param mixed $info The data to associate with the `object`.
     * @link https://www.php.net/manual/en/splobjectstorage.attach.php
     */
    public function attach(object $object, mixed $info = NULL): void {}

    /**
     * **Deprecated since 8.5.** use method SplObjectStorage::offsetExists() instead
     * Checks if the storage contains a specific object
     * @param object $object The `object` to look for.
     * @return bool Returns `true` if the `object` is in the storage, `false` otherwise.
     * @link https://www.php.net/manual/en/splobjectstorage.contains.php
     */
    public function contains(object $object): bool {}

    /**
     * Returns the number of objects in the storage
     * @param int $mode If the optional `mode` parameter is set to `COUNT_RECURSIVE` (or 1),
     *     `SplObjectStorage::count` will recursively count the storage.
     * @return int The number of objects in the storage.
     * @link https://www.php.net/manual/en/splobjectstorage.count.php
     */
    public function count(int $mode = COUNT_NORMAL): int {}

    /**
     * Returns the current storage entry
     * @return object The `object` at the current iterator position.
     * @link https://www.php.net/manual/en/splobjectstorage.current.php
     */
    public function current(): object {}

    /**
     * **Deprecated since 8.5.** use method SplObjectStorage::offsetUnset() instead
     * Removes an `object` from the storage
     * @param object $object The `object` to remove.
     * @link https://www.php.net/manual/en/splobjectstorage.detach.php
     */
    public function detach(object $object): void {}

    /**
     * Calculate a unique identifier for the contained objects
     * @param object $object The object whose identifier is to be calculated.
     * @return string A `string` with the calculated identifier.
     * @link https://www.php.net/manual/en/splobjectstorage.gethash.php
     */
    public function getHash(object $object): string {}

    /**
     * Returns the data associated with the current iterator entry
     * @return mixed The data associated with the current iterator position.
     * @link https://www.php.net/manual/en/splobjectstorage.getinfo.php
     */
    public function getInfo(): mixed {}

    /**
     * Returns the index at which the iterator currently is
     * @return int The index corresponding to the position of the iterator.
     * @link https://www.php.net/manual/en/splobjectstorage.key.php
     */
    public function key(): int {}

    /**
     * Move to the next entry
     * @link https://www.php.net/manual/en/splobjectstorage.next.php
     */
    public function next(): void {}

    /**
     * Checks whether an object exists in the storage
     * @param mixed $object The `object` to look for.
     * @return bool Returns `true` if the `object` exists in the storage, and `false` otherwise.
     * @link https://www.php.net/manual/en/splobjectstorage.offsetexists.php
     */
    public function offsetExists($object): bool {}

    /**
     * Returns the data associated with an `object`
     * @param mixed $object The `object` to look for.
     * @return mixed The data previously associated with the `object` in the storage.
     * @link https://www.php.net/manual/en/splobjectstorage.offsetget.php
     */
    public function offsetGet($object): mixed {}

    /**
     * Associates data to an object in the storage
     * @param mixed $object The `object` to associate data with.
     * @param mixed $info The data to associate with the `object`.
     * @link https://www.php.net/manual/en/splobjectstorage.offsetset.php
     */
    public function offsetSet($object, mixed $info = NULL): void {}

    /**
     * Removes an object from the storage
     * @param mixed $object The `object` to remove.
     * @link https://www.php.net/manual/en/splobjectstorage.offsetunset.php
     */
    public function offsetUnset($object): void {}

    /**
     * Removes objects contained in another storage from the current storage
     * @param SplObjectStorage $storage The storage containing the elements to remove.
     * @return int Returns the number of remaining objects.
     * @link https://www.php.net/manual/en/splobjectstorage.removeall.php
     */
    public function removeAll(SplObjectStorage $storage): int {}

    /**
     * Removes all objects except for those contained in another storage from the current storage
     * @param SplObjectStorage $storage The storage containing the elements to retain in the current
     *     storage.
     * @return int Returns the number of remaining objects.
     * @link https://www.php.net/manual/en/splobjectstorage.removeallexcept.php
     */
    public function removeAllExcept(SplObjectStorage $storage): int {}

    /**
     * Rewind the iterator to the first storage element
     * @link https://www.php.net/manual/en/splobjectstorage.rewind.php
     */
    public function rewind(): void {}

    /**
     * Seeks iterator to a position
     * @param int $offset The position to seek to.
     * @link https://www.php.net/manual/en/splobjectstorage.seek.php
     */
    public function seek(int $offset): void {}

    /**
     * Serializes the storage
     * @return string A string representing the storage.
     * @link https://www.php.net/manual/en/splobjectstorage.serialize.php
     */
    public function serialize(): string {}

    /**
     * Sets the data associated with the current iterator entry
     * @param mixed $info The data to associate with the current iterator entry.
     * @link https://www.php.net/manual/en/splobjectstorage.setinfo.php
     */
    public function setInfo(mixed $info): void {}

    /**
     * Unserializes a storage from its string representation
     * @param string $data The serialized representation of a storage.
     * @link https://www.php.net/manual/en/splobjectstorage.unserialize.php
     */
    public function unserialize(string $data): void {}

    /**
     * Returns if the current iterator entry is valid
     * @return bool Returns `true` if the iterator entry is valid, `false` otherwise.
     * @link https://www.php.net/manual/en/splobjectstorage.valid.php
     */
    public function valid(): bool {}
}

/**
 * The `SplObserver` interface is used alongside `SplSubject` to implement the Observer Design
 *     Pattern.
 * @link https://www.php.net/manual/en/class.splobserver.php
 */
interface SplObserver
{
    /**
     * Receive update from subject
     * @param SplSubject $subject The `SplSubject` notifying the observer of an update.
     * @link https://www.php.net/manual/en/splobserver.update.php
     */
    public function update(SplSubject $subject): void;
}

/**
 * The SplPriorityQueue class provides the main functionalities of a prioritized queue,
 *     implemented using a max heap.
 * @link https://www.php.net/manual/en/class.splpriorityqueue.php
 */
class SplPriorityQueue
{
    /**
     * Configure `SplPriorityQueue::setExtractFlags()` to return both the item and its
     * priority.
     * @var int
     */
    public const EXTR_BOTH = UNKNOWN;

    /**
     * Configure `SplPriorityQueue::setExtractFlags()` to return only the item.
     * @var int
     */
    public const EXTR_DATA = UNKNOWN;

    /**
     * Configure `SplPriorityQueue::setExtractFlags()` to return only the priority.
     * @var int
     */
    public const EXTR_PRIORITY = UNKNOWN;

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): array {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * Compare priorities in order to place elements correctly in the heap while sifting up
     * @param mixed $priority1 The priority of the first node being compared.
     * @param mixed $priority2 The priority of the second node being compared.
     * @return int Result of the comparison, positive integer if `priority1` is greater than
     *     `priority2`, 0 if they are equal, negative integer otherwise.
     * @link https://www.php.net/manual/en/splpriorityqueue.compare.php
     */
    public function compare(mixed $priority1, mixed $priority2): int {}

    /**
     * Counts the number of elements in the queue
     * @return int Returns the number of elements in the queue.
     * @link https://www.php.net/manual/en/splpriorityqueue.count.php
     */
    public function count(): int {}

    /**
     * Return current node pointed by the iterator
     * @return mixed The value or priority (or both) of the current node, depending on the extract
     *     flag.
     * @link https://www.php.net/manual/en/splpriorityqueue.current.php
     */
    public function current(): mixed {}

    /**
     * Extracts a node from top of the heap and sift up
     * @return mixed The value or priority (or both) of the extracted node, depending on the extract
     *     flag.
     * @link https://www.php.net/manual/en/splpriorityqueue.extract.php
     */
    public function extract(): mixed {}

    /**
     * Get the flags of extraction
     * @return int Returns the flags of extraction, which is one of the following:
     * @link https://www.php.net/manual/en/splpriorityqueue.getextractflags.php
     */
    public function getExtractFlags(): int {}

    /**
     * Inserts an element in the queue by sifting it up
     * @param mixed $value The value to insert.
     * @param mixed $priority The associated priority.
     * @link https://www.php.net/manual/en/splpriorityqueue.insert.php
     */
    public function insert(mixed $value, mixed $priority): true {}

    /**
     * Tells if the priority queue is in a corrupted state
     * @return bool Returns `true` if the priority queue is corrupted, `false` otherwise.
     * @link https://www.php.net/manual/en/splpriorityqueue.iscorrupted.php
     */
    public function isCorrupted(): bool {}

    /**
     * Checks whether the queue is empty
     * @return bool Returns whether the queue is empty.
     * @link https://www.php.net/manual/en/splpriorityqueue.isempty.php
     */
    public function isEmpty(): bool {}

    /**
     * Return current node index
     * @return int The current node index.
     * @link https://www.php.net/manual/en/splpriorityqueue.key.php
     */
    public function key(): int {}

    /**
     * Move to the next node
     * @link https://www.php.net/manual/en/splpriorityqueue.next.php
     */
    public function next(): void {}

    /**
     * Recover from the corrupted state and allow further actions on the queue
     * @link https://www.php.net/manual/en/splpriorityqueue.recoverfromcorruption.php
     */
    public function recoverFromCorruption(): true {}

    /**
     * Rewind iterator back to the start (no-op)
     * @link https://www.php.net/manual/en/splpriorityqueue.rewind.php
     */
    public function rewind(): void {}

    /**
     * Sets the mode of extraction
     * @param int $flags Defines what is extracted by `SplPriorityQueue::current`,
     *     `SplPriorityQueue::top` and `SplPriorityQueue::extract`.
     * @return int Returns the flags of extraction.
     * @link https://www.php.net/manual/en/splpriorityqueue.setextractflags.php
     */
    public function setExtractFlags(int $flags): int {}

    /**
     * Peeks at the node from the top of the queue
     * @return mixed The value or priority (or both) of the top node, depending on the extract flag.
     * @link https://www.php.net/manual/en/splpriorityqueue.top.php
     */
    public function top(): mixed {}

    /**
     * Check whether the queue contains more nodes
     * @return bool Returns `true` if the queue contains any more nodes, `false` otherwise.
     * @link https://www.php.net/manual/en/splpriorityqueue.valid.php
     */
    public function valid(): bool {}
}

/**
 * The SplQueue class provides the main functionalities of a queue implemented using a doubly
 *     linked list by setting the iterator mode to `SplDoublyLinkedList::IT_MODE_FIFO`.
 * @link https://www.php.net/manual/en/class.splqueue.php
 */
class SplQueue extends SplDoublyLinkedList
{
    /**
     * Dequeues a node from the queue
     * @return mixed The value of the dequeued node.
     * @link https://www.php.net/manual/en/splqueue.dequeue.php
     */
    public function dequeue(): mixed {}

    /**
     * Adds an element to the queue
     * @param mixed $value The value to enqueue.
     * @link https://www.php.net/manual/en/splqueue.enqueue.php
     */
    public function enqueue(mixed $value): void {}
}

/**
 * The SplStack class provides the main functionalities of a stack implemented using a doubly
 *     linked list by setting the iterator mode to `SplDoublyLinkedList::IT_MODE_LIFO`.
 * @link https://www.php.net/manual/en/class.splstack.php
 */
class SplStack extends SplDoublyLinkedList {}

/**
 * The `SplSubject` interface is used alongside `SplObserver` to implement the Observer Design
 *     Pattern.
 * @link https://www.php.net/manual/en/class.splsubject.php
 */
interface SplSubject
{
    /**
     * Attach an SplObserver
     * @param SplObserver $observer The `SplObserver` to attach.
     * @link https://www.php.net/manual/en/splsubject.attach.php
     */
    public function attach(SplObserver $observer): void;

    /**
     * Detach an observer
     * @param SplObserver $observer The `SplObserver` to detach.
     * @link https://www.php.net/manual/en/splsubject.detach.php
     */
    public function detach(SplObserver $observer): void;

    /**
     * Notify an observer
     * @link https://www.php.net/manual/en/splsubject.notify.php
     */
    public function notify(): void;
}

/**
 * The SplTempFileObject class offers an object-oriented interface for a temporary file.
 * @link https://www.php.net/manual/en/class.spltempfileobject.php
 */
class SplTempFileObject extends SplFileObject
{
    /**
     * Construct a new temporary file object
     * @param int $maxMemory The maximum amount of memory (in bytes, default is 2 MB) for the
     *     temporary file to use. If the temporary file exceeds this size, it will be moved to a file in
     *     the system's temp directory.
     * @link https://www.php.net/manual/en/spltempfileobject.construct.php
     */
    public function __construct(int $maxMemory = 2097152) {}
}

/**
 * Exception thrown when performing an invalid operation on an empty container, such as removing
 *     an element.
 * @link https://www.php.net/manual/en/class.underflowexception.php
 */
class UnderflowException extends RuntimeException {}

/**
 * Exception thrown if a value does not match with a set of values. Typically this happens when a
 *     function calls another function and expects the return value to be of a certain type or value
 *     not including arithmetic or buffer related errors.
 * @link https://www.php.net/manual/en/class.unexpectedvalueexception.php
 */
class UnexpectedValueException extends RuntimeException {}

/**
 * Return the interfaces which are implemented by the given class or interface
 * @param mixed $object_or_class An object (class instance) or a string (class or interface name).
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return array|false An array on success, or `false` when the given class doesn't exist.
 * @link https://www.php.net/manual/en/function.class-implements.php
 */
function class_implements($object_or_class, bool $autoload = true): array|false {}

/**
 * Return the parent classes of the given class
 * @param mixed $object_or_class An object (class instance) or a string (class name).
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return array|false An array on success, or `false` when the given class doesn't exist.
 * @link https://www.php.net/manual/en/function.class-parents.php
 */
function class_parents($object_or_class, bool $autoload = true): array|false {}

/**
 * Return the traits used by the given class
 * @param mixed $object_or_class An object (class instance) or a string (class name).
 * @param bool $autoload Whether to autoload if not already loaded.
 * @return array|false An array on success, or `false` when the given class doesn't exist.
 * @link https://www.php.net/manual/en/function.class-uses.php
 */
function class_uses($object_or_class, bool $autoload = true): array|false {}

/**
 * Call a function for every element in an iterator
 * @param Traversable $iterator The iterator object to iterate over.
 * @param callable $callback The callback function to call on every element. This function only
 *     receives the given `args`, so it is nullary by default. If `count($args) === 3`, for instance,
 *     the callback function is ternary. The function must return `true` in order to continue
 *     iterating over the `iterator`.
 * @param ?array $args An `array` of arguments; each element of `args` is passed to the callback
 *     `callback` as separate argument.
 * @return int Returns the iteration count.
 * @link https://www.php.net/manual/en/function.iterator-apply.php
 */
function iterator_apply(Traversable $iterator, callable $callback, ?array $args = NULL): int {}

/**
 * Count the elements in an iterator
 * @param Traversable|array $iterator The iterator being counted.
 * @return int The number of elements in `iterator`.
 * @link https://www.php.net/manual/en/function.iterator-count.php
 */
function iterator_count(Traversable|array $iterator): int {}

/**
 * Copy the iterator into an array
 * @param Traversable|array $iterator The iterator being copied.
 * @param bool $preserve_keys Whether to use the iterator element keys as index.
 * @return array An `array` containing the elements of the `iterator`.
 * @link https://www.php.net/manual/en/function.iterator-to-array.php
 */
function iterator_to_array(Traversable|array $iterator, bool $preserve_keys = true): array {}

/**
 * Default implementation for autoloading
 * @param string $class The name of the class being instantiated. When calling the function, the
 *     name of the class with the namespace is passed to the parameter. The `class` will not contain
 *     the leading backslash of a fully-qualified identifier.
 * @param ?string $file_extensions By default it checks all include_paths to contain filenames
 *     built up by the lowercase class name appended by the filename extensions `.inc` and `.php`.
 * @link https://www.php.net/manual/en/function.spl-autoload.php
 */
function spl_autoload(string $class, ?string $file_extensions = NULL): void {}

/**
 * Try all registered autoloaders to load the requested class
 * @param string $class The class name being searched.
 * @link https://www.php.net/manual/en/function.spl-autoload-call.php
 */
function spl_autoload_call(string $class): void {}

/**
 * Register and return default file extensions for spl_autoload
 * @param ?string $file_extensions If `null`, it simply returns the current list of extensions
 *     each separated by comma. To modify the list of file extensions, simply invoke the functions
 *     with the new list of file extensions to use in a single string with each extensions separated
 *     by comma.
 * @return string A comma delimited list of default file extensions for `spl_autoload`.
 * @link https://www.php.net/manual/en/function.spl-autoload-extensions.php
 */
function spl_autoload_extensions(?string $file_extensions = NULL): string {}

/**
 * Return all registered autoloaders
 * @return array An `array` of all registered autoloaders. If no function is registered, or the
 *     autoload queue is not activated, then the return value will be an empty array.
 * @link https://www.php.net/manual/en/function.spl-autoload-functions.php
 */
function spl_autoload_functions(): array {}

/**
 * Register given function as autoloader
 * @param ?callable $callback The autoload function being registered. If `null`, then the default
 *     implementation of `spl_autoload` will be registered.
 * @param bool $throw This parameter specifies whether `spl_autoload_register` should throw
 *     exceptions when the `callback` cannot be registered.
 * @param bool $prepend If `true`, `spl_autoload_register` will prepend the autoloader on the
 *     autoload queue instead of appending it.
 * @link https://www.php.net/manual/en/function.spl-autoload-register.php
 */
function spl_autoload_register(?callable $callback = NULL, bool $throw = true, bool $prepend = false): bool {}

/**
 * Unregister given function as autoloader
 * @param callable $callback The autoload function being unregistered.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.spl-autoload-unregister.php
 */
function spl_autoload_unregister(callable $callback): bool {}

/**
 * Return available SPL classes
 * @return array Returns an `array` containing the currently available SPL classes.
 * @link https://www.php.net/manual/en/function.spl-classes.php
 */
function spl_classes(): array {}

/**
 * Return hash id for given object
 * @param object $object Any object.
 * @return string A string that is unique for each currently existing object and is always the
 *     same for each object.
 * @link https://www.php.net/manual/en/function.spl-object-hash.php
 */
function spl_object_hash(object $object): string {}

/**
 * Return the integer object handle for given object
 * @param object $object Any object.
 * @return int An integer identifier that is unique for each currently existing object and is
 *     always the same for each object.
 * @link https://www.php.net/manual/en/function.spl-object-id.php
 */
function spl_object_id(object $object): int {}
