{-| Elm has built-in syntax for tuples, so you can define 2D points like this: -}
module Tuple exposing (..)

  {-| Create a 2-tuple.

    -- pair 3 4 == (3, 4)

    zip : List a -> List b -> List (a, b)
    zip xs ys =
      List.map2 Tuple.pair xs ys -}
  pair : a -> b -> (a, b)

  {-| Extract the first value from a tuple.

    first (3, 4) == 3
    first ("john", "doe") == "john" -}
  first : (a, b) -> a

  {-| Extract the second value from a tuple.

    second (3, 4) == 4
    second ("john", "doe") == "doe" -}
  second : (a, b) -> b

  {-| Transform the first value in a tuple.

    import String

    mapFirst String.reverse ("stressed", 16) == ("desserts", 16)
    mapFirst String.length  ("stressed", 16) == (8, 16) -}
  mapFirst : (a -> x) -> (a, b) -> (x, b)

  {-| Transform the second value in a tuple.

    mapSecond sqrt   ("stressed", 16) == ("stressed", 4)
    mapSecond negate ("stressed", 16) == ("stressed", -16) -}
  mapSecond : (b -> y) -> (a, b) -> (a, y)

  {-| Transform both parts of a tuple.

    import String

    mapBoth String.reverse sqrt  ("stressed", 16) == ("desserts", 4)
    mapBoth String.length negate ("stressed", 16) == (8, -16) -}
  mapBoth : (a -> x) -> (b -> y) -> (a, b) -> (x, y)
