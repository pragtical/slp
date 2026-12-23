using Base.PermutedDimsArrays

"""
Given an AbstractArray A, create a view B such that the dimensions appear to be permuted. Similar to permutedims, except that no copying occurs (B shares storage with A).
"""
PermutedDimsArray(A, perm)::B
