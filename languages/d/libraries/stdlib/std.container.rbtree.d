import std.container.rbtree;
/// Implementation for a Red Black node for use in a Red Black Tree (see below) this implementation assumes we have a marker Node that is the parent of the root Node. This marker Node is not a valid Node, but marks the end of the collection. The root is the left child of the marker Node, so it is always last in the collection.
struct RBNode(V);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(E)(E[] elems...);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(bool allowDuplicates, E)(E[] elems...);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(alias less, E)(E[] elems...);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(alias less, bool allowDuplicates, E)(E[] elems...);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(Stuff)(Stuff range);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(bool allowDuplicates, Stuff)(Stuff range);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(alias less, Stuff)(Stuff range);

/// Convenience function for creating a `RedBlackTree!E` from a list of values.
auto redBlackTree(alias less, bool allowDuplicates, Stuff)(Stuff range);
