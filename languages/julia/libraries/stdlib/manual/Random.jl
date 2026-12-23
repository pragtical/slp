using Random

"""
Populate the array A with random values. If S is specified (S can be a type or a collection, cf. rand for details), the values are picked randomly from S. This is equivalent to copyto!(A, rand(rng, S, size(A))) but without allocating a new array.
"""
rand!([rng=default_rng()], A, [S=eltype(A)])::Any

"""
Generate a BitArray of random boolean values.
"""
bitrand([rng=default_rng()], [dims...])::Any

"""
Fill the array A with normally-distributed (mean 0, standard deviation 1) random numbers. Also see the rand function.
"""
randn!([rng=default_rng()], A::AbstractArray)::A

"""
Generate a random number of type T according to the exponential distribution with scale 1. Optionally generate an array of such random numbers. The Base module currently provides an implementation for the types Float16, Float32, and Float64 (the default).
"""
randexp([rng=default_rng()], [T=Float64], [dims...])::Any

"""
Fill the array A with random numbers following the exponential distribution (with scale 1).
"""
randexp!([rng=default_rng()], A::AbstractArray)::A

"""
Create a random string of length len, consisting of characters from chars, which defaults to the set of upper- and lower-case letters and the digits 0-9. The optional rng argument specifies a random number generator, see Random Numbers.
"""
randstring([rng=default_rng()], [chars], [len=8])::Any

"""
Return a vector consisting of a random subsequence of the given array A, where each element of A is included (in order) with independent probability p. (Complexity is linear in p*length(A), so this function is efficient even if p is small and A is large.) Technically, this process is known as "Bernoulli sampling" of A.
"""
randsubseq([rng=default_rng(),] A, p)::Vector

"""
Like randsubseq, but the results are stored in S (which is resized as needed).
"""
randsubseq!([rng=default_rng(),] S, A, p)::Any

"""
Construct a random permutation of length n. The optional rng argument specifies a random number generator (see Random Numbers). The element type of the result is the same as the type of n.
"""
randperm([rng=default_rng(),] n::Integer)::Any

"""
Construct in A a random permutation of length length(A). The optional rng argument specifies a random number generator (see Random Numbers). To randomly permute an arbitrary vector, see shuffle or shuffle!.
"""
randperm!([rng=default_rng(),] A::AbstractArray{<:Integer})::Any

"""
Construct a random cyclic permutation of length n. The optional rng argument specifies a random number generator, see Random Numbers. The element type of the result is the same as the type of n.
"""
randcycle([rng=default_rng(),] n::Integer)::Any

"""
Construct in A a random cyclic permutation of length n = length(A). The optional rng argument specifies a random number generator, see Random Numbers.
"""
randcycle!([rng=default_rng(),] A::AbstractArray{<:Integer})::Any

"""
Return a randomly permuted copy of v. The optional rng argument specifies a random number generator (see Random Numbers). To permute v in-place, see shuffle!. To obtain randomly permuted indices, see randperm.
"""
shuffle([rng=default_rng(),] v::Union{NTuple,AbstractArray})::Any

"""
In-place version of shuffle: randomly permute v in-place, optionally supplying the random-number generator rng.
"""
shuffle!([rng=default_rng(),] v::AbstractArray)::Any

"""
Return the default global random number generator (RNG), which is used by rand-related functions when no explicit RNG is provided.
"""
default_rng()::rng

"""
Reseed the random number generator: rng will give a reproducible sequence of numbers if and only if a seed is provided. Some RNGs don't accept a seed, like RandomDevice. After the call to seed!, rng is equivalent to a newly created object initialized with the same seed.
"""
seed!([rng=default_rng()], seed)::rng

"""
Reseed the random number generator: rng will give a reproducible sequence of numbers if and only if a seed is provided. Some RNGs don't accept a seed, like RandomDevice. After the call to seed!, rng is equivalent to a newly created object initialized with the same seed.
"""
seed!([rng=default_rng()])::rng

"""
Xoshiro256++ is a fast pseudorandom number generator described by David Blackman and Sebastiano Vigna in "Scrambled Linear Pseudorandom Number Generators", ACM Trans. Math. Softw., 2021. Reference implementation is available at https://prng.di.unimi.it
"""
Xoshiro(seed::Union{Integer, AbstractString})::Any

"""
Xoshiro256++ is a fast pseudorandom number generator described by David Blackman and Sebastiano Vigna in "Scrambled Linear Pseudorandom Number Generators", ACM Trans. Math. Softw., 2021. Reference implementation is available at https://prng.di.unimi.it
"""
Xoshiro()::Any

"""
Create a MersenneTwister RNG object. Different RNG objects can have their own seeds, which may be useful for generating different streams of random numbers. The seed may be an integer, a string, or a vector of UInt32 integers. If no seed is provided, a randomly generated one is created (using entropy from the system). See the seed! function for reseeding an already existing MersenneTwister object.
"""
MersenneTwister(seed)::Any

"""
Create a MersenneTwister RNG object. Different RNG objects can have their own seeds, which may be useful for generating different streams of random numbers. The seed may be an integer, a string, or a vector of UInt32 integers. If no seed is provided, a randomly generated one is created (using entropy from the system). See the seed! function for reseeding an already existing MersenneTwister object.
"""
MersenneTwister()::Any

"""
Create a RandomDevice RNG object. Two such objects will always generate different streams of random numbers. The entropy is obtained from the operating system.
"""
RandomDevice()::Any

"""
Return a sampler object that can be used to generate random values from rng for x.
"""
Sampler(rng, x, repetition = Val(Inf))::Any

"""
Create a sampler that just wraps the given value x. This is the default fall-back for values. The eltype of this sampler is equal to eltype(x).
"""
SamplerTrivial(x)::Any

"""
Create a sampler that wraps the given value x and the data. The eltype of this sampler is equal to eltype(x).
"""
SamplerSimple(x, data)::Any
