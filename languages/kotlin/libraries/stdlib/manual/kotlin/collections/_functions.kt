package kotlin.collections

/** Returns an empty new ArrayList. */
fun <T> arrayListOf(): ArrayList<T>

/** Returns a new ArrayList with the given elements. */
fun <T> arrayListOf(vararg elements: T): ArrayList<T>

/** Builds a new read-only List by populating a MutableList using the given builderAction and returning a read-only list with the same elements. */
fun <E> buildList(builderAction: MutableList<E>.() -> Unit): List<E>

/** Builds a new read-only List by populating a MutableList using the given builderAction and returning a read-only list with the same elements. */
fun <E> buildList(capacity: Int, builderAction: MutableList<E>.() -> Unit): List<E>

/** Builds a new read-only Map by populating a MutableMap using the given builderAction and returning a read-only map with the same key-value pairs. */
fun <K, V> buildMap(builderAction: MutableMap<K, V>.() -> Unit): Map<K, V>

/** Builds a new read-only Map by populating a MutableMap using the given builderAction and returning a read-only map with the same key-value pairs. */
fun <K, V> buildMap(capacity: Int, builderAction: MutableMap<K, V>.() -> Unit): Map<K, V>

/** Builds a new read-only Set by populating a MutableSet using the given builderAction and returning a read-only set with the same elements. */
fun <E> buildSet(builderAction: MutableSet<E>.() -> Unit): Set<E>

/** Builds a new read-only Set by populating a MutableSet using the given builderAction and returning a read-only set with the same elements. */
fun <E> buildSet(capacity: Int, builderAction: MutableSet<E>.() -> Unit): Set<E>

/** Returns an empty read-only list. The returned list is serializable (JVM). */
fun <T> emptyList(): List<T>

/** Returns an empty read-only map of specified type. */
fun <K, V> emptyMap(): Map<K, V>

/** Returns an empty read-only set. The returned set is serializable (JVM). */
fun <T> emptySet(): Set<T>

/** Returns an empty new HashMap. */
fun <K, V> hashMapOf(): HashMap<K, V>

/** Returns a new HashMap with the specified contents, given as a list of pairs where the first component is the key and the second is the value. */
fun <K, V> hashMapOf(vararg pairs: Pair<K, V>): HashMap<K, V>

/** Returns an empty new HashSet. */
fun <T> hashSetOf(): HashSet<T>

/** Returns a new HashSet with the given elements. */
fun <T> hashSetOf(vararg elements: T): HashSet<T>

/** Given an iterator function constructs an Iterable instance that returns values through the Iterator provided by that function. */
fun <T> Iterable(crossinline iterator: () -> Iterator<T>): Iterable<T>

/** Returns an empty new LinkedHashMap. */
fun <K, V> linkedMapOf(): LinkedHashMap<K, V>

/** Returns a new LinkedHashMap with the specified contents, given as a list of pairs where the first component is the key and the second is the value. */
fun <K, V> linkedMapOf(vararg pairs: Pair<K, V>): LinkedHashMap<K, V>

/** Returns an empty new LinkedHashSet. */
fun <T> linkedSetOf(): LinkedHashSet<T>

/** Returns a new LinkedHashSet with the given elements. Elements of the set are iterated in the order they were specified. */
fun <T> linkedSetOf(vararg elements: T): LinkedHashSet<T>

/** Constructs the specialized implementation of LinkedHashMap with String keys, which stores the keys as properties of JS object without hashing them. */
fun <V> linkedStringMapOf(vararg pairs: Pair<String, V>): LinkedHashMap<String, V>

/** Creates a new instance of the specialized implementation of LinkedHashSet with the specified String elements, which elements the keys as properties of JS object without hashing them. */
fun linkedStringSetOf(vararg elements: String): LinkedHashSet<String>

/** Creates a new read-only list with the specified size, where each element is calculated by calling the specified init function. */
fun <T> List(size: Int, init: (index: Int) -> T): List<T>

/** Returns a new read-only list of given elements. The returned list is serializable (JVM). */
fun <T> listOf(vararg elements: T): List<T>

