-- | Import `Data.Functor.Classes` to use the exported functions from `base`.
module Data.Functor.Classes where

  -- | Lift the standard compare function through the type constructor.
  compare1 :: (Ord1 f, Ord a) => f a -> f a -> Ordering

  -- | Lift the standard compare function through the type constructor.
  compare2 :: (Ord2 f, Ord a, Ord b) => f a b -> f a b -> Ordering

  -- | Lift the standard (==) function through the type constructor.
  eq1 :: (Eq1 f, Eq a) => f a -> f a -> Bool

  -- | Lift the standard (==) function through the type constructor.
  eq2 :: (Eq2 f, Eq a, Eq b) => f a b -> f a b -> Bool

  -- | Lift a compare function through the type constructor.
  liftCompare :: (a -> b -> Ordering) -> f a -> f b -> Ordering

  -- | Lift compare functions through the type constructor.
  liftCompare2 :: (a -> b -> Ordering) -> (c -> d -> Ordering) -> f a c -> f b d -> Ordering

  -- | Lift an equality test through the type constructor.
  liftEq :: (a -> b -> Bool) -> f a -> f b -> Bool

  -- | Lift equality tests through the type constructor.
  liftEq2 :: (a -> b -> Bool) -> (c -> d -> Bool) -> f a c -> f b d -> Bool

  -- | readList function for an application of the type constructor based on readsPrec and readList functions for the argument type. The default implementation using standard list syntax is correct for most types.
  liftReadList :: (Int -> ReadS a) -> ReadS [a] -> ReadS [f a]

  -- | readList function for an application of the type constructor based on readsPrec and readList functions for the argument types. The default implementation using standard list syntax is correct for most types.
  liftReadList2 :: (Int -> ReadS a) -> ReadS [a] -> (Int -> ReadS b) -> ReadS [b] -> ReadS [f a b]

  -- | A possible replacement definition for the liftReadList2 method. This is only needed for Read2 instances where liftReadListPrec2 isn't defined as liftReadListPrec2Default.
  liftReadList2Default :: Read2 f => (Int -> ReadS a) -> ReadS [a] -> (Int -> ReadS b) -> ReadS [b] -> ReadS [f a b]

  -- | A possible replacement definition for the liftReadList method. This is only needed for Read1 instances where liftReadListPrec isn't defined as liftReadListPrecDefault.
  liftReadListDefault :: Read1 f => (Int -> ReadS a) -> ReadS [a] -> ReadS [f a]

  -- | readListPrec function for an application of the type constructor based on readPrec and readListPrec functions for the argument type.
  liftReadListPrec :: ReadPrec a -> ReadPrec [a] -> ReadPrec [f a]

  -- | readListPrec function for an application of the type constructor based on readPrec and readListPrec functions for the argument types.
  liftReadListPrec2 :: ReadPrec a -> ReadPrec [a] -> ReadPrec b -> ReadPrec [b] -> ReadPrec [f a b]

  -- | A possible replacement definition for the liftReadListPrec2 method, defined using liftReadPrec2.
  liftReadListPrec2Default :: Read2 f => ReadPrec a -> ReadPrec [a] -> ReadPrec b -> ReadPrec [b] -> ReadPrec [f a b]

  -- | A possible replacement definition for the liftReadListPrec method, defined using liftReadPrec.
  liftReadListPrecDefault :: Read1 f => ReadPrec a -> ReadPrec [a] -> ReadPrec [f a]

  -- | readPrec function for an application of the type constructor based on readPrec and readListPrec functions for the argument type.
  liftReadPrec :: ReadPrec a -> ReadPrec [a] -> ReadPrec (f a)

  -- | readPrec function for an application of the type constructor based on readPrec and readListPrec functions for the argument types.
  liftReadPrec2 :: ReadPrec a -> ReadPrec [a] -> ReadPrec b -> ReadPrec [b] -> ReadPrec (f a b)

  -- | readsPrec function for an application of the type constructor based on readsPrec and readList functions for the argument type.
  liftReadsPrec :: (Int -> ReadS a) -> ReadS [a] -> Int -> ReadS (f a)

  -- | readsPrec function for an application of the type constructor based on readsPrec and readList functions for the argument types.
  liftReadsPrec2 :: (Int -> ReadS a) -> ReadS [a] -> (Int -> ReadS b) -> ReadS [b] -> Int -> ReadS (f a b)

  -- | showList function for an application of the type constructor based on showsPrec and showList functions for the argument type. The default implementation using standard list syntax is correct for most types.
  liftShowList :: (Int -> a -> ShowS) -> ([a] -> ShowS) -> [f a] -> ShowS

  -- | showList function for an application of the type constructor based on showsPrec and showList functions for the argument types. The default implementation using standard list syntax is correct for most types.
  liftShowList2 :: (Int -> a -> ShowS) -> ([a] -> ShowS) -> (Int -> b -> ShowS) -> ([b] -> ShowS) -> [f a b] -> ShowS

  -- | showsPrec function for an application of the type constructor based on showsPrec and showList functions for the argument type.
  liftShowsPrec :: (Int -> a -> ShowS) -> ([a] -> ShowS) -> Int -> f a -> ShowS

  -- | showsPrec function for an application of the type constructor based on showsPrec and showList functions for the argument types.
  liftShowsPrec2 :: (Int -> a -> ShowS) -> ([a] -> ShowS) -> (Int -> b -> ShowS) -> ([b] -> ShowS) -> Int -> f a b -> ShowS

  -- | readBinaryWith rp1 rp2 n c' matches the name of a binary data constructor and then parses its arguments using rp1 and rp2 respectively.
  readBinaryWith :: ReadPrec a -> ReadPrec b -> String -> (a -> b -> t) -> ReadPrec t

  -- | readData p is a parser for datatypes where each alternative begins with a data constructor. It parses the constructor and passes it to p. Parsers for various constructors can be constructed with readUnaryWith and readBinaryWith, and combined with (<|>) from the Alternative class.
  readData :: ReadPrec a -> ReadPrec a

  -- | Lift the standard readPrec and readListPrec functions through the type constructor.
  readPrec1 :: (Read1 f, Read a) => ReadPrec (f a)

  -- | Lift the standard readPrec function through the type constructor.
  readPrec2 :: (Read2 f, Read a, Read b) => ReadPrec (f a b)

  -- | Deprecated: Use readsBinaryWith to define liftReadsPrec
  readsBinary1 :: (Read1 f, Read1 g, Read a) => String -> (f a -> g a -> t) -> String -> ReadS t

  -- | readsBinaryWith rp1 rp2 n c n' matches the name of a binary data constructor and then parses its arguments using rp1 and rp2 respectively.
  readsBinaryWith :: (Int -> ReadS a) -> (Int -> ReadS b) -> String -> (a -> b -> t) -> String -> ReadS t

  -- | readsData p d is a parser for datatypes where each alternative begins with a data constructor. It parses the constructor and passes it to p. Parsers for various constructors can be constructed with readsUnary, readsUnary1 and readsBinary1, and combined with mappend from the Monoid class.
  readsData :: (String -> ReadS a) -> Int -> ReadS a

  -- | Lift the standard readsPrec and readList functions through the type constructor.
  readsPrec1 :: (Read1 f, Read a) => Int -> ReadS (f a)

  -- | Lift the standard readsPrec function through the type constructor.
  readsPrec2 :: (Read2 f, Read a, Read b) => Int -> ReadS (f a b)

  -- | Deprecated: Use readsUnaryWith to define liftReadsPrec
  readsUnary :: Read a => String -> (a -> t) -> String -> ReadS t

  -- | Deprecated: Use readsUnaryWith to define liftReadsPrec
  readsUnary1 :: (Read1 f, Read a) => String -> (f a -> t) -> String -> ReadS t

  -- | readsUnaryWith rp n c n' matches the name of a unary data constructor and then parses its argument using rp.
  readsUnaryWith :: (Int -> ReadS a) -> String -> (a -> t) -> String -> ReadS t

  -- | readUnaryWith rp n c' matches the name of a unary data constructor and then parses its argument using rp.
  readUnaryWith :: ReadPrec a -> String -> (a -> t) -> ReadPrec t

  -- | Deprecated: Use showsBinaryWith to define liftShowsPrec
  showsBinary1 :: (Show1 f, Show1 g, Show a) => String -> Int -> f a -> g a -> ShowS

  -- | showsBinaryWith sp1 sp2 n d x y produces the string representation of a binary data constructor with name n and arguments x and y, in precedence context d.
  showsBinaryWith :: (Int -> a -> ShowS) -> (Int -> b -> ShowS) -> String -> Int -> a -> b -> ShowS

  -- | Lift the standard showsPrec and showList functions through the type constructor.
  showsPrec1 :: (Show1 f, Show a) => Int -> f a -> ShowS

  -- | Lift the standard showsPrec function through the type constructor.
  showsPrec2 :: (Show2 f, Show a, Show b) => Int -> f a b -> ShowS

  -- | Deprecated: Use showsUnaryWith to define liftShowsPrec
  showsUnary :: Show a => String -> Int -> a -> ShowS

  -- | Deprecated: Use showsUnaryWith to define liftShowsPrec
  showsUnary1 :: (Show1 f, Show a) => String -> Int -> f a -> ShowS

  -- | showsUnaryWith sp n d x produces the string representation of a unary data constructor with name n and argument x, in precedence context d.
  showsUnaryWith :: (Int -> a -> ShowS) -> String -> Int -> a -> ShowS
