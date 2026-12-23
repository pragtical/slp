// initializes SteamWorks. returns 1 if succesful, 0 on failure. Specify a non-0 appid if you want to restart from steam if this wasn't started from steam (the return value in this case will be -1 to indicate you should terminate this instance). If you don't specify an appid here or in steam_appid.txt, init will likely fail. The other functions can still be called even if steam isn't active. allowscreenshots automatically uploads screenshots to steam (triggered by steam). initrelay initializes the relay network for p2p early, to save time when it is first used.
def steam.init(appid: int, allowscreenshots: bool, initrelay: bool) -> int:

// Call `steam.shutdown()` from the steam built-ins.
def steam.shutdown():

// returns true if the steam overlay is currently on (you may want to auto-pause if so)
def steam.overlay() -> int:

// returns the name of the steam user, or empty string if not available.
def steam.username() -> string:

// Unlocks an achievement and shows the achievement overlay if not already achieved before. Will also Q-up saving achievement to Steam. Returns true if succesful.
def steam.unlock_achievement(achievementname: string) -> int:

// writes a file with the contents of a string to the steam cloud, or local storage if that fails, returns false if writing wasn't possible at all
def steam.write_file(file: string, contents: string) -> int:

// returns the contents of a file as a string from the steam cloud if available, or otherwise from local storage, or nil if the file can't be found at all.
def steam.read_file(file: string) -> string?:

// you must call this function in your game loop when using most steam APIs
def steam.update():

// get the steam id of the current user
def steam.get_steam_id() -> int:

// returns the name for the given steam id; this only works for friends, or users in the same lobby, chat room, game server, etc.
def steam.friend_get_username(steam_id: int) -> string:

// returns true if the given steam_id is a friend with the matching flags
def steam.has_friend(steam_id: int, flags: int) -> int:

// returns the steam identity for this user. This same ID will be used for connecting to peers, sending messages, etc.
def steam.net_identity() -> string:

// returns a network identity for the given steam id
def steam.net_identity_from_steam_id(steam_id: int) -> string:

// returns the steam identity for this user, but as an IP address instead of a Steam ID. This can be useful when connecting two clients that are using the same Steam ID (e.g. on the same computer). NOTE: this will only work if p2p_listen_ipaddr is called first.
def steam.net_identity_ipaddr() -> string:

// set the upper limit of pending bytes to be sent
def steam.p2p_set_send_buffer_size(size: int) -> int:

// upper limit on total size in bytes of received messages that will be buffered waiting to be processed by the application
def steam.p2p_set_recv_buffer_size(size: int):

// receive realtime connection status info. Returned values are: ping, local quality, remote quality, out packets/sec, out bytes/sec, in packets/sec, in bytes/sec, send rate bytes/sec, pending unreliable packets, pending reliable packets, sent unACKed reliable packets, and queue time in usec. See ISteamNetworkingSockets::GetConnectionRealTimeStatus() for more info.
def steam.p2p_get_connection_status(ident: string) -> int, float, float, float, float, float, float, int, int, int, int, int:

// open a listen socket to receive new connections
def steam.p2p_listen() -> int:

// open a listen socket for receive new IP address connections
def steam.p2p_listen_ipaddr(ipaddr: string) -> int:

// close the listen socket and stop accepting new connections
def steam.p2p_close_listen() -> int:

// connect to a user with a given steam identity (e.g. "steam:XXXX") or ip address (e.g. "ip:127.0.0.1:5105") that has opened a listen socket
def steam.p2p_connect(ident: string) -> int:

// connect to a user with a given IP address that has opened a listen socket
def steam.p2p_connect_ipaddr(ipaddr: string) -> int:

// close a connection opened with p2p_connect(); if linger is true then the connection will remain open for a short time to finish pending messages
def steam.p2p_close_connection(ident: string, linger: bool) -> int:

// get a list of the steam identites that are currently connected
def steam.p2p_get_connections() -> [string]:

// use a different identifier for this peer. This can be useful when connecting multiple users using peer-to-peer, so you can have all peers in the network use the listen socket IP address and port as the identifier.
def steam.p2p_rename_peer(ident: string, new_ident: string) -> int:

// send a reliable message to a given steam identity
def steam.p2p_send_message(ident: string, data: string, reliable: bool) -> int, int:

// send a reliable message to all connected peers
def steam.p2p_broadcast_message(data: string, reliable: bool) -> int:

// receive messages from all connected peers. The first return value is an array of messages, the second return value is an array of the steam identities that sent each message
def steam.p2p_receive_messages() -> [string], [string]:

// Call `steam.p2p_set_global_config_value(enum: int, value: int)` from the steam built-ins.
def steam.p2p_set_global_config_value(enum: int, value: int):

// Call `steam.p2p_set_global_config_value(enum: int, value: float)` from the steam built-ins.
def steam.p2p_set_global_config_value(enum: int, value: float):

// set the debug level for networking output.
def steam.p2p_set_debug_output_level(level: int):

// get the debug networking output.
def steam.p2p_get_debug_output() -> [string]:

// create a new lobby that allows at most a given number of members; this lobby will be automatically joined. use lobby_get_created() to get the newly created lobby's steam id
def steam.lobby_create(max_members: int) -> int:

// create a new lobby of a given lobby type that allows at most a given number of members; this lobby will be automatically joined. use lobby_get_created() to get the newly created lobby's steam id
def steam.lobby_create(lobby_type: int, max_members: int) -> int:

// get the steam id of the most recently created lobby
def steam.lobby_get_created() -> int:

// join a lobby with the given steam id
def steam.lobby_join(steam_id: int) -> int:

// leave a lobby with the given steam id
def steam.lobby_leave(steam_id: int) -> int:

