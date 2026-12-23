package kotlin.text

/** Returns a named group with the specified name.
 * @see kotlin.text.get */
fun MatchGroupCollection.get(name: String): MatchGroup?

/** Represents a collection of captured groups in a single match of a regular expression. */
interface MatchGroupCollection : Collection<MatchGroup?> {
}

/** Returns a group with the specified index. */
fun MatchGroupCollection.get(index: Int): MatchGroup?
