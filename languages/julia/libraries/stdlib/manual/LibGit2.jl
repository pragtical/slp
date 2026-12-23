using LibGit2

"""
An annotated git commit carries with it information about how it was looked up and why, so that rebase or merge operations have more information about the context of the commit. Conflict files contain information about the source/target branches in the merge which are conflicting, for instance. An annotated commit can refer to the tip of a remote branch, for instance when a FetchHead is passed, or to a branch head described using GitReference.
"""
GitAnnotated(repo::GitRepo, commit_id::GitHash)::Any

"""
An annotated git commit carries with it information about how it was looked up and why, so that rebase or merge operations have more information about the context of the commit. Conflict files contain information about the source/target branches in the merge which are conflicting, for instance. An annotated commit can refer to the tip of a remote branch, for instance when a FetchHead is passed, or to a branch head described using GitReference.
"""
GitAnnotated(repo::GitRepo, ref::GitReference)::Any

"""
An annotated git commit carries with it information about how it was looked up and why, so that rebase or merge operations have more information about the context of the commit. Conflict files contain information about the source/target branches in the merge which are conflicting, for instance. An annotated commit can refer to the tip of a remote branch, for instance when a FetchHead is passed, or to a branch head described using GitReference.
"""
GitAnnotated(repo::GitRepo, fh::FetchHead)::Any

"""
An annotated git commit carries with it information about how it was looked up and why, so that rebase or merge operations have more information about the context of the commit. Conflict files contain information about the source/target branches in the merge which are conflicting, for instance. An annotated commit can refer to the tip of a remote branch, for instance when a FetchHead is passed, or to a branch head described using GitReference.
"""
GitAnnotated(repo::GitRepo, committish::AbstractString)::Any

"""
Construct a GitBlame object for the file at path, using change information gleaned from the history of repo. The GitBlame object records who changed which chunks of the file when, and how. options controls how to separate the contents of the file and which commits to probe - see BlameOptions for more information.
"""
GitBlame(repo::GitRepo, path::AbstractString; options::BlameOptions=BlameOptions())::Any

"""
Return a GitBlob object from repo specified by hash/spec.
"""
GitBlob(repo::GitRepo, hash::AbstractGitHash)::Any

"""
Return a GitBlob object from repo specified by hash/spec.
"""
GitBlob(repo::GitRepo, spec::AbstractString)::Any

"""
Return a GitCommit object from repo specified by hash/spec.
"""
GitCommit(repo::GitRepo, hash::AbstractGitHash)::Any

"""
Return a GitCommit object from repo specified by hash/spec.
"""
GitCommit(repo::GitRepo, spec::AbstractString)::Any

"""
Create a new GitConfig by loading configuration information from the file at path. See addfile for more information about the level, repo and force options.
"""
GitConfig(path::AbstractString, level::Consts.GIT_CONFIG=Consts.CONFIG_LEVEL_APP, force::Bool=false)::Any

"""
Return the specified object (GitCommit, GitBlob, GitTree or GitTag) from repo specified by hash/spec.
"""
GitObject(repo::GitRepo, hash::AbstractGitHash)::Any

"""
Return the specified object (GitCommit, GitBlob, GitTree or GitTag) from repo specified by hash/spec.
"""
GitObject(repo::GitRepo, spec::AbstractString)::Any

"""
Look up a remote git repository using its name and URL. Uses the default fetch refspec.
"""
GitRemote(repo::GitRepo, rmt_name::AbstractString, rmt_url::AbstractString)::GitRemote

"""
Look up a remote git repository using only its URL, not its name.
"""
GitRemoteAnon(repo::GitRepo, url::AbstractString)::GitRemote

"""
Open a git repository at path.
"""
GitRepo(path::AbstractString)::Any

"""
Open a git repository at path with extended controls (for instance, if the current user must be a member of a special access group to read path).
"""
GitRepoExt(path::AbstractString, flags::Cuint = Cuint(Consts.REPOSITORY_OPEN_DEFAULT))::Any

"""
A GitRevWalker walks through the revisions (i.e. commits) of a git repository repo. It is a collection of the commits in the repository, and supports iteration and calls to LibGit2.map and LibGit2.count (for instance, LibGit2.count could be used to determine what percentage of commits in a repository were made by a certain author).
"""
GitRevWalker(repo::GitRepo)::Any

