-- | Apply the supplied transformation to each element in order. Use a filter to exclude elements.
map :: (a -> b) -> [a] -> [b]

-- | Keep elements for which the predicate succeeds.
filter :: (a -> Bool) -> [a] -> [a]

-- | Read the length of the sequence.
length :: Foldable t => t a -> Int

-- | Read the first element of a nonempty sequence.
head :: [a] -> a

-- | Return the elements following the first. The input sequence must be nonempty.
tail :: [a] -> [a]

-- | Write a string followed by a newline to standard output.
putStrLn :: String -> IO ()

-- | Read a line of standard input without its terminating newline.
getLine :: IO String

-- | Show a value and end the output with a newline. This also prints quotes around a string.
print :: Show a => a -> IO ()

-- | Format a value using its `Show` instance without performing I/O.
show :: Show a => a -> String

-- | Reverse the order of the elements.
reverse :: [a] -> [a]

-- | Combine values from the right. A lazy combining function can produce a result without evaluating the entire list.
foldr :: (a -> b -> b) -> b -> t a -> b
