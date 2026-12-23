-- Returns the current value of the setting setting_name. If there is no such setting, current_setting throws an error unless missing_ok is supplied and is true (in which case NULL is returned). This function corresponds to the SQL command SHOW.
-- `current_setting('datestyle') → ISO, MDY`
CREATE FUNCTION current_setting( setting_name text [, missing_ok boolean ] ) RETURNS text;

-- Sets the parameter setting_name to new_value, and returns that value. If is_local is true, the new value will only apply during the current transaction. If you want the new value to apply for the rest of the current session, use false instead. This function corresponds to the SQL command SET.
-- `set_config('log_statement_stats', 'off', false) → off`
CREATE FUNCTION set_config( setting_name text, new_value text, is_local boolean ) RETURNS text;

-- Cancels the current query of the session whose backend process has the specified process ID. This is also allowed if the calling role is a member of the role whose backend is being canceled or the calling role has privileges of pg_signal_backend, however only superusers can cancel superuser backends. As an exception, roles with privileges of pg_signal_autovacuum_worker are permitted to cancel autovacuum worker processes, which are otherwise considered superuser backends.
CREATE FUNCTION pg_cancel_backend( pid integer ) RETURNS boolean;

-- Requests to log the memory contexts of the backend with the specified process ID. This function can send the request to backends and auxiliary processes except logger. These memory contexts will be logged at LOG message level. They will appear in the server log based on the log configuration set (see Section 19.8 for more information), but will not be sent to the client regardless of client_min_messages.
CREATE FUNCTION pg_log_backend_memory_contexts( pid integer ) RETURNS boolean;

-- Causes all processes of the PostgreSQL server to reload their configuration files. (This is initiated by sending a SIGHUP signal to the postmaster process, which in turn sends SIGHUP to each of its children.) You can use the pg_file_settings, pg_hba_file_rules and pg_ident_file_mappings views to check the configuration files for possible errors, before reloading.
CREATE FUNCTION pg_reload_conf() RETURNS boolean;

-- Signals the log-file manager to switch to a new output file immediately. This works only when the built-in log collector is running, since otherwise there is no log-file manager subprocess.
CREATE FUNCTION pg_rotate_logfile() RETURNS boolean;

-- Terminates the session whose backend process has the specified process ID. This is also allowed if the calling role is a member of the role whose backend is being terminated or the calling role has privileges of pg_signal_backend, however only superusers can terminate superuser backends. As an exception, roles with privileges of pg_signal_autovacuum_worker are permitted to terminate autovacuum worker processes, which are otherwise considered superuser backends.
CREATE FUNCTION pg_terminate_backend( pid integer, timeout bigint DEFAULT 0 ) RETURNS boolean;

-- Creates a named marker record in the write-ahead log that can later be used as a recovery target, and returns the corresponding write-ahead log location. The given name can then be used with recovery_target_name to specify the point up to which recovery will proceed. Avoid creating multiple restore points with the same name, since recovery will stop at the first one whose name matches the recovery target.
CREATE FUNCTION pg_create_restore_point( name text ) RETURNS pg_lsn;

-- Returns the current write-ahead log flush location (see notes below).
CREATE FUNCTION pg_current_wal_flush_lsn() RETURNS pg_lsn;

-- Returns the current write-ahead log insert location (see notes below).
CREATE FUNCTION pg_current_wal_insert_lsn() RETURNS pg_lsn;

-- Returns the current write-ahead log write location (see notes below).
CREATE FUNCTION pg_current_wal_lsn() RETURNS pg_lsn;

-- Prepares the server to begin an on-line backup. The only required parameter is an arbitrary user-defined label for the backup. (Typically this would be the name under which the backup dump file will be stored.) If the optional second parameter is given as true, it specifies executing pg_backup_start as quickly as possible. This forces a fast checkpoint which will cause a spike in I/O operations, slowing any concurrently executing queries.
CREATE FUNCTION pg_backup_start( label text [, fast boolean ] ) RETURNS pg_lsn;