"""
A shortened git object identifier, which can be used to identify a git object when it is unique, consisting of the initial len hexadecimal digits of hash (the remaining digits are ignored).
"""
GitShortHash(hash::GitHash, len::Integer)::Any

"""
Collect information about the status of each file in the git repository repo (e.g. is the file modified, staged, etc.). status_opts can be used to set various options, for instance whether or not to look at untracked files or whether to include submodules or not. See StatusOptions for more information.
"""
GitStatus(repo::GitRepo; status_opts=StatusOptions())::Any

"""
Return a GitTag object from repo specified by hash/spec.
"""
GitTag(repo::GitRepo, hash::AbstractGitHash)::Any

"""
Return a GitTag object from repo specified by hash/spec.
"""
GitTag(repo::GitRepo, spec::AbstractString)::Any

"""
Return a GitTree object from repo specified by hash/spec.
"""
GitTree(repo::GitRepo, hash::AbstractGitHash)::Any

"""
Return a GitTree object from repo specified by hash/spec.
"""
GitTree(repo::GitRepo, spec::AbstractString)::Any

"""
Add an existing git configuration file located at path to the current GitConfig cfg. If the file does not exist, it will be created.
"""
addfile(cfg::GitConfig, path::AbstractString, level::Consts.GIT_CONFIG=Consts.CONFIG_LEVEL_APP, repo::Union{GitRepo, Nothing} = nothing, force::Bool=false)::Any

"""
Add all the files with paths specified by files to the index idx (or the index of the repo). 
"""
add!(repo::GitRepo, files::AbstractString...; flags::Cuint = Consts.INDEX_ADD_DEFAULT)::Any

"""
Add all the files with paths specified by files to the index idx (or the index of the repo). 
"""
add!(idx::GitIndex, files::AbstractString...; flags::Cuint = Consts.INDEX_ADD_DEFAULT)::Any

"""
Add a fetch refspec for the specified rmt. This refspec will contain information about which branch(es) to fetch from.
"""
add_fetch!(repo::GitRepo, rmt::GitRemote, fetch_spec::String)::Any

"""
Add a push refspec for the specified rmt. This refspec will contain information about which branch(es) to push to.
"""
add_push!(repo::GitRepo, rmt::GitRemote, push_spec::String)::Any

"""
Read the file at path and adds it to the object database of repo as a loose blob. Return the GitHash of the resulting blob.
"""
addblob!(repo::GitRepo, path::AbstractString)::Any

"""
Return the Signature of the author of the commit c. The author is the person who made changes to the relevant file(s). See also committer.
"""
author(c::GitCommit)::Any

"""
Return all authors of commits to the repo repository.
"""
authors(repo::GitRepo)::Vector{Signature}

"""
Equivalent to git branch. Create a new branch from the current HEAD.
"""
branch(repo::GitRepo)::Any

"""
Checkout a new git branch in the repo repository. commit is the GitHash, in string form, which will be the start of the new branch. If commit is an empty string, the current HEAD will be used.
"""
branch!(repo::GitRepo, branch_name::AbstractString, commit::AbstractString=""; kwargs...)::Any

"""
Equivalent to git checkout [-f] --detach <commit>. Checkout the git commit commit (a GitHash in string form) in repo. If force is true, force the checkout and discard any current changes. Note that this detaches the current HEAD.
"""
checkout!(repo::GitRepo, commit::AbstractString=""; force::Bool=true)::Any

"""
Clone the remote repository at repo_url (which can be a remote URL or a path on the local filesystem) to repo_path (which must be a path on the local filesystem). Options for the clone, such as whether to perform a bare clone or not, are set by CloneOptions.
"""
clone(repo_url::AbstractString, repo_path::AbstractString, clone_opts::CloneOptions)::Any

"""
Wrapper around git_commit_create. Create a commit in the repository repo. msg is the commit message. Return the OID of the new commit.
"""
commit(repo::GitRepo, msg::AbstractString; kwargs...)::GitHash

