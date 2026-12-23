using Artifacts

"""
Get metadata about a given artifact (identified by name) stored within the given (Julia)Artifacts.toml file. If the artifact is platform-specific, use platform to choose the most appropriate mapping. If none is found, return nothing.
"""
artifact_meta(name::String, artifacts_toml::String; platform::AbstractPlatform = HostPlatform(), pkg_uuid::Union{Base.UUID,Nothing}=nothing)::Any

"""
Thin wrapper around artifact_meta() to return the hash of the specified, platform- collapsed artifact. Returns nothing if no mapping can be found.
"""
artifact_hash(name::String, artifacts_toml::String; platform::AbstractPlatform = HostPlatform())::Any

"""
Given the path to a .jl file, (such as the one returned by __source__.file in a macro context), find the (Julia)Artifacts.toml that is contained within the containing project (if it exists), otherwise return nothing.
"""
find_artifacts_toml(path::String)::Any

"""
Return whether or not the given artifact (identified by its sha1 git tree hash) exists on-disk. Note that it is possible that the given artifact exists in multiple locations (e.g. within multiple depots).
"""
artifact_exists(hash::SHA1; honor_overrides::Bool=true)::Any

"""
Given an artifact (identified by SHA1 git tree hash), return its installation path. If the artifact does not exist, returns the location it would be installed to.
"""
artifact_path(hash::SHA1; honor_overrides::Bool=true)::Any

"""
Return a dictionary where every entry is an artifact from the given Artifacts.toml that should be downloaded for the requested platform. Lazy artifacts are included if include_lazy is set.
"""
select_downloadable_artifacts(artifacts_toml::String; platform = HostPlatform, include_lazy = false, pkg_uuid = nothing)::Any