-- Finishes performing an on-line backup. The desired contents of the backup label file and the tablespace map file are returned as part of the result of the function and must be written to files in the backup area. These files must not be written to the live data directory (doing so will cause PostgreSQL to fail to restart in the event of a crash).
CREATE FUNCTION pg_backup_stop( [wait_for_archive boolean ] ) RETURNS record ( lsn pg_lsn, labelfile text, spcmapfile text );

-- Forces the server to switch to a new write-ahead log file, which allows the current file to be archived (assuming you are using continuous archiving). The result is the ending write-ahead log location plus 1 within the just-completed write-ahead log file. If there has been no write-ahead log activity since the last write-ahead log switch, pg_switch_wal does nothing and returns the start location of the write-ahead log file currently in use.
CREATE FUNCTION pg_switch_wal() RETURNS pg_lsn;

-- Converts a write-ahead log location to the name of the WAL file holding that location.
CREATE FUNCTION pg_walfile_name( lsn pg_lsn ) RETURNS text;

-- Converts a write-ahead log location to a WAL file name and byte offset within that file.
CREATE FUNCTION pg_walfile_name_offset( lsn pg_lsn ) RETURNS record ( file_name text, file_offset integer );

-- Extracts the sequence number and timeline ID from a WAL file name.
CREATE FUNCTION pg_split_walfile_name( file_name text ) RETURNS record ( segment_number numeric, timeline_id bigint );

-- Calculates the difference in bytes (lsn1 - lsn2) between two write-ahead log locations. This can be used with pg_stat_replication or some of the functions shown in Table 9.98 to get the replication lag.
CREATE FUNCTION pg_wal_lsn_diff( lsn1 pg_lsn, lsn2 pg_lsn ) RETURNS numeric;

-- Returns true if recovery is still in progress.
CREATE FUNCTION pg_is_in_recovery() RETURNS boolean;

-- Returns the last write-ahead log location that has been received and synced to disk by streaming replication. While streaming replication is in progress this will increase monotonically. If recovery has completed then this will remain static at the location of the last WAL record received and synced to disk during recovery. If streaming replication is disabled, or if it has not yet started, the function returns NULL.
CREATE FUNCTION pg_last_wal_receive_lsn() RETURNS pg_lsn;

-- Returns the last write-ahead log location that has been replayed during recovery. If recovery is still in progress this will increase monotonically. If recovery has completed then this will remain static at the location of the last WAL record applied during recovery. When the server has been started normally without recovery, the function returns NULL.
CREATE FUNCTION pg_last_wal_replay_lsn() RETURNS pg_lsn;

-- Returns the time stamp of the last transaction replayed during recovery. This is the time at which the commit or abort WAL record for that transaction was generated on the primary. If no transactions have been replayed during recovery, the function returns NULL. Otherwise, if recovery is still in progress this will increase monotonically. If recovery has completed then this will remain static at the time of the last transaction applied during recovery. When the server has been started normally without recovery, the function returns NULL.
CREATE FUNCTION pg_last_xact_replay_timestamp() RETURNS timestamp with time zone;

-- Returns the currently-loaded WAL resource managers in the system. The column rm_builtin indicates whether it's a built-in resource manager, or a custom resource manager loaded by an extension.
CREATE FUNCTION pg_get_wal_resource_managers() RETURNS setof record ( rm_id integer, rm_name text, rm_builtin boolean );

-- Returns true if recovery pause is requested.
CREATE FUNCTION pg_is_wal_replay_paused() RETURNS boolean;

-- Returns recovery pause state. The return values are not paused if pause is not requested, pause requested if pause is requested but recovery is not yet paused, and paused if the recovery is actually paused.
CREATE FUNCTION pg_get_wal_replay_pause_state() RETURNS text;

