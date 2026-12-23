{-| A set of unique values. The values can be any comparable type. This includes `Int`, `Float`, `Time`, `Char`, `String`, and tuples or lists of comparable types. -}
module Set exposing (..)

  {-| Create an empty set. -}
  empty : Set a

  {-| Create a set with one value. -}
  singleton : comparable -> Set comparable

  {-| Insert a value into a set. -}
  insert : comparable -> Set comparable -> Set comparable

  {-| Remove a value from a set. If the value is not found, no changes are made. -}
  remove : comparable -> Set comparable -> Set comparable

  {-| Determine if a set is empty. -}
  isEmpty : Set a -> Bool

  {-| Determine if a value is in a set. -}
  member : comparable -> Set comparable -> Bool

  {-| Determine the number of elements in a set. -}
  size : Set a -> Int

  {-| Get the union of two sets. Keep all values. -}
  union : Set comparable -> Set comparable -> Set comparable

  {-| Get the intersection of two sets. Keeps values that appear in both sets. -}
  intersect : Set comparable -> Set comparable -> Set comparable

  {-| Get the difference between the first set and the second. Keeps values
that do not appear in the second set. -}
  diff : Set comparable -> Set comparable -> Set comparable

  {-| Convert a set into a list, sorted from lowest to highest. -}
  toList : Set a -> List a

  {-| Convert a list into a set, removing any duplicates. -}
  fromList : List comparable -> Set comparable

  {-| Fold over the values in a set, in order from lowest to highest. -}
  foldl : (a -> b -> b) -> b -> Set a -> b

  {-| Fold over the values in a set, in order from highest to lowest. -}
  foldr : (a -> b -> b) -> b -> Set a -> b

  {-| Map a function onto a set, creating a new set with no duplicates. -}
  map : (comparable -> comparable2) -> Set comparable -> Set comparable2

  {-| Only keep elements that pass the given test.

    import Set exposing (Set)

    numbers : Set Int
    numbers =
      Set.fromList [-2,-1,0,1,2]

    positives : Set Int
    positives =
      Set.filter (\x -> x > 0) numbers

    -- positives == Set.fromList [1,2] -}
  filter : (comparable -> Bool) -> Set comparable -> Set comparable

  {-| Create two new sets. The first contains all the elements that passed the
given test, and the second contains all the elements that did not. -}
  partition : (comparable -> Bool) -> Set comparable -> (Set comparable, Set comparable)
