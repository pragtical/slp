using Base.Iterators

"""
There are several different ways to think about this iterator wrapper:
"""
Stateful(itr)::Any

"""
Run multiple iterators at the same time, until any of them is exhausted. The value type of the zip iterator is a tuple of values of its subiterators.
"""
zip(iters...)::Any

"""
An iterator that yields (i, x) where i is a counter starting at 1, and x is the ith value from the given iterator. It's useful when you need not only the values x over which you are iterating, but also the number of iterations so far.
"""
enumerate(iter)::Any

"""
An iterator that yields the same elements as iter, but starting at the given state, which must be a state obtainable via a sequence of one or more calls to iterate(iter[, state])
"""
rest(iter, state)::Any

"""
An iterator that counts forever, starting at start and incrementing by step.
"""
countfrom(start=1, step=1)::Any

"""
An iterator that generates at most the first n elements of iter.
"""
take(iter, n)::Any

"""
An iterator that generates element from iter as long as predicate pred is true, afterwards, drops every element.
"""
takewhile(pred, iter)::Any

"""
An iterator that generates all but the first n elements of iter.
"""
drop(iter, n)::Any

"""
An iterator that drops element from iter as long as predicate pred is true, afterwards, returns every element.
"""
dropwhile(pred, iter)::Any

"""
An iterator that generates every key from the key/value pairs of pairs(it), where f(value) returns true.
"""
findeach(f, it)::Any

"""
An iterator that generates every key from the key/value pairs of pairs(it), where f(value) returns true.
"""
findeach(it)::Any

"""
Return a function that gets the n-th element from any iterator passed to it. Equivalent to Base.Fix2(nth, n) or itr -> nth(itr, n).
"""
nth(n::Integer)::Any

"""
An iterator that cycles through iter forever. If n is specified, then it cycles through iter that many times. When iter is empty, so are cycle(iter) and cycle(iter, n).
"""
cycle(iter[, n::Int])::Any

"""
An iterator that generates the value x forever. If n is specified, generates x that many times (equivalent to take(repeated(x), n)).
"""
repeated(x[, n::Int])::Any

"""
Return an iterator over the product of several iterators. Each generated element is a tuple whose ith element comes from the ith argument iterator. The first iterator changes the fastest.
"""
product(iters...)::Any

"""
Given an iterator that yields iterators, return an iterator that yields the elements of those iterators. Put differently, the elements of the argument iterator are concatenated.
"""
flatten(iter)::Any

"""
Equivalent to flatten(map(f, iterators...)).
"""
flatmap(f, iterators...)::Any

"""
Iterate over a collection n elements at a time.
"""
partition(collection, n)::Any

"""
Create a lazy mapping. This is another syntax for writing (f(args...) for args in zip(iterators...)).
"""
map(f, iterators...)::Any

"""
Given a predicate function flt and an iterable object itr, return an iterable object which upon iteration yields the elements x of itr that satisfy flt(x). The order of the original iterator is preserved.
"""
filter(flt, itr)::Any

"""
Given a 2-argument function f and an iterator itr, return a new iterator that successively applies f to the previous value and the next element of itr.
"""
accumulate(f, itr; [init])::Any

"""
Given an iterator itr, then reverse(itr) is an iterator over the same collection but in the reverse order. This iterator is "lazy" in that it does not make a copy of the collection in order to reverse it; see Base.reverse for an eager implementation.
"""
reverse(itr)::Any

"""
Return the one and only element of collection x, or throw an ArgumentError if the collection has zero or multiple elements.
"""
only(x)::Any

"""
Returns the first element and an iterator over the remaining elements.
"""
peel(iter)::Any