-- Promotes a standby server to primary status. With wait set to true (the default), the function waits until promotion is completed or wait_seconds seconds have passed, and returns true if promotion is successful and false otherwise. If wait is set to false, the function returns true immediately after sending a SIGUSR1 signal to the postmaster to trigger promotion.
CREATE FUNCTION pg_promote( wait boolean DEFAULT true, wait_seconds integer DEFAULT 60 ) RETURNS boolean;

-- Request to pause recovery. A request doesn't mean that recovery stops right away. If you want a guarantee that recovery is actually paused, you need to check for the recovery pause state returned by pg_get_wal_replay_pause_state(). Note that pg_is_wal_replay_paused() returns whether a request is made. While recovery is paused, no further database changes are applied. If hot standby is active, all new queries will see the same consistent snapshot of the database, and no further query conflicts will be generated until recovery is resumed.
CREATE FUNCTION pg_wal_replay_pause() RETURNS void;

-- Restarts recovery if it was paused.
CREATE FUNCTION pg_wal_replay_resume() RETURNS void;

-- Saves the transaction's current snapshot and returns a text string identifying the snapshot. This string must be passed (outside the database) to clients that want to import the snapshot. The snapshot is available for import only until the end of the transaction that exported it.
CREATE FUNCTION pg_export_snapshot() RETURNS text;

-- Take a snapshot of running transactions and write it to WAL, without having to wait for bgwriter or checkpointer to log one. This is useful for logical decoding on standby, as logical slot creation has to wait until such a record is replayed on the standby.
CREATE FUNCTION pg_log_standby_snapshot() RETURNS pg_lsn;

-- Creates a new physical replication slot named slot_name. 
CREATE FUNCTION pg_create_physical_replication_slot( slot_name name [, immediately_reserve boolean, temporary boolean ] ) RETURNS record ( slot_name name, lsn pg_lsn );

-- Drops the physical or logical replication slot named slot_name. Same as replication protocol command DROP_REPLICATION_SLOT.
CREATE FUNCTION pg_drop_replication_slot( slot_name name ) RETURNS void;

-- Creates a new logical (decoding) replication slot named slot_name using the output plugin plugin. 
CREATE FUNCTION pg_create_logical_replication_slot( slot_name name, plugin name [, temporary boolean, twophase boolean, failover boolean ] ) RETURNS record ( slot_name name, lsn pg_lsn );

-- Copies an existing physical replication slot named src_slot_name to a physical replication slot named dst_slot_name. The new slot name cannot be pg_conflict_detection, as it is reserved for the conflict detection. The copied physical slot starts to reserve WAL from the same LSN as the source slot. temporary is optional. If temporary is omitted, the same value as the source slot is used. Copy of an invalidated slot is not allowed.
CREATE FUNCTION pg_copy_physical_replication_slot( src_slot_name name, dst_slot_name name [, temporary boolean ] ) RETURNS record ( slot_name name, lsn pg_lsn );

-- Copies an existing logical replication slot named src_slot_name to a logical replication slot named dst_slot_name, optionally changing the output plugin and persistence. 
CREATE FUNCTION pg_copy_logical_replication_slot( src_slot_name name, dst_slot_name name [, temporary boolean [, plugin name ]] ) RETURNS record ( slot_name name, lsn pg_lsn );

-- Returns changes in the slot slot_name, starting from the point from which changes have been consumed last. 
CREATE FUNCTION pg_logical_slot_get_changes( slot_name name, upto_lsn pg_lsn, upto_nchanges integer, VARIADIC options text[] ) RETURNS setof record ( lsn pg_lsn, xid xid, data text );

-- Behaves just like the pg_logical_slot_get_changes() function, except that changes are not consumed; that is, they will be returned again on future calls.
CREATE FUNCTION pg_logical_slot_peek_changes( slot_name name, upto_lsn pg_lsn, upto_nchanges integer, VARIADIC options text[] ) RETURNS setof record ( lsn pg_lsn, xid xid, data text );

