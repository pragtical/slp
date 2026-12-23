-- Returns the name of the current database. (Databases are called “catalogs” in the SQL standard, so current_catalog is the standard's spelling.)
CREATE FUNCTION current_database() RETURNS name;

-- Returns the text of the currently executing query, as submitted by the client (which might contain more than one statement).
CREATE FUNCTION current_query() RETURNS text;

-- Returns the name of the schema that is first in the search path (or a null value if the search path is empty). This is the schema that will be used for any tables or other named objects that are created without specifying a target schema.
CREATE FUNCTION current_schema() RETURNS name;

-- Returns an array of the names of all schemas presently in the effective search path, in their priority order. (Items in the current search_path setting that do not correspond to existing, searchable schemas are omitted.) If the Boolean argument is true, then implicitly-searched system schemas such as pg_catalog are included in the result.
CREATE FUNCTION current_schemas( include_implicit boolean ) RETURNS name[];

-- Returns the IP address of the current client, or NULL if the current connection is via a Unix-domain socket.
CREATE FUNCTION inet_client_addr() RETURNS inet;

-- Returns the IP port number of the current client, or NULL if the current connection is via a Unix-domain socket.
CREATE FUNCTION inet_client_port() RETURNS integer;

-- Returns the IP address on which the server accepted the current connection, or NULL if the current connection is via a Unix-domain socket.
CREATE FUNCTION inet_server_addr() RETURNS inet;

-- Returns the IP port number on which the server accepted the current connection, or NULL if the current connection is via a Unix-domain socket.
CREATE FUNCTION inet_server_port() RETURNS integer;

-- Returns the process ID of the server process attached to the current session.
CREATE FUNCTION pg_backend_pid() RETURNS integer;

-- Returns an array of the process ID(s) of the sessions that are blocking the server process with the specified process ID from acquiring a lock, or an empty array if there is no such server process or it is not blocked.
CREATE FUNCTION pg_blocking_pids( integer ) RETURNS integer[];

-- Returns the time when the server configuration files were last loaded. If the current session was alive at the time, this will be the time when the session itself re-read the configuration files (so the reading will vary a little in different sessions). Otherwise it is the time when the postmaster process re-read the configuration files.
CREATE FUNCTION pg_conf_load_time() RETURNS timestamp with time zone;

-- Returns the path name of the log file currently in use by the logging collector. 
CREATE FUNCTION pg_current_logfile( [ text ] ) RETURNS text;

-- Returns a list of the loadable modules that are loaded into the current server session. The module_name and version fields are NULL unless the module author supplied values for them using the PG_MODULE_MAGIC_EXT macro. The file_name field gives the file name of the module (shared library).
CREATE FUNCTION pg_get_loaded_modules() RETURNS setof record ( module_name text, version text, file_name text );

-- Returns the OID of the current session's temporary schema, or zero if it has none (because it has not created any temporary tables).
CREATE FUNCTION pg_my_temp_schema() RETURNS oid;

-- Returns true if the given OID is the OID of another session's temporary schema. (This can be useful, for example, to exclude other sessions' temporary tables from a catalog display.)
CREATE FUNCTION pg_is_other_temp_schema( oid ) RETURNS boolean;

-- Returns true if a JIT compiler extension is available (see Chapter 30) and the jit configuration parameter is set to on.
CREATE FUNCTION pg_jit_available() RETURNS boolean;

-- Returns true if the server has been compiled with NUMA support.
CREATE FUNCTION pg_numa_available() RETURNS boolean;

-- Returns the set of names of asynchronous notification channels that the current session is listening to.
CREATE FUNCTION pg_listening_channels() RETURNS setof text;

-- Returns the fraction (0–1) of the asynchronous notification queue's maximum size that is currently occupied by notifications that are waiting to be processed. See LISTEN and NOTIFY for more information.
CREATE FUNCTION pg_notification_queue_usage() RETURNS double precision;

-- Returns the time when the server started.
CREATE FUNCTION pg_postmaster_start_time() RETURNS timestamp with time zone;

-- Returns an array of the process ID(s) of the sessions that are blocking the server process with the specified process ID from acquiring a safe snapshot, or an empty array if there is no such server process or it is not blocked.
CREATE FUNCTION pg_safe_snapshot_blocking_pids( integer ) RETURNS integer[];

-- Returns the current nesting level of PostgreSQL triggers (0 if not called, directly or indirectly, from inside a trigger).
CREATE FUNCTION pg_trigger_depth() RETURNS integer;