/** Returns an empty read-only list. The returned list is serializable (JVM). */
fun <T> listOf(): List<T>

/** Returns a new read-only list containing only the specified object element. */
fun <T> listOf(element: T): List<T>

/** Returns a new read-only list either of single given element, if it is not null, or empty list if the element is null. The returned list is serializable (JVM). */
fun <T : Any> listOfNotNull(element: T?): List<T>

/** Returns a new read-only list only of those given elements, that are not null. The returned list is serializable (JVM). */
fun <T : Any> listOfNotNull(vararg elements: T?): List<T>

/** Returns a new read-only map with the specified contents, given as a list of pairs where the first value is the key and the second is the value. */
fun <K, V> mapOf(vararg pairs: Pair<K, V>): Map<K, V>

/** Returns an empty read-only map. */
fun <K, V> mapOf(): Map<K, V>

/** Returns a new read-only map, mapping only the specified key to the specified value. */
fun <K, V> mapOf(pair: Pair<K, V>): Map<K, V>

/** Creates a new mutable list with the specified size, where each element is calculated by calling the specified init function. */
fun <T> MutableList(size: Int, init: (index: Int) -> T): MutableList<T>

/** Returns an empty new MutableList. */
fun <T> mutableListOf(): MutableList<T>

/** Returns a new MutableList with the given elements. */
fun <T> mutableListOf(vararg elements: T): MutableList<T>

/** Returns an empty new MutableMap. */
fun <K, V> mutableMapOf(): MutableMap<K, V>

/** Returns a new MutableMap with the specified contents, given as a list of pairs where the first component is the key and the second is the value. */
fun <K, V> mutableMapOf(vararg pairs: Pair<K, V>): MutableMap<K, V>

/** Returns an empty new MutableSet. */
fun <T> mutableSetOf(): MutableSet<T>

/** Returns a new MutableSet with the given elements. Elements of the set are iterated in the order they were specified. */
fun <T> mutableSetOf(vararg elements: T): MutableSet<T>

/** Returns a new read-only set with the given elements. Elements of the set are iterated in the order they were specified. The returned set is serializable (JVM). */
fun <T> setOf(vararg elements: T): Set<T>

/** Returns an empty read-only set. The returned set is serializable (JVM). */
fun <T> setOf(): Set<T>

/** Returns a new read-only set containing only the specified object element. */
fun <T> setOf(element: T): Set<T>

/** Returns a new read-only set either with single given element, if it is not null, or empty set if the element is null. The returned set is serializable (JVM). */
fun <T : Any> setOfNotNull(element: T?): Set<T>

/** Returns a new read-only set only with those given elements, that are not null. Elements of the set are iterated in the order they were specified. The returned set is serializable (JVM). */
fun <T : Any> setOfNotNull(vararg elements: T?): Set<T>

/** Returns a new SortedMap with the specified contents, given as a list of pairs where the first value is the key and the second is the value. */
fun <K : Comparable<K>, V> sortedMapOf(vararg pairs: Pair<K, V>): SortedMap<K, V>

/** Returns a new SortedMap with the specified contents, given as a list of pairs where the first value is the key and the second is the value. */
fun <K, V> sortedMapOf(comparator: Comparator<in K>, vararg pairs: Pair<K, V>): SortedMap<K, V>

/** Returns a new java.util.SortedSet with the given elements. */
fun <T> sortedSetOf(vararg elements: T): TreeSet<T>

/** Returns a new java.util.SortedSet with the given comparator and elements. */
fun <T> sortedSetOf(comparator: Comparator<in T>, vararg elements: T): TreeSet<T>

/** Constructs the specialized implementation of HashMap with String keys, which stores the keys as properties of JS object without hashing them. */
fun <V> stringMapOf(vararg pairs: Pair<String, V>): HashMap<String, V>

/** Creates a new instance of the specialized implementation of HashSet with the specified String elements, which elements the keys as properties of JS object without hashing them. */
fun stringSetOf(vararg elements: String): HashSet<String>
