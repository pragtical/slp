-- | Import `Data.Maybe` to use the exported functions from `base`.
module Data.Maybe where

  -- | The catMaybes function takes a list of Maybes and returns a list of all the Just values.
  catMaybes :: [Maybe a] -> [a]

  -- | The fromJust function extracts the element out of a Just and throws an error if its argument is Nothing.
  fromJust :: HasCallStack => Maybe a -> a

  -- | The fromMaybe function takes a default value and a Maybe value. If the Maybe is Nothing, it returns the default value; otherwise, it returns the value contained in the Maybe.
  fromMaybe :: a -> Maybe a -> a

  -- | isJust x returns True when x is of the form Just _ and False otherwise.
  isJust :: Maybe a -> Bool

  -- | isNothing x returns True when x is Nothing and False otherwise.
  isNothing :: Maybe a -> Bool

  -- | The listToMaybe function returns Nothing on an empty list or Just a where a is the first element of the list.
  listToMaybe :: [a] -> Maybe a

  -- | The mapMaybe function is a version of map which can throw out elements. In particular, the functional argument returns something of type Maybe b. If this is Nothing, no element is added on to the result list. If it is Just b, then b is included in the result list.
  mapMaybe :: (a -> Maybe b) -> [a] -> [b]

  -- | The maybe function takes a default value, a function, and a Maybe value. If the Maybe value is Nothing, the function returns the default value. Otherwise, it applies the function to the value inside the Just and returns the result.
  maybe :: b -> (a -> b) -> Maybe a -> b

  -- | The maybeToList function returns an empty list when given Nothing or a singleton list when given Just.
  maybeToList :: Maybe a -> [a]
