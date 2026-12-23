/// Operations declared on `RandomAccessCollection` by the Swift standard library.
extension RandomAccessCollection {

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// The indices that are valid for subscripting the collection, in ascending order.
  var indices: Range<Index>

  /// Returns the position immediately after the given index.
  func index(after i: Index) -> Index

  /// Returns the position immediately after the given index.
  func index(before i: Index) -> Index

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy distance: Index.Stride) -> Index

  /// Returns the distance between two indices.
  func distance(from start: Index, to end: Index) -> Index.Stride

}