-- Does user have privilege for any column of table? This succeeds either if the privilege is held for the whole table, or if there is a column-level grant of the privilege for at least one column. Allowable privilege types are SELECT, INSERT, UPDATE, and REFERENCES.
CREATE FUNCTION has_any_column_privilege( [ user name or oid, ] table text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for the specified table column? This succeeds either if the privilege is held for the whole table, or if there is a column-level grant of the privilege for the column. The column can be specified by name or by attribute number (pg_attribute.attnum). Allowable privilege types are SELECT, INSERT, UPDATE, and REFERENCES.
CREATE FUNCTION has_column_privilege( [ user name or oid, ] table text or oid, column text or smallint, privilege text ) RETURNS boolean;

-- Does user have privilege for database? Allowable privilege types are CREATE, CONNECT, TEMPORARY, and TEMP (which is equivalent to TEMPORARY).
CREATE FUNCTION has_database_privilege( [ user name or oid, ] database text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for foreign-data wrapper? The only allowable privilege type is USAGE.
CREATE FUNCTION has_foreign_data_wrapper_privilege( [ user name or oid, ] fdw text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for function? The only allowable privilege type is EXECUTE.
CREATE FUNCTION has_function_privilege( [ user name or oid, ] function text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for language? The only allowable privilege type is USAGE.
CREATE FUNCTION has_language_privilege( [ user name or oid, ] language text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for large object? Allowable privilege types are SELECT and UPDATE.
CREATE FUNCTION has_largeobject_privilege( [ user name or oid, ] largeobject oid, privilege text ) RETURNS boolean;

-- Does user have privilege for configuration parameter? The parameter name is case-insensitive. Allowable privilege types are SET and ALTER SYSTEM.
CREATE FUNCTION has_parameter_privilege( [ user name or oid, ] parameter text, privilege text ) RETURNS boolean;

-- Does user have privilege for schema? Allowable privilege types are CREATE and USAGE.
CREATE FUNCTION has_schema_privilege( [ user name or oid, ] schema text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for sequence? Allowable privilege types are USAGE, SELECT, and UPDATE.
CREATE FUNCTION has_sequence_privilege( [ user name or oid, ] sequence text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for foreign server? The only allowable privilege type is USAGE.
CREATE FUNCTION has_server_privilege( [ user name or oid, ] server text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for table? Allowable privilege types are SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER, and MAINTAIN.
CREATE FUNCTION has_table_privilege( [ user name or oid, ] table text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for tablespace? The only allowable privilege type is CREATE.
CREATE FUNCTION has_tablespace_privilege( [ user name or oid, ] tablespace text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for data type? The only allowable privilege type is USAGE. When specifying a type by name rather than by OID, the allowed input is the same as for the regtype data type (see Section 8.19).
CREATE FUNCTION has_type_privilege( [ user name or oid, ] type text or oid, privilege text ) RETURNS boolean;

-- Does user have privilege for role? Allowable privilege types are MEMBER, USAGE, and SET. 
CREATE FUNCTION pg_has_role( [ user name or oid, ] role text or oid, privilege text ) RETURNS boolean;

-- Is row-level security active for the specified table in the context of the current user and current environment?
CREATE FUNCTION row_security_active( table text or oid ) RETURNS boolean;

-- Constructs an aclitem array holding the default access privileges for an object of type type belonging to the role with OID ownerId. 
CREATE FUNCTION acldefault( type "char", ownerId oid ) RETURNS aclitem[];

-- Returns the aclitem array as a set of rows. If the grantee is the pseudo-role PUBLIC, it is represented by zero in the grantee column. Each granted privilege is represented as SELECT, INSERT, etc (see Table 5.1 for a full list). Note that each privilege is broken out as a separate row, so only one keyword appears in the privilege_type column.
CREATE FUNCTION aclexplode( aclitem[] ) RETURNS setof record ( grantor oid, grantee oid, privilege_type text, is_grantable boolean );

-- Constructs an aclitem with the given properties. privileges is a comma-separated list of privilege names such as SELECT, INSERT, etc, all of which are set in the result. (Case of the privilege string is not significant, and extra whitespace is allowed between but not within privilege names.)
CREATE FUNCTION makeaclitem( grantee oid, grantor oid, privileges text, is_grantable boolean ) RETURNS aclitem;

-- Is collation visible in search path?
CREATE FUNCTION pg_collation_is_visible( collation oid ) RETURNS boolean;

-- Is conversion visible in search path?
CREATE FUNCTION pg_conversion_is_visible( conversion oid ) RETURNS boolean;

-- Is function visible in search path? (This also works for procedures and aggregates.)
CREATE FUNCTION pg_function_is_visible( function oid ) RETURNS boolean;

-- Is operator class visible in search path?
CREATE FUNCTION pg_opclass_is_visible( opclass oid ) RETURNS boolean;

-- Is operator visible in search path?
CREATE FUNCTION pg_operator_is_visible( operator oid ) RETURNS boolean;

-- Is operator family visible in search path?
CREATE FUNCTION pg_opfamily_is_visible( opclass oid ) RETURNS boolean;

-- Is statistics object visible in search path?
CREATE FUNCTION pg_statistics_obj_is_visible( stat oid ) RETURNS boolean;

-- Is table visible in search path? (This works for all types of relations, including views, materialized views, indexes, sequences and foreign tables.)
CREATE FUNCTION pg_table_is_visible( table oid ) RETURNS boolean;

-- Is text search configuration visible in search path?
CREATE FUNCTION pg_ts_config_is_visible( config oid ) RETURNS boolean;

-- Is text search dictionary visible in search path?
CREATE FUNCTION pg_ts_dict_is_visible( dict oid ) RETURNS boolean;

-- Is text search parser visible in search path?
CREATE FUNCTION pg_ts_parser_is_visible( parser oid ) RETURNS boolean;

-- Is text search template visible in search path?
CREATE FUNCTION pg_ts_template_is_visible( template oid ) RETURNS boolean;

-- Is type (or domain) visible in search path?
CREATE FUNCTION pg_type_is_visible( type oid ) RETURNS boolean;

-- Returns the SQL name for a data type that is identified by its type OID and possibly a type modifier. Pass NULL for the type modifier if no specific modifier is known.
CREATE FUNCTION format_type( type oid, typemod integer ) RETURNS text;

-- Returns the OID of the base type of a domain identified by its type OID. If the argument is the OID of a non-domain type, returns the argument as-is. Returns NULL if the argument is not a valid type OID. If there's a chain of domain dependencies, it will recurse until finding the base type.
-- `pg_basetype('mytext'::regtype) → text`
CREATE FUNCTION pg_basetype( regtype ) RETURNS regtype;

-- Converts the supplied encoding name into an integer representing the internal identifier used in some system catalog tables. Returns -1 if an unknown encoding name is provided.
CREATE FUNCTION pg_char_to_encoding( encoding name ) RETURNS integer;

-- Converts the integer used as the internal identifier of an encoding in some system catalog tables into a human-readable string. Returns an empty string if an invalid encoding number is provided.
CREATE FUNCTION pg_encoding_to_char( encoding integer ) RETURNS name;

-- Returns a set of records describing the foreign key relationships that exist within the PostgreSQL system catalogs. 
CREATE FUNCTION pg_get_catalog_foreign_keys() RETURNS setof record ( fktable regclass, fkcols text[], pktable regclass, pkcols text[], is_array boolean, is_opt boolean );

-- Reconstructs the creating command for a constraint. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_constraintdef( constraint oid [, pretty boolean ] ) RETURNS text;

-- Decompiles the internal form of an expression stored in the system catalogs, such as the default value for a column. If the expression might contain Vars, specify the OID of the relation they refer to as the second parameter; if no Vars are expected, passing zero is sufficient.
CREATE FUNCTION pg_get_expr( expr pg_node_tree, relation oid [, pretty boolean ] ) RETURNS text;

-- Reconstructs the creating command for a function or procedure. (This is a decompiled reconstruction, not the original text of the command.) The result is a complete CREATE OR REPLACE FUNCTION or CREATE OR REPLACE PROCEDURE statement.
CREATE FUNCTION pg_get_functiondef( func oid ) RETURNS text;

-- Reconstructs the argument list of a function or procedure, in the form it would need to appear in within CREATE FUNCTION (including default values).
CREATE FUNCTION pg_get_function_arguments( func oid ) RETURNS text;

-- Reconstructs the argument list necessary to identify a function or procedure, in the form it would need to appear in within commands such as ALTER FUNCTION. This form omits default values.
CREATE FUNCTION pg_get_function_identity_arguments( func oid ) RETURNS text;

-- Reconstructs the RETURNS clause of a function, in the form it would need to appear in within CREATE FUNCTION. Returns NULL for a procedure.
CREATE FUNCTION pg_get_function_result( func oid ) RETURNS text;

-- Reconstructs the creating command for an index. (This is a decompiled reconstruction, not the original text of the command.) If column is supplied and is not zero, only the definition of that column is reconstructed.
CREATE FUNCTION pg_get_indexdef( index oid [, column integer, pretty boolean ] ) RETURNS text;

-- Returns a set of records describing the SQL keywords recognized by the server. 
CREATE FUNCTION pg_get_keywords() RETURNS setof record ( word text, catcode "char", barelabel boolean, catdesc text, baredesc text );

-- Reconstructs the definition of a partition constraint. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_partition_constraintdef( table oid ) RETURNS text;

-- Reconstructs the definition of a partitioned table's partition key, in the form it would have in the PARTITION BY clause of CREATE TABLE. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_partkeydef( table oid ) RETURNS text;

-- Reconstructs the creating command for a rule. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_ruledef( rule oid [, pretty boolean ] ) RETURNS text;

-- Returns the name of the sequence associated with a column, or NULL if no sequence is associated with the column. 
CREATE FUNCTION pg_get_serial_sequence( table text, column text ) RETURNS text;

-- Reconstructs the creating command for an extended statistics object. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_statisticsobjdef( statobj oid ) RETURNS text;

-- Reconstructs the creating command for a trigger. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_triggerdef( trigger oid [, pretty boolean ] ) RETURNS text;

-- Returns a role's name given its OID.
CREATE FUNCTION pg_get_userbyid( role oid ) RETURNS name;

-- Reconstructs the underlying SELECT command for a view or materialized view. (This is a decompiled reconstruction, not the original text of the command.)
CREATE FUNCTION pg_get_viewdef( view oid [, pretty boolean ] ) RETURNS text;

-- Reconstructs the underlying SELECT command for a view or materialized view. (This is a decompiled reconstruction, not the original text of the command.) In this form of the function, pretty-printing is always enabled, and long lines are wrapped to try to keep them shorter than the specified number of columns.
CREATE FUNCTION pg_get_viewdef( view oid, wrap_column integer ) RETURNS text;

-- Reconstructs the underlying SELECT command for a view or materialized view, working from a textual name for the view rather than its OID. (This is deprecated; use the OID variant instead.)
CREATE FUNCTION pg_get_viewdef( view text [, pretty boolean ] ) RETURNS text;

-- Tests whether an index column has the named property. Common index column properties are listed in Table 9.78. (Note that extension access methods can define additional property names for their indexes.) NULL is returned if the property name is not known or does not apply to the particular object, or if the OID or column number does not identify a valid object.
CREATE FUNCTION pg_index_column_has_property( index regclass, column integer, property text ) RETURNS boolean;

-- Tests whether an index has the named property. Common index properties are listed in Table 9.79. (Note that extension access methods can define additional property names for their indexes.) NULL is returned if the property name is not known or does not apply to the particular object, or if the OID does not identify a valid object.
CREATE FUNCTION pg_index_has_property( index regclass, property text ) RETURNS boolean;

-- Tests whether an index access method has the named property. Access method properties are listed in Table 9.80. NULL is returned if the property name is not known or does not apply to the particular object, or if the OID does not identify a valid object.
CREATE FUNCTION pg_indexam_has_property( am oid, property text ) RETURNS boolean;

-- Returns the set of storage options represented by a value from pg_class.reloptions or pg_attribute.attoptions.
CREATE FUNCTION pg_options_to_table( options_array text[] ) RETURNS setof record ( option_name text, option_value text );

-- Returns an array of the flags associated with the given GUC, or NULL if it does not exist. The result is an empty array if the GUC exists but there are no flags to show. Only the most useful flags listed in Table 9.81 are exposed.
CREATE FUNCTION pg_settings_get_flags( guc text ) RETURNS text[];

-- Returns the set of OIDs of databases that have objects stored in the specified tablespace. If this function returns any rows, the tablespace is not empty and cannot be dropped. To identify the specific objects populating the tablespace, you will need to connect to the database(s) identified by pg_tablespace_databases and query their pg_class catalogs.
CREATE FUNCTION pg_tablespace_databases( tablespace oid ) RETURNS setof oid;

-- Returns the file system path that this tablespace is located in.
CREATE FUNCTION pg_tablespace_location( tablespace oid ) RETURNS text;

-- Returns the OID of the data type of the value that is passed to it. This can be helpful for troubleshooting or dynamically constructing SQL queries. The function is declared as returning regtype, which is an OID alias type (see Section 8.19); this means that it is the same as an OID for comparison purposes but displays as a type name.
-- `pg_typeof(33) → integer`
CREATE FUNCTION pg_typeof( "any" ) RETURNS regtype;

-- Translates a textual relation name to its OID. A similar result is obtained by casting the string to type regclass (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regclass( text ) RETURNS regclass;

-- Translates a textual database name to its OID. A similar result is obtained by casting the string to type regdatabase (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regdatabase( text ) RETURNS regdatabase;

-- Translates a textual collation name to its OID. A similar result is obtained by casting the string to type regcollation (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regcollation( text ) RETURNS regcollation;

-- Translates a textual schema name to its OID. A similar result is obtained by casting the string to type regnamespace (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regnamespace( text ) RETURNS regnamespace;

-- Translates a textual operator name to its OID. A similar result is obtained by casting the string to type regoper (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found or is ambiguous.
CREATE FUNCTION to_regoper( text ) RETURNS regoper;

-- Translates a textual operator name (with parameter types) to its OID. A similar result is obtained by casting the string to type regoperator (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regoperator( text ) RETURNS regoperator;

-- Translates a textual function or procedure name to its OID. A similar result is obtained by casting the string to type regproc (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found or is ambiguous.
CREATE FUNCTION to_regproc( text ) RETURNS regproc;

-- Translates a textual function or procedure name (with argument types) to its OID. A similar result is obtained by casting the string to type regprocedure (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regprocedure( text ) RETURNS regprocedure;

-- Translates a textual role name to its OID. A similar result is obtained by casting the string to type regrole (see Section 8.19); however, this function will return NULL rather than throwing an error if the name is not found.
CREATE FUNCTION to_regrole( text ) RETURNS regrole;

-- Parses a string of text, extracts a potential type name from it, and translates that name into a type OID. A syntax error in the string will result in an error; but if the string is a syntactically valid type name that happens not to be found in the catalogs, the result is NULL. A similar result is obtained by casting the string to type regtype (see Section 8.19), except that that will throw error for name not found.
CREATE FUNCTION to_regtype( text ) RETURNS regtype;

-- Parses a string of text, extracts a potential type name from it, and translates its type modifier, if any. A syntax error in the string will result in an error; but if the string is a syntactically valid type name that happens not to be found in the catalogs, the result is NULL. The result is -1 if no type modifier is present.
-- `format_type(to_regtype('varchar(32)'), to_regtypemod('varchar(32)')) → character varying(32)`
CREATE FUNCTION to_regtypemod( text ) RETURNS integer;

-- Returns the ACL for a database object, specified by catalog OID, object OID and sub-object ID. This function returns NULL values for undefined objects.
CREATE FUNCTION pg_get_acl( classid oid, objid oid, objsubid integer ) RETURNS aclitem[];

-- Returns a textual description of a database object identified by catalog OID, object OID, and sub-object ID (such as a column number within a table; the sub-object ID is zero when referring to a whole object). This description is intended to be human-readable, and might be translated, depending on server configuration. This is especially useful to determine the identity of an object referenced in the pg_depend catalog. This function returns NULL values for undefined objects.
CREATE FUNCTION pg_describe_object( classid oid, objid oid, objsubid integer ) RETURNS text;

-- Returns a row containing enough information to uniquely identify the database object specified by catalog OID, object OID and sub-object ID. 
CREATE FUNCTION pg_identify_object( classid oid, objid oid, objsubid integer ) RETURNS record ( type text, schema text, name text, identity text );

-- Returns a row containing enough information to uniquely identify the database object specified by catalog OID, object OID and sub-object ID. The returned information is independent of the current server, that is, it could be used to identify an identically named object in another server. type identifies the type of database object; object_names and object_args are text arrays that together form a reference to the object. These three values can be passed to pg_get_object_address to obtain the internal address of the object.
CREATE FUNCTION pg_identify_object_as_address( classid oid, objid oid, objsubid integer ) RETURNS record ( type text, object_names text[], object_args text[] );

-- Returns a row containing enough information to uniquely identify the database object specified by a type code and object name and argument arrays. 
CREATE FUNCTION pg_get_object_address( type text, object_names text[], object_args text[] ) RETURNS record ( classid oid, objid oid, objsubid integer );

-- Returns the comment for a table column, which is specified by the OID of its table and its column number. (obj_description cannot be used for table columns, since columns do not have OIDs of their own.)
CREATE FUNCTION col_description( table oid, column integer ) RETURNS text;

-- Returns the comment for a database object specified by its OID and the name of the containing system catalog. For example, obj_description(123456, 'pg_class') would retrieve the comment for the table with OID 123456.
CREATE FUNCTION obj_description( object oid, catalog name ) RETURNS text;

-- Returns the comment for a database object specified by its OID alone. This is deprecated since there is no guarantee that OIDs are unique across different system catalogs; therefore, the wrong comment might be returned.
CREATE FUNCTION obj_description( object oid ) RETURNS text;

-- Returns the comment for a shared database object specified by its OID and the name of the containing system catalog. This is just like obj_description except that it is used for retrieving comments on shared objects (that is, databases, roles, and tablespaces). Some system catalogs are global to all databases within each cluster, and the descriptions for objects in them are stored globally as well.
CREATE FUNCTION shobj_description( object oid, catalog name ) RETURNS text;

-- Tests whether the given string is valid input for the specified data type, returning true or false.
-- `pg_input_is_valid('42', 'integer') → t`
CREATE FUNCTION pg_input_is_valid( string text, type text ) RETURNS boolean;

-- Tests whether the given value is valid input for the specified data type; if not, return the details of the error that would have been thrown. If the input is valid, the results are NULL. The inputs are the same as for pg_input_is_valid.
-- `SELECT * FROM pg_input_error_info('42000000000', 'integer') →`
CREATE FUNCTION pg_input_error_info( value text, type_name text ) RETURNS record ( message text, detail text, hint text, sql_error_code text );

-- Returns the number of transactions between the supplied transaction id and the current transaction counter.
CREATE FUNCTION age( xid ) RETURNS integer;

-- Returns the number of multixacts IDs between the supplied multixact ID and the current multixacts counter.
CREATE FUNCTION mxid_age( xid ) RETURNS integer;

-- Returns the current transaction's ID. It will assign a new one if the current transaction does not have one already (because it has not performed any database updates); see Section 67.1 for details. If executed in a subtransaction, this will return the top-level transaction ID; see Section 67.3 for details.
CREATE FUNCTION pg_current_xact_id() RETURNS xid8;

-- Returns the current transaction's ID, or NULL if no ID is assigned yet. (It's best to use this variant if the transaction might otherwise be read-only, to avoid unnecessary consumption of an XID.) If executed in a subtransaction, this will return the top-level transaction ID.
CREATE FUNCTION pg_current_xact_id_if_assigned() RETURNS xid8;

-- Reports the commit status of a recent transaction. 
CREATE FUNCTION pg_xact_status( xid8 ) RETURNS text;

-- Returns a current snapshot, a data structure showing which transaction IDs are now in-progress. Only top-level transaction IDs are included in the snapshot; subtransaction IDs are not shown; see Section 67.3 for details.
CREATE FUNCTION pg_current_snapshot() RETURNS pg_snapshot;

-- Returns the set of in-progress transaction IDs contained in a snapshot.
CREATE FUNCTION pg_snapshot_xip( pg_snapshot ) RETURNS setof xid8;

-- Returns the xmax of a snapshot.
CREATE FUNCTION pg_snapshot_xmax( pg_snapshot ) RETURNS xid8;

-- Returns the xmin of a snapshot.
CREATE FUNCTION pg_snapshot_xmin( pg_snapshot ) RETURNS xid8;

-- Is the given transaction ID visible according to this snapshot (that is, was it completed before the snapshot was taken)? Note that this function will not give the correct answer for a subtransaction ID (subxid); see Section 67.3 for details.
CREATE FUNCTION pg_visible_in_snapshot( xid8, pg_snapshot ) RETURNS boolean;

-- Returns the transaction ID and lock mode for each member of the specified multixact ID. The lock modes forupd, fornokeyupd, sh, and keysh correspond to the row-level locks FOR UPDATE, FOR NO KEY UPDATE, FOR SHARE, and FOR KEY SHARE, respectively, as described in Section 13.3.2. Two additional modes are specific to multixacts: nokeyupd, used by updates that do not modify key columns, and upd, used by updates or deletes that modify key columns.
CREATE FUNCTION pg_get_multixact_members( multixid xid ) RETURNS setof record ( xid xid, mode text );

-- Returns statistics about current multixact usage: num_mxids is the total number of multixact IDs currently present in the system, num_members is the total number of multixact member entries currently present in the system, members_size is the storage occupied by num_members in the pg_multixact/members directory, oldest_multixact is the oldest multixact ID still in use.
CREATE FUNCTION pg_get_multixact_stats() RETURNS record ( num_mxids bigint, num_members bigint, members_size bigint, oldest_multixact xid );

-- See pg_current_xact_id().
CREATE FUNCTION txid_current() RETURNS bigint;

-- See pg_current_xact_id_if_assigned().
CREATE FUNCTION txid_current_if_assigned() RETURNS bigint;

-- See pg_current_snapshot().
CREATE FUNCTION txid_current_snapshot() RETURNS txid_snapshot;

-- See pg_snapshot_xip().
CREATE FUNCTION txid_snapshot_xip( txid_snapshot ) RETURNS setof bigint;

-- See pg_snapshot_xmax().
CREATE FUNCTION txid_snapshot_xmax( txid_snapshot ) RETURNS bigint;

-- See pg_snapshot_xmin().
CREATE FUNCTION txid_snapshot_xmin( txid_snapshot ) RETURNS bigint;

-- See pg_visible_in_snapshot().
CREATE FUNCTION txid_visible_in_snapshot( bigint, txid_snapshot ) RETURNS boolean;

-- See pg_xact_status().
CREATE FUNCTION txid_status( bigint ) RETURNS text;

-- Returns the commit timestamp of a transaction.
CREATE FUNCTION pg_xact_commit_timestamp( xid ) RETURNS timestamp with time zone;

-- Returns the commit timestamp and replication origin of a transaction.
CREATE FUNCTION pg_xact_commit_timestamp_origin( xid ) RETURNS record ( timestamp timestamp with time zone, roident oid);

-- Returns the transaction ID, commit timestamp and replication origin of the latest committed transaction.
CREATE FUNCTION pg_last_committed_xact() RETURNS record ( xid xid, timestamp timestamp with time zone, roident oid );

-- Returns information about current checkpoint state, as shown in Table 9.90.
CREATE FUNCTION pg_control_checkpoint() RETURNS record;

-- Returns information about current control file state, as shown in Table 9.91.
CREATE FUNCTION pg_control_system() RETURNS record;

-- Returns information about cluster initialization state, as shown in Table 9.92.
CREATE FUNCTION pg_control_init() RETURNS record;

-- Returns information about recovery state, as shown in Table 9.93.
CREATE FUNCTION pg_control_recovery() RETURNS record;

-- Returns a string describing the PostgreSQL server's version. You can also get this information from server_version, or for a machine-readable version use server_version_num. Software developers should use server_version_num (available since 8.2) or PQserverVersion instead of parsing the text version.
CREATE FUNCTION version() RETURNS text;

-- Returns a string representing the version of Unicode used by PostgreSQL.
CREATE FUNCTION unicode_version() RETURNS text;

-- Returns a string representing the version of Unicode used by ICU, if the server was built with ICU support; otherwise returns NULL
CREATE FUNCTION icu_unicode_version() RETURNS text;

-- Returns information about the WAL summary files present in the data directory, under pg_wal/summaries. One row will be returned per WAL summary file. Each file summarizes WAL on the indicated TLI within the indicated LSN range. This function might be useful to determine whether enough WAL summaries are present on the server to take an incremental backup based on some prior backup whose start LSN is known.
CREATE FUNCTION pg_available_wal_summaries() RETURNS setof record ( tli bigint, start_lsn pg_lsn, end_lsn pg_lsn );

-- Returns one information about the contents of a single WAL summary file identified by TLI and starting and ending LSNs. 
CREATE FUNCTION pg_wal_summary_contents( tli bigint, start_lsn pg_lsn, end_lsn pg_lsn ) RETURNS setof record ( relfilenode oid, reltablespace oid, reldatabase oid, relforknumber smallint, relblocknumber bigint, is_limit_block boolean );

-- Returns information about the progress of the WAL summarizer. 
CREATE FUNCTION pg_get_wal_summarizer_state() RETURNS record ( summarized_tli bigint, summarized_lsn pg_lsn, pending_lsn pg_lsn, summarizer_pid int );