-- Behaves just like the pg_logical_slot_get_changes() function, except that changes are returned as bytea.
CREATE FUNCTION pg_logical_slot_get_binary_changes( slot_name name, upto_lsn pg_lsn, upto_nchanges integer, VARIADIC options text[] ) RETURNS setof record ( lsn pg_lsn, xid xid, data bytea );

-- Behaves just like the pg_logical_slot_peek_changes() function, except that changes are returned as bytea.
CREATE FUNCTION pg_logical_slot_peek_binary_changes( slot_name name, upto_lsn pg_lsn, upto_nchanges integer, VARIADIC options text[] ) RETURNS setof record ( lsn pg_lsn, xid xid, data bytea );

-- Advances the current confirmed position of a replication slot named slot_name. 
CREATE FUNCTION pg_replication_slot_advance( slot_name name, upto_lsn pg_lsn ) RETURNS record ( slot_name name, end_lsn pg_lsn );

-- Creates a replication origin with the given external name, and returns the internal ID assigned to it. The name must be no longer than 512 bytes.
CREATE FUNCTION pg_replication_origin_create( node_name text ) RETURNS oid;

-- Deletes a previously-created replication origin, including any associated replay progress.
CREATE FUNCTION pg_replication_origin_drop( node_name text ) RETURNS void;

-- Looks up a replication origin by name and returns the internal ID. If no such replication origin is found, NULL is returned.
CREATE FUNCTION pg_replication_origin_oid( node_name text ) RETURNS oid;

-- Marks the current session as replaying from the given origin, allowing replay progress to be tracked. Can only be used if no origin is currently selected. Use pg_replication_origin_session_reset to undo. If multiple processes can safely use the same replication origin (for example, parallel apply processes), the optional pid parameter can be used to specify the process ID of the first process. The first process must provide pid equals to 0 and the other processes that share the same replication origin should provide the process ID of the first process.
CREATE FUNCTION pg_replication_origin_session_setup( node_name text [, pid integer DEFAULT 0] ) RETURNS void;

-- Cancels the effects of pg_replication_origin_session_setup().
CREATE FUNCTION pg_replication_origin_session_reset() RETURNS void;

-- Returns true if a replication origin has been selected in the current session.
CREATE FUNCTION pg_replication_origin_session_is_setup() RETURNS boolean;

-- Returns the replay location for the replication origin selected in the current session. The parameter flush determines whether the corresponding local transaction will be guaranteed to have been flushed to disk or not.
CREATE FUNCTION pg_replication_origin_session_progress( flush boolean ) RETURNS pg_lsn;

-- Marks the current transaction as replaying a transaction that has committed at the given LSN and timestamp. Can only be called when a replication origin has been selected using pg_replication_origin_session_setup.
CREATE FUNCTION pg_replication_origin_xact_setup( origin_lsn pg_lsn, origin_timestamp timestamp with time zone ) RETURNS void;

-- Cancels the effects of pg_replication_origin_xact_setup().
CREATE FUNCTION pg_replication_origin_xact_reset() RETURNS void;

-- Sets replication progress for the given node to the given location. This is primarily useful for setting up the initial location, or setting a new location after configuration changes and similar. Be aware that careless use of this function can lead to inconsistently replicated data.
CREATE FUNCTION pg_replication_origin_advance( node_name text, lsn pg_lsn ) RETURNS void;

-- Returns the replay location for the given replication origin. The parameter flush determines whether the corresponding local transaction will be guaranteed to have been flushed to disk or not.
CREATE FUNCTION pg_replication_origin_progress( node_name text, flush boolean ) RETURNS pg_lsn;

-- Emits a logical decoding message. 
CREATE FUNCTION pg_logical_emit_message( transactional boolean, prefix text, message text [, flush boolean DEFAULT false] ) RETURNS pg_lsn;

-- Emits a logical decoding message. 
CREATE FUNCTION pg_logical_emit_message( transactional boolean, prefix text, message bytea [, flush boolean DEFAULT false] ) RETURNS pg_lsn;