"""
Return the Signature of the committer of the commit c. The committer is the person who committed the changes originally authored by the author, but need not be the same as the author, for example, if the author emailed a patch to a committer who committed it.
"""
committer(c::GitCommit)::Any

"""
Using the GitRevWalker walker to "walk" over every commit in the repository's history, find the number of commits which return true when f is applied to them. 
"""
count(f::Function, walker::GitRevWalker; oid::GitHash=GitHash(), by::Cint=Consts.SORT_NONE, rev::Bool=false)::Any

"""
Return the number of distinct "hunks" with a file. A hunk may contain multiple lines. A hunk is usually a piece of a file that was added/changed/removed together, for example, a function added to a source file or an inner loop that was optimized out of that function later.
"""
counthunks(blame::GitBlame)::Any

"""
Create a new branch in the repository repo with name bname, which points to commit commit_obj (which has to be part of repo). If force is true, overwrite an existing branch named bname if it exists. If force is false and a branch already exists named bname, this function will throw an error.
"""
create_branch(repo::GitRepo, bname::AbstractString, commit_obj::GitCommit; force::Bool=false)::Any

"""
Delete the branch pointed to by branch.
"""
delete_branch(branch::GitReference)::Any

"""
Show which files have changed in the git repository repo between branches branch1 and branch2.
"""
diff_files(repo::GitRepo, branch1::AbstractString, branch2::AbstractString; kwarg...)::Vector{AbstractString}

"""
Return the GitHash of the object to which te refers.
"""
entryid(te::GitTreeEntry)::Any

"""
Return the type of the object to which te refers. The result will be one of the types which objtype returns, e.g. a GitTree or GitBlob.
"""
entrytype(te::GitTreeEntry)::Any

"""
Fetch from the specified rmt remote git repository, using refspecs to determine which remote branch(es) to fetch. The keyword arguments are:
"""
fetch(rmt::GitRemote, refspecs; options::FetchOptions=FetchOptions(), msg="")::Any

"""
Return the list of all the fetch heads for repo, each represented as a FetchHead, including their names, URLs, and merge statuses.
"""
fetchheads(repo::GitRepo)::Vector{FetchHead}

"""
Get the fetch refspecs for the specified rmt. These refspecs contain information about which branch(es) to fetch from.
"""
fetch_refspecs(rmt::GitRemote)::Vector{String}

"""
Find a merge base (a common ancestor) between the commits one and two. one and two may both be in string form. Return the GitHash of the merge base.
"""
merge_base(repo::GitRepo, one::AbstractString, two::AbstractString)::GitHash

"""
Perform a git merge on the repository repo, merging commits with diverging history into the current branch. Return true if the merge succeeded, false if not.
"""
merge!(repo::GitRepo; kwargs...)::Bool

"""
Merge changes from the annotated commits (captured as GitAnnotated objects) anns into the HEAD of the repository repo. The keyword arguments are:
"""
merge!(repo::GitRepo, anns::Vector{GitAnnotated}; kwargs...)::Bool

"""
Merge changes from the annotated commits (captured as GitAnnotated objects) anns into the HEAD of the repository repo. If fastforward is true, only a fastforward merge is allowed. In this case, if conflicts occur, the merge will fail. Otherwise, if fastforward is false, the merge may produce a conflict file which the user will need to resolve.
"""
merge!(repo::GitRepo, anns::Vector{GitAnnotated}, fastforward::Bool; kwargs...)::Bool

"""
Fastforward merge changes into current HEAD. This is only possible if the commit referred to by ann is descended from the current HEAD (e.g. if pulling changes from a remote branch which is simply ahead of the local branch tip).
"""
ffmerge!(repo::GitRepo, ann::GitAnnotated)::Any

"""
Return the name of the reference pointed to by the symbolic reference ref. If ref is not a symbolic reference, return an empty string.
"""
fullname(ref::GitReference)::Any

"""
Return a list of git features the current version of libgit2 supports, such as threading or using HTTPS or SSH.
"""
features()::Any

"""
Return the filename of the object on disk to which te refers.
"""
filename(te::GitTreeEntry)::Any

"""
Return the UNIX filemode of the object on disk to which te refers as an integer.
"""
filemode(te::GitTreeEntry)::Cint

"""
Return the location of the "git" files of repo:
"""
gitdir(repo::GitRepo)::Any

