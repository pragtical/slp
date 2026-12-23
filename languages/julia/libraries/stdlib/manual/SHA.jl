using SHA

"""
Hash data using the sha1 algorithm and return the resulting digest. See also SHA1_CTX.
"""
sha1(data)::Any

"""
Hash data using the sha224 algorithm and return the resulting digest. See also SHA2_224_CTX.
"""
sha224(data)::Any

"""
Hash data using the sha256 algorithm and return the resulting digest. See also SHA2_256_CTX.
"""
sha256(data)::Any

"""
Hash data using the sha384 algorithm and return the resulting digest. See also SHA2_384_CTX.
"""
sha384(data)::Any

"""
Hash data using the sha512 algorithm and return the resulting digest. See also SHA2_512_CTX.
"""
sha512(data)::Any

"""
Hash data using the sha2_224 algorithm and return the resulting digest. See also SHA2_224_CTX.
"""
sha2_224(data)::Any

"""
Hash data using the sha2_256 algorithm and return the resulting digest. See also SHA2_256_CTX.
"""
sha2_256(data)::Any

"""
Hash data using the sha2_384 algorithm and return the resulting digest. See also SHA2_384_CTX.
"""
sha2_384(data)::Any

"""
Hash data using the sha2_512 algorithm and return the resulting digest. See also SHA2_512_CTX.
"""
sha2_512(data)::Any

"""
Hash data using the sha2_512_224 algorithm and return the resulting digest. See also SHA2_512_224_CTX.
"""
sha2_512_224(data)::Any

"""
Hash data using the sha2_512_256 algorithm and return the resulting digest. See also SHA2_512_256_CTX.
"""
sha2_512_256(data)::Any

"""
Hash data using the sha3_224 algorithm and return the resulting digest. See also SHA3_224_CTX.
"""
sha3_224(data)::Any

"""
Hash data using the sha3_256 algorithm and return the resulting digest. See also SHA3_256_CTX.
"""
sha3_256(data)::Any

"""
Hash data using the sha3_384 algorithm and return the resulting digest. See also SHA3_384_CTX.
"""
sha3_384(data)::Any

"""
Hash data using the sha3_512 algorithm and return the resulting digest. See also SHA3_512_CTX.
"""
sha3_512(data)::Any

"""
Update the SHA context with the bytes in data. See also digest! for finalizing the hash.
"""
update!(context, data[, datalen])::Any

"""
Finalize the SHA context and return the hash as array of bytes (Vector{Uint8}). Updating the context after calling digest! on it will error.
"""
digest!(context)::Any

"""
Construct an empty SHA1 context.
"""
SHA1_CTX()::Any

"""
Construct an empty SHA2_224 context.
"""
SHA2_224_CTX()::Any

"""
Construct an empty SHA2_256 context.
"""
SHA2_256_CTX()::Any

"""
Construct an empty SHA2_512 context.
"""
SHA2_512_CTX()::Any

"""
Construct an empty SHA2_512/224 context and set the initial hash value.
"""
SHA2_512_224_CTX()::Any

"""
Construct an empty SHA2_512/256 context and set the initial hash value.
"""
SHA2_512_256_CTX()::Any

"""
Construct an empty SHA3_224 context.
"""
SHA3_224_CTX()::Any

"""
Construct an empty SHA3_256 context.
"""
SHA3_256_CTX()::Any

"""
Construct an empty SHA3_384 context.
"""
SHA3_384_CTX()::Any

"""
Construct an empty SHA3_512 context.
"""
SHA3_512_CTX()::Any

"""
Construct an empty HMAC_CTX context.
"""
HMAC_CTX(ctx::CTX, key::Vector{UInt8})::Any

"""
Hash data using the sha1 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha1(key, data)::Any

"""
Hash data using the sha224 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha224(key, data)::Any

"""
Hash data using the sha256 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha256(key, data)::Any

"""
Hash data using the sha384 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha384(key, data)::Any

"""
Hash data using the sha512 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha512(key, data)::Any

"""
Hash data using the sha2_224 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha2_224(key, data)::Any

"""
Hash data using the sha2_256 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha2_256(key, data)::Any

"""
Hash data using the sha2_384 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha2_384(key, data)::Any

"""
Hash data using the sha2_512 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha2_512(key, data)::Any

"""
Hash data using the sha3_224 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha3_224(key, data)::Any

"""
Hash data using the sha3_256 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha3_256(key, data)::Any

"""
Hash data using the sha3_384 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha3_384(key, data)::Any

"""
Hash data using the sha3_512 algorithm using the passed key. See also HMAC_CTX.
"""
hmac_sha3_512(key, data)::Any