-- Synchronize the logical failover replication slots from the primary server to the standby server. 
CREATE FUNCTION pg_sync_replication_slots() RETURNS void;

-- Shows the number of bytes used to store any individual data value. If applied directly to a table column value, this reflects any compression that was done.
CREATE FUNCTION pg_column_size( "any" ) RETURNS integer;

-- Shows the compression algorithm that was used to compress an individual variable-length value. Returns NULL if the value is not compressed.
CREATE FUNCTION pg_column_compression( "any" ) RETURNS text;

-- Shows the chunk_id of an on-disk TOASTed value. Returns NULL if the value is un-TOASTed or not on-disk. See Section 66.2 for more information about TOAST.
CREATE FUNCTION pg_column_toast_chunk_id( "any" ) RETURNS oid;

-- Computes the total disk space used by the database with the specified name or OID. To use this function, you must have CONNECT privilege on the specified database (which is granted by default) or have privileges of the pg_read_all_stats role. Throws an error if the database does not exist.
CREATE FUNCTION pg_database_size( name ) RETURNS bigint;

-- Computes the total disk space used by the database with the specified name or OID. To use this function, you must have CONNECT privilege on the specified database (which is granted by default) or have privileges of the pg_read_all_stats role. Throws an error if the database does not exist.
CREATE FUNCTION pg_database_size( oid ) RETURNS bigint;

-- Computes the total disk space used by indexes attached to the specified table.
CREATE FUNCTION pg_indexes_size( regclass ) RETURNS bigint;

-- Computes the disk space used by one “fork” of the specified relation. (Note that for most purposes it is more convenient to use the higher-level functions pg_total_relation_size or pg_table_size, which sum the sizes of all forks.) With one argument, this returns the size of the main data fork of the relation. The second argument can be provided to specify which fork to examine:
CREATE FUNCTION pg_relation_size( relation regclass [, fork text ] ) RETURNS bigint;

-- Converts a size in human-readable format (as returned by pg_size_pretty) into bytes. Valid units are bytes, B, kB, MB, GB, TB, and PB.
CREATE FUNCTION pg_size_bytes( text ) RETURNS bigint;

-- Converts a size in bytes into a more easily human-readable format with size units (bytes, kB, MB, GB, TB, or PB as appropriate). Note that the units are powers of 2 rather than powers of 10, so 1kB is 1024 bytes, 1MB is 10242 = 1048576 bytes, and so on.
CREATE FUNCTION pg_size_pretty( bigint ) RETURNS text;

-- Converts a size in bytes into a more easily human-readable format with size units (bytes, kB, MB, GB, TB, or PB as appropriate). Note that the units are powers of 2 rather than powers of 10, so 1kB is 1024 bytes, 1MB is 10242 = 1048576 bytes, and so on.
CREATE FUNCTION pg_size_pretty( numeric ) RETURNS text;

-- Computes the disk space used by the specified table, excluding indexes (but including its TOAST table if any, free space map, and visibility map).
CREATE FUNCTION pg_table_size( regclass ) RETURNS bigint;

-- Computes the total disk space used in the tablespace with the specified name or OID. To use this function, you must have CREATE privilege on the specified tablespace or have privileges of the pg_read_all_stats role, unless it is the default tablespace for the current database. Throws an error if the tablespace does not exist.
CREATE FUNCTION pg_tablespace_size( name ) RETURNS bigint;

-- Computes the total disk space used in the tablespace with the specified name or OID. To use this function, you must have CREATE privilege on the specified tablespace or have privileges of the pg_read_all_stats role, unless it is the default tablespace for the current database. Throws an error if the tablespace does not exist.
CREATE FUNCTION pg_tablespace_size( oid ) RETURNS bigint;