"""
Create a string based upon the URL components provided. When the scheme keyword is not provided the URL produced will use the alternative scp-like syntax.
"""
git_url(; kwargs...)::String

"""
Return a GitReference to the current HEAD of repo.
"""
head(repo::GitRepo)::GitReference

"""
Set the HEAD of repo to the object pointed to by ref.
"""
head!(repo::GitRepo, ref::GitReference)::GitReference

"""
Lookup the object id of the current HEAD of git repository repo.
"""
head_oid(repo::GitRepo)::GitHash

"""
Lookup the name of the current HEAD of git repository repo. If repo is currently detached, return the name of the HEAD it's detached from.
"""
headname(repo::GitRepo)::Any

"""
Open a new git repository at path. If bare is false, the working tree will be created in path/.git. If bare is true, no working directory will be created.
"""
init(path::AbstractString, bare::Bool=false)::GitRepo

"""
Return true if a, a GitHash in string form, is an ancestor of b, a GitHash in string form.
"""
is_ancestor_of(a::AbstractString, b::AbstractString, repo::GitRepo)::Bool

"""
Use a heuristic to guess if a file is binary: searching for NULL bytes and looking for a reasonable ratio of printable to non-printable characters among the first 8000 bytes.
"""
isbinary(blob::GitBlob)::Bool

"""
Check if commit id (which is a GitHash in string form) is in the repository.
"""
iscommit(id::AbstractString, repo::GitRepo)::Bool

"""
Checks if there are any differences between the tree specified by treeish and the tracked files in the working tree (if cached=false) or the index (if cached=true). pathspecs are the specifications for options for the diff.
"""
isdiff(repo::GitRepo, treeish::AbstractString, pathspecs::AbstractString=""; cached::Bool=false)::Any

"""
Check if there have been any changes to tracked files in the working tree (if cached=false) or the index (if cached=true). pathspecs are the specifications for options for the diff.
"""
isdirty(repo::GitRepo, pathspecs::AbstractString=""; cached::Bool=false)::Bool

"""
Check if the current branch is an "orphan" branch, i.e. has no commits. The first commit to this branch will have no parents.
"""
isorphan(repo::GitRepo)::Any

"""
Test whether the bits of val indexed by flag are set (1) or unset (0).
"""
isset(val::Integer, flag::Integer)::Any

"""
Determine whether all hexadecimal digits of the given GitHash are zero.
"""
iszero(id::GitHash)::Bool

"""
Determine if the branch specified by branch_name exists in the repository repo. If remote is true, repo is assumed to be a remote git repository. Otherwise, it is part of the local filesystem.
"""
lookup_branch(repo::GitRepo, branch_name::AbstractString, remote::Bool=false)::Union{GitReference, Nothing}

"""
Using the GitRevWalker walker to "walk" over every commit in the repository's history, apply f to each commit in the walk. 
"""
map(f::Function, walker::GitRevWalker; oid::GitHash=GitHash(), range::AbstractString="", by::Cint=Consts.SORT_NONE, rev::Bool=false)::Any

"""
Return the commit message describing the changes made in commit c. If raw is false, return a slightly "cleaned up" message (which has any leading newlines removed). If raw is true, the message is not stripped of any such newlines.
"""
message(c::GitCommit, raw::Bool=false)::Any

"""
Run analysis on the branches pointed to by the annotated branch tips anns and determine under what circumstances they can be merged. For instance, if anns[1] is simply an ancestor of ann[2], then merge_analysis will report that a fast-forward merge is possible.
"""
merge_analysis(repo::GitRepo, anns::Vector{GitAnnotated})::analysis, preference

"""
Return the full name of ref.
"""
name(ref::GitReference)::Any

"""
Equivalent to git update-index. Return true if repo needs updating.
"""
need_update(repo::GitRepo)::Any

"""
Return the type corresponding to the enum value.
"""
objtype(obj_type::Consts.OBJECT)::Any

"""
Return the base file path of the repository repo.
"""
path(repo::GitRepo)::Any

"""
Recursively peel ref until an object of type T is obtained. If no T is provided, then ref will be peeled until an object other than a GitTag is obtained.
"""
peel([T,] ref::GitReference)::Any

