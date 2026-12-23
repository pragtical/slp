package kotlin.text

/** Extends MatchGroupCollection by introducing a way to get matched groups by name, when regex supports it. */
interface MatchNamedGroupCollection : MatchGroupCollection {
}

/** Returns a named group with the specified name. */
fun MatchNamedGroupCollection.get(name: String): MatchGroup?