-- Computes the total disk space used by the specified table, including all indexes and TOAST data. The result is equivalent to pg_table_size + pg_indexes_size.
CREATE FUNCTION pg_total_relation_size( regclass ) RETURNS bigint;

-- Returns the “filenode” number currently assigned to the specified relation. The filenode is the base component of the file name(s) used for the relation (see Section 66.1 for more information). For most relations the result is the same as pg_class.relfilenode, but for certain system catalogs relfilenode is zero and this function must be used to get the correct value. The function returns NULL if passed a relation that does not have storage, such as a view.
CREATE FUNCTION pg_relation_filenode( relation regclass ) RETURNS oid;

-- Returns the entire file path name (relative to the database cluster's data directory, PGDATA) of the relation.
CREATE FUNCTION pg_relation_filepath( relation regclass ) RETURNS text;

-- Returns a relation's OID given the tablespace OID and filenode it is stored under. This is essentially the inverse mapping of pg_relation_filepath. For a relation in the database's default tablespace, the tablespace can be specified as zero. Returns NULL if no relation in the current database is associated with the given values, or if dealing with a temporary relation.
CREATE FUNCTION pg_filenode_relation( tablespace oid, filenode oid ) RETURNS regclass;

-- Returns the actual version of the collation object as it is currently installed in the operating system. If this is different from the value in pg_collation.collversion, then objects depending on the collation might need to be rebuilt. See also ALTER COLLATION.
CREATE FUNCTION pg_collation_actual_version( oid ) RETURNS text;

-- Returns the actual version of the database's collation as it is currently installed in the operating system. If this is different from the value in pg_database.datcollversion, then objects depending on the collation might need to be rebuilt. See also ALTER DATABASE.
CREATE FUNCTION pg_database_collation_actual_version( oid ) RETURNS text;

-- Adds collations to the system catalog pg_collation based on all the locales it finds in the operating system. 
CREATE FUNCTION pg_import_system_collations( schema regnamespace ) RETURNS integer;

-- Updates table-level statistics. Ordinarily, these statistics are collected automatically or updated as a part of VACUUM or ANALYZE, so it's not necessary to call this function. However, it is useful after a restore to enable the optimizer to choose better plans if ANALYZE has not been run yet.
CREATE FUNCTION pg_restore_relation_stats( VARIADIC kwargs "any" ) RETURNS boolean;

-- Clears table-level statistics for the given relation, as though the table was newly created.
CREATE FUNCTION pg_clear_relation_stats( schemaname text, relname text ) RETURNS void;

-- Creates or updates column-level statistics. Ordinarily, these statistics are collected automatically or updated as a part of VACUUM or ANALYZE, so it's not necessary to call this function. However, it is useful after a restore to enable the optimizer to choose better plans if ANALYZE has not been run yet.
CREATE FUNCTION pg_restore_attribute_stats( VARIADIC kwargs "any" ) RETURNS boolean;

-- Clears column-level statistics for the given relation and attribute, as though the table was newly created.
CREATE FUNCTION pg_clear_attribute_stats( schemaname text, relname text, attname text, inherited boolean ) RETURNS void;

-- Creates or updates statistics for statistics objects. Ordinarily, these statistics are collected automatically or updated as a part of VACUUM or ANALYZE, so it's not necessary to call this function. However, it is useful after a restore to enable the optimizer to choose better plans if ANALYZE has not been run yet.
CREATE FUNCTION pg_restore_extended_stats( VARIADIC kwargs "any" ) RETURNS boolean;

-- Clears data of an extended statistics object, as though the object was newly-created. The required arguments are schemaname and relname to specify the schema and table name of the relation whose statistics are cleared, as well as statistics_schemaname and statistics_name to specify the schema and extended statistics name of the extended statistics object to clear.
CREATE FUNCTION pg_clear_extended_stats( schemaname name, relname name, statistics_schemaname name, statistics_name name, inherited boolean ) RETURNS void;

-- Lists the tables or indexes in the partition tree of the given partitioned table or partitioned index, with one row for each partition. Information provided includes the OID of the partition, the OID of its immediate parent, a boolean value telling if the partition is a leaf, and an integer telling its level in the hierarchy. The level value is 0 for the input table or index, 1 for its immediate child partitions, 2 for their partitions, and so on. Returns no rows if the relation does not exist or is not a partition or partitioned table.
CREATE FUNCTION pg_partition_tree( regclass ) RETURNS setof record ( relid regclass, parentrelid regclass, isleaf boolean, level integer );

-- Lists the ancestor relations of the given partition, including the relation itself. Returns no rows if the relation does not exist or is not a partition or partitioned table.
CREATE FUNCTION pg_partition_ancestors( regclass ) RETURNS setof regclass;

-- Returns the top-most parent of the partition tree to which the given relation belongs. Returns NULL if the relation does not exist or is not a partition or partitioned table.
CREATE FUNCTION pg_partition_root( regclass ) RETURNS regclass;

-- Scans the specified BRIN index to find page ranges in the base table that are not currently summarized by the index; for any such range it creates a new summary index tuple by scanning those table pages. Returns the number of new page range summaries that were inserted into the index.
CREATE FUNCTION brin_summarize_new_values( index regclass ) RETURNS integer;

-- Summarizes the page range covering the given block, if not already summarized. This is like brin_summarize_new_values except that it only processes the page range that covers the given table block number.
CREATE FUNCTION brin_summarize_range( index regclass, blockNumber bigint ) RETURNS integer;

-- Removes the BRIN index tuple that summarizes the page range covering the given table block, if there is one.
CREATE FUNCTION brin_desummarize_range( index regclass, blockNumber bigint ) RETURNS void;

-- Cleans up the “pending” list of the specified GIN index by moving entries in it, in bulk, to the main GIN data structure. Returns the number of pages removed from the pending list. If the argument is a GIN index built with the fastupdate option disabled, no cleanup happens and the result is zero, because the index doesn't have a pending list. See Section 65.4.4.1 and Section 65.4.5 for details about the pending list and fastupdate option.
CREATE FUNCTION gin_clean_pending_list( index regclass ) RETURNS bigint;

-- Returns the names of all files (and directories and other special files) in the specified directory. The include_dot_dirs parameter indicates whether “.” and “..” are to be included in the result set; the default is to exclude them. Including them can be useful when missing_ok is true, to distinguish an empty directory from a non-existent directory.
CREATE FUNCTION pg_ls_dir( dirname text [, missing_ok boolean, include_dot_dirs boolean ] ) RETURNS setof text;

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's log directory. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_logdir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's write-ahead log (WAL) directory. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_waldir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's pg_logical/mappings directory. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_logicalmapdir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's pg_logical/snapshots directory. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_logicalsnapdir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's pg_replslot/slot_name directory, where slot_name is the name of the replication slot provided as input of the function. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_replslotdir( slot_name text ) RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's WAL summaries directory (pg_wal/summaries). Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_summariesdir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the server's WAL archive status directory (pg_wal/archive_status). Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_archive_statusdir() RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns the name, size, and last modification time (mtime) of each ordinary file in the temporary file directory for the specified tablespace. If tablespace is not provided, the pg_default tablespace is examined. Filenames beginning with a dot, directories, and other special files are excluded.
CREATE FUNCTION pg_ls_tmpdir( [ tablespace oid ] ) RETURNS setof record ( name text, size bigint, modification timestamp with time zone );

-- Returns all or part of a text file, starting at the given byte offset, returning at most length bytes (less if the end of file is reached first). If offset is negative, it is relative to the end of the file. If offset and length are omitted, the entire file is returned. The bytes read from the file are interpreted as a string in the database's encoding; an error is thrown if they are not valid in that encoding.
CREATE FUNCTION pg_read_file( filename text [, offset bigint, length bigint ] [, missing_ok boolean ] ) RETURNS text;

-- Returns all or part of a file. This function is identical to pg_read_file except that it can read arbitrary binary data, returning the result as bytea not text; accordingly, no encoding checks are performed.
CREATE FUNCTION pg_read_binary_file( filename text [, offset bigint, length bigint ] [, missing_ok boolean ] ) RETURNS bytea;

-- Returns a record containing the file's size, last access time stamp, last modification time stamp, last file status change time stamp (Unix platforms only), file creation time stamp (Windows only), and a flag indicating if it is a directory.
CREATE FUNCTION pg_stat_file( filename text [, missing_ok boolean ] ) RETURNS record ( size bigint, access timestamp with time zone, modification timestamp with time zone, change timestamp with time zone, creation timestamp with time zone, isdir boolean );

-- Obtains an exclusive session-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_lock( key bigint ) RETURNS void;

-- Obtains an exclusive session-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_lock( key1 integer, key2 integer ) RETURNS void;

-- Obtains a shared session-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_lock_shared( key bigint ) RETURNS void;

-- Obtains a shared session-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_lock_shared( key1 integer, key2 integer ) RETURNS void;

-- Releases a previously-acquired exclusive session-level advisory lock. Returns true if the lock is successfully released. If the lock was not held, false is returned, and in addition, an SQL warning will be reported by the server.
CREATE FUNCTION pg_advisory_unlock( key bigint ) RETURNS boolean;

-- Releases a previously-acquired exclusive session-level advisory lock. Returns true if the lock is successfully released. If the lock was not held, false is returned, and in addition, an SQL warning will be reported by the server.
CREATE FUNCTION pg_advisory_unlock( key1 integer, key2 integer ) RETURNS boolean;

-- Releases all session-level advisory locks held by the current session. (This function is implicitly invoked at session end, even if the client disconnects ungracefully.)
CREATE FUNCTION pg_advisory_unlock_all() RETURNS void;

-- Releases a previously-acquired shared session-level advisory lock. Returns true if the lock is successfully released. If the lock was not held, false is returned, and in addition, an SQL warning will be reported by the server.
CREATE FUNCTION pg_advisory_unlock_shared( key bigint ) RETURNS boolean;

-- Releases a previously-acquired shared session-level advisory lock. Returns true if the lock is successfully released. If the lock was not held, false is returned, and in addition, an SQL warning will be reported by the server.
CREATE FUNCTION pg_advisory_unlock_shared( key1 integer, key2 integer ) RETURNS boolean;

-- Obtains an exclusive transaction-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_xact_lock( key bigint ) RETURNS void;

-- Obtains an exclusive transaction-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_xact_lock( key1 integer, key2 integer ) RETURNS void;

-- Obtains a shared transaction-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_xact_lock_shared( key bigint ) RETURNS void;

-- Obtains a shared transaction-level advisory lock, waiting if necessary.
CREATE FUNCTION pg_advisory_xact_lock_shared( key1 integer, key2 integer ) RETURNS void;

-- Obtains an exclusive session-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_lock( key bigint ) RETURNS boolean;

-- Obtains an exclusive session-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_lock( key1 integer, key2 integer ) RETURNS boolean;

-- Obtains a shared session-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_lock_shared( key bigint ) RETURNS boolean;

-- Obtains a shared session-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_lock_shared( key1 integer, key2 integer ) RETURNS boolean;

-- Obtains an exclusive transaction-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_xact_lock( key bigint ) RETURNS boolean;

-- Obtains an exclusive transaction-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_xact_lock( key1 integer, key2 integer ) RETURNS boolean;

-- Obtains a shared transaction-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_xact_lock_shared( key bigint ) RETURNS boolean;

-- Obtains a shared transaction-level advisory lock if available. This will either obtain the lock immediately and return true, or return false without waiting if the lock cannot be acquired immediately.
CREATE FUNCTION pg_try_advisory_xact_lock_shared( key1 integer, key2 integer ) RETURNS boolean;