"""
Standardise the path string path to use POSIX separators.
"""
posixpath(path)::Any

"""
Push to the specified rmt remote git repository, using refspecs to determine which remote branch(es) to push to. The keyword arguments are:
"""
push(rmt::GitRemote, refspecs; force::Bool=false, options::PushOptions=PushOptions())::Any

"""
Start the GitRevWalker walker at commit cid. This function can be used to apply a function to all commits since a certain year, by passing the first commit of that year as cid and then passing the resulting w to LibGit2.map.
"""
push!(w::GitRevWalker, cid::GitHash)::Any

"""
Push the HEAD commit and its ancestors onto the GitRevWalker w. This ensures that HEAD and all its ancestor commits will be encountered during the walk.
"""
push_head!(w::GitRevWalker)::Any

"""
Get the push refspecs for the specified rmt. These refspecs contain information about which branch(es) to push to.
"""
push_refspecs(rmt::GitRemote)::Vector{String}

"""
Obtain the raw bytes of the GitHash as a vector of length 20.
"""
raw(id::GitHash)::Vector{UInt8}

"""
Read the tree tree (or the tree pointed to by treehash in the repository owned by idx) into the index idx. The current index contents will be replaced.
"""
read_tree!(idx::GitIndex, tree::GitTree)::Any

"""
Read the tree tree (or the tree pointed to by treehash in the repository owned by idx) into the index idx. The current index contents will be replaced.
"""
read_tree!(idx::GitIndex, treehash::AbstractGitHash)::Any

"""
Attempt an automatic merge rebase of the current branch, from upstream if provided, or otherwise from the upstream tracking branch. newbase is the branch to rebase onto. By default this is upstream.
"""
rebase!(repo::GitRepo, upstream::AbstractString="", newbase::AbstractString="")::Any

"""
Get a list of all reference names in the repo repository.
"""
ref_list(repo::GitRepo)::Vector{String}

"""
Return a Cint corresponding to the type of ref:
"""
reftype(ref::GitReference)::Cint

"""
Return a vector of the names of the remotes of repo.
"""
remotes(repo::GitRepo)::Any

"""
Remove all the files with paths specified by files in the index idx (or the index of the repo).
"""
remove!(repo::GitRepo, files::AbstractString...)::Any

"""
Remove all the files with paths specified by files in the index idx (or the index of the repo).
"""
remove!(idx::GitIndex, files::AbstractString...)::Any

"""
Unset the bits of val indexed by flag, returning them to 0.
"""
reset(val::Integer, flag::Integer)::Any

"""
Reset the payload state back to the initial values so that it can be used again within the credential callback. If a config is provided the configuration will also be updated.
"""
reset!(payload, [config])::CredentialPayload

"""
Return a repository repo to a previous State s, for example the HEAD of a branch before a merge attempt. s can be generated using the snapshot function.
"""
restore(s::State, repo::GitRepo)::Any

"""
List the number of revisions between commit1 and commit2 (committish OIDs in string form). Since commit1 and commit2 may be on different branches, revcount performs a "left-right" revision list (and count), returning a tuple of Ints - the number of left and right commits, respectively. A left (or right) commit refers to which side of a symmetric difference in a tree the commit is reachable from.
"""
revcount(repo::GitRepo, commit1::AbstractString, commit2::AbstractString)::Any

"""
Set both the fetch and push url for remote_name for the GitRepo or the git repository located at path. Typically git repos use "origin" as the remote name.
"""
set_remote_url(repo::GitRepo, remote_name, url)::Any

"""
Set both the fetch and push url for remote_name for the GitRepo or the git repository located at path. Typically git repos use "origin" as the remote name.
"""
set_remote_url(repo::String, remote_name, url)::Any

"""
Return a shortened version of the name of ref that's "human-readable".
"""
shortname(ref::GitReference)::Any

"""
Take a snapshot of the current state of the repository repo, storing the current HEAD, index, and any uncommitted work. The output State can be used later during a call to restore to return the repository to the snapshotted state.
"""
snapshot(repo::GitRepo)::State

"""
Break the ConfigEntry up to the following pieces: section, subsection, name, and value.
"""
split_cfg_entry(ce::LibGit2.ConfigEntry)::Tuple{String,String,String,String}