// mark a lobby as joinable; only works if you are the owner
def steam.lobby_set_joinable(steam_id: int, joinable: bool) -> int:

// get a list of the most recent lobby joined with lobby_create() or lobby_join()
def steam.lobby_get_joined() -> int:

// get a list of all of the lobbies that have been joined with lobby_create() or lobby_join()
def steam.lobby_get_all_joined() -> [int]:

// get the steam id of the owner of the given lobby
def steam.lobby_get_owner(steam_id: int) -> int:

// refresh data for a given lobby; it is not necessary to call this for any lobby that you have joined
def steam.lobby_request_data(steam_id: int) -> int:

// get the matching value for a given key stored on this lobby; if the key has not been set then the result is an empty string
def steam.lobby_get_data(steam_id: int, key: string) -> string:

// get all key-value pairs stored on this lobby
def steam.lobby_get_all_data(steam_id: int) -> [string], [string]:

// set a key-value pair for this lobby; only works if you are the owner
def steam.lobby_set_data(steam_id: int, key: string, value: string) -> int:

// delete a key-value pair for this lobby; only works if you are the owner
def steam.lobby_delete_data(steam_id: int, key: string) -> int:

// get the number of members in this lobby
def steam.lobby_get_num_members(steam_id: int) -> int:

// get the steam ids of all members in this lobby; only works if you have joined the lobby
def steam.lobby_get_members(steam_id: int) -> [int]:

// add a numerical filter for the next lobby request
def steam.lobby_request_add_numerical_filter(key: string, value: int, cmp: int) -> int:

// add a string filter for the next lobby request
def steam.lobby_request_add_string_filter(key: string, value: string, cmp: int) -> int:

// add a result count limit for the next lobby request
def steam.lobby_request_add_result_count_filter(count: int) -> int:

// request a list of lobbies that match the current set of filters; this function completes asynchronously, call lobby_request_is_ready() to determine when it is ready and lobby_request_get_lobbies() to get the results
def steam.lobby_request_list() -> int:

// clear the list of matched lobbies, so lobby_request_is_ready() returns false
def steam.lobby_request_list_reset():

// returns true when a call to lobby_request_list() has finished
def steam.lobby_request_is_ready() -> int:

// returns the list of matched lobbies when lobby_request_list() has finished
def steam.lobby_request_get_lobbies() -> [int]:

// get the game server associated with this lobby
def steam.lobby_get_game_server(lobby_id: int) -> int:

// set the game server associated with this lobby; only works if you are the owner
def steam.lobby_set_game_server(lobby_id: int, server_id: int) -> int:

// opens this game's steam workshop page in the steam overlay web browser, where the user can browse and (un)subscribe to content. Use workshop_sync() to get subscribed content into the game.
def steam.workshop_open_page():

// opens the steam workshop page of the given workshop item in the steam overlay, e.g. to let the user view content they just uploaded.
def steam.workshop_open_item_page(fileid: int):

// opens the steam workshop legal agreement page in the steam overlay. A user must accept this agreement (once) before workshop content they upload can become publicly visible, see workshop_upload_status().
def steam.workshop_open_legal_agreement():

// makes subscribed workshop content progress towards being downloaded, and copies each item's files into dest_dir (relative to the main write dir, or absolute) once its download completes. If own_subdirs is true, each item's files go into a subdirectory of dest_dir named after its workshop file id, otherwise all items' files are copied into dest_dir together. Files keep the names they were uploaded with either way (so with own_subdirs false, identically named files from different items overwrite each other). Call this regularly (e.g. once per frame, needs steam.update()) while you want content to come in. Returns a status: -1 = error copying files, 0 = all subscribed content is installed and copied (nothing left to do), 1 = downloads still in progress, 2 = done but some items failed to download. Second return value is the files copied by this call (full paths), so the game can pick up new/updated content the moment it arrives.
def steam.workshop_sync(dest_dir: string, own_subdirs: bool) -> int, [string]:

// starts uploading workshop content for the current app; this is async, poll workshop_upload_status() (with steam.update() running) for the result. content_folder (relative to the main write dir, or absolute) must contain exactly the file(s) making up this single workshop item, e.g. a staging folder the level editor saved the level file into; the original filenames inside it are preserved for downloaders (see workshop_sync()). title and description are user visible on the workshop. metadata is NOT user visible and may be empty; use it to store things the game may want to query later without downloading, e.g. the original filename or version info (max 5000 chars). changenote may be empty. preview_image optionally (empty = none) points to a jpg/png/gif under 1MB shown on the workshop page. Pass 0 as existing_fileid to publish a NEW item, or the file id of previously uploaded content to update it; an update first verifies the item is owned by the current steam user and fails otherwise (status -2). On a successful new upload, the game MUST store the file id returned by workshop_upload_status() alongside the content (e.g. in the level file or its own sidecar/registry) and pass it back in here when the user uploads a new version of the same content, since steam has no other way to know it's the same item. Empty title/description/metadata leave the existing values unchanged when updating. Returns false if the upload could not be started (e.g. one is already in progress).
def steam.workshop_upload_start(content_folder: string, title: string, description: string, metadata: string, changenote: string, preview_image: string, existing_fileid: int) -> int:

// gets the status of the upload started with workshop_upload_start(): 0 = no upload started, 1 = in progress, 2 = done succesfully, -1 = failed, -2 = failed because the existing item is owned by a different steam user. Further return values are: the workshop file id (once known, 0 before; on success the game must store this with the content, see workshop_upload_start()), whether the user still needs to accept the steam workshop legal agreement (if true, the item remains hidden until they do; send them there with workshop_open_legal_agreement() or workshop_open_item_page()), and upload progress as bytes processed and bytes total (both may be 0 in early stages).
def steam.workshop_upload_status() -> int, int, int, int, int:
