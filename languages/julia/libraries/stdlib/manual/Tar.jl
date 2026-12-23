using Tar

"""
List the contents of a tar archive ("tarball") located at the path tarball. If tarball is an IO handle, read the tar contents from that stream. Returns a vector of Header structs. See Header for details.
"""
list(tarball; [ strict = true ])::Vector{Header}

"""
List the contents of a tar archive ("tarball") located at the path tarball. If tarball is an IO handle, read the tar contents from that stream. Returns a vector of Header structs. See Header for details.
"""
list(callback, tarball; [ strict = true ])::Any