"""
Lookup the status of the file at path in the git repository repo. For instance, this can be used to check if the file at path has been modified and needs to be staged and committed.
"""
status(repo::GitRepo, path::String)::Union{Cuint, Cvoid}

"""
Get the stage number of ie. The stage number 0 represents the current state of the working tree, but other numbers can be used in the case of a merge conflict. In such a case, the various stage numbers on an IndexEntry describe which side(s) of the conflict the current state of the file belongs to. Stage 0 is the state before the attempted merge, stage 1 is the changes which have been made locally, stages 2 and larger are for changes from other branches (for instance, in the case of a multi-branch "octopus" merge, stages 2, 3, and 4 might be used).
"""
stage(ie::IndexEntry)::Cint

"""
Create a new git tag tag (e.g. "v0.5") in the repository repo, at the commit commit.
"""
tag_create(repo::GitRepo, tag::AbstractString, commit; kwargs...)::Any

"""
Remove the git tag tag from the repository repo.
"""
tag_delete(repo::GitRepo, tag::AbstractString)::Any

"""
Get a list of all tags in the git repository repo.
"""
tag_list(repo::GitRepo)::Vector{String}

"""
The GitHash of the target object of tag.
"""
target(tag::GitTag)::Any

"""
Flip the bits of val indexed by flag, so that if a bit is 0 it will be 1 after the toggle, and vice-versa.
"""
toggle(val::Integer, flag::Integer)::Any

"""
Apply function f to the git repository repo, taking a snapshot before applying f. If an error occurs within f, repo will be returned to its snapshot state using restore. The error which occurred will be rethrown, but the state of repo will not be corrupted.
"""
transact(f::Function, repo::GitRepo)::Any

"""
Traverse the entries in tree and its subtrees in post or pre order. Preorder means beginning at the root and then traversing the leftmost subtree (and recursively on down through that subtree's leftmost subtrees) and moving right through the subtrees. Postorder means beginning at the bottom of the leftmost subtree, traversing upwards through it, then traversing the next right subtree (again beginning at the bottom) and finally visiting the tree root last of all.
"""
treewalk(f, tree::GitTree, post::Bool=false)::Any

"""
Determine if the branch containing ref has a specified upstream branch.
"""
upstream(ref::GitReference)::Union{GitReference, Nothing}

"""
Update all the files with paths specified by files in the index idx (or the index of the repo). Match the state of each file in the index with the current state on disk, removing it if it has been removed on disk, or updating its entry in the object database.
"""
update!(repo::GitRepo, files::AbstractString...)::Any

"""
Update all the files with paths specified by files in the index idx (or the index of the repo). Match the state of each file in the index with the current state on disk, removing it if it has been removed on disk, or updating its entry in the object database.
"""
update!(idx::GitIndex, files::AbstractString...)::Any

"""
Get the fetch URL of a remote git repository.
"""
url(rmt::GitRemote)::Any

"""
Return the version of libgit2 in use, as a VersionNumber.
"""
version()::VersionNumber

"""
Resource management helper function. Applies f to obj, making sure to call close on obj after f successfully returns or throws an error. Ensures that allocated git resources are finalized as soon as they are no longer needed.
"""
with(f::Function, obj)::Any

"""
Resource management helper function. Apply f to args, first constructing an instance of type T from args. Makes sure to call close on the resulting object after f successfully returns or throws an error. Ensures that allocated git resources are finalized as soon as they are no longer needed. If an error is thrown by f, a warning is shown containing the error.
"""
with_warn(f::Function, ::Type{T}, args...)::Any

"""
Return the location of the working directory of repo. This will throw an error for bare repositories.
"""
workdir(repo::GitRepo)::Any

"""
Verifies that a credential is ready for use in authentication.
"""
isfilled(cred::AbstractCredential)::Bool

"""
Store the payload credential for re-use in a future authentication. Should only be called when authentication was successful.
"""
approve(payload::CredentialPayload; shred::Bool=true)::nothing

"""
Discard the payload credential from begin re-used in future authentication. Should only be called when authentication was unsuccessful.
"""
reject(payload::CredentialPayload; shred::Bool=true)::nothing
