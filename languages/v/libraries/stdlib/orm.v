// V has a powerful, concise ORM baked in! Create tables, insert records, manage relationships, all regardless of the DB driver you decide to use.
module orm

  // Use `orm.enum_` for the declared value `-3`.
  pub const enum_
  // Float constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const float
  // Null primitive constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const null_primitive
  // Num64 constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const num64
  // Nums constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const nums

  // Use `orm.serial` for the declared value `-1`.
  pub const serial

  // Use `orm.string_max_len` for the declared value `2048`.
  pub const string_max_len

  // Use `orm.time_` for the declared value `-2`.
  pub const time_
  // Type idx constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const type_idx
  // Type string constant used by `orm`. Refer to the named constant so the value follows the selected target.
  pub const type_string
  // Select one of the aggregate kind alternatives in `orm`. Use the named variants when matching a value.
  pub enum AggregateKind

  // JoinType represents the type of SQL JOIN operation
  pub enum JoinType
  // Select one of the math operation kind alternatives in `orm`. Use the named variants when matching a value.
  pub enum MathOperationKind
  // Select one of the operation kind alternatives in `orm`. Use the named variants when matching a value.
  pub enum OperationKind
  // Select one of the order type alternatives in `orm`. Pass to `orm.QueryBuilder.order()`.
  pub enum OrderType

  // QueryFilterMode describes whether a DataScope filter has a stable SQL shape or
  // needs runtime handling.
  pub enum QueryFilterMode
  // Select one of the SQL dialect alternatives in `orm`. Pass to `orm.orm_select_gen_with_dialect()` and `orm.orm_stmt_gen()`.
  pub enum SQLDialect
  // Select one of the stmt kind alternatives in `orm`. Pass to `orm.orm_stmt_gen()`.
  pub enum StmtKind

  // as_f64 returns the aggregate value as `f64`, or `none` when it is null or not numeric.
  pub fn (s AggregateValue) as_f64() ?f64

  // as_int returns the aggregate value as `int`, or `none` when it is null or not numeric.
  pub fn (s AggregateValue) as_int() ?int

  // as_string returns the aggregate value as `string`, or `none` when it is null or not a string.
  pub fn (s AggregateValue) as_string() ?string

  // as_time returns the aggregate value as `time.Time`, or `none` when it is null or not a time.
  pub fn (s AggregateValue) as_time() ?time.Time

  // create creates a table through the wrapped connection.
  pub fn (s DB) create(table Table, fields []TableField) !

  // delete deletes rows through the wrapped connection, with DataScope applied.
  pub fn (s DB) delete(table Table, where QueryData) !

  // drop drops a table through the wrapped connection.
  pub fn (s DB) drop(table Table) !

  // execute runs a raw SQL query on the wrapped connection and returns the result rows.
  pub fn (s DB) execute(query string) ![]Row

  // insert inserts rows through the wrapped connection, with DataScope applied.
  pub fn (s DB) insert(table Table, data QueryData) !

  // last_id returns the last inserted id from the wrapped connection.
  pub fn (s DB) last_id() int

  // orm_begin begins a transaction on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_begin() !

  // orm_commit commits the current transaction on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_commit() !

  // orm_release_savepoint releases the named savepoint on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_release_savepoint(name string) !

  // orm_rollback rolls back the current transaction on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_rollback() !

  // orm_rollback_to rolls back to the named savepoint on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_rollback_to(name string) !

  // orm_savepoint creates a savepoint with the given name on the underlying connection.
  // Returns an error if the underlying connection does not support transactions.
  pub fn (s DB) orm_savepoint(name string) !

  // select fetches rows through the wrapped connection, with DataScope applied.
  pub fn (s DB) select(config SelectConfig, data QueryData, where QueryData) ![][]Primitive

  // unscoped returns a new DB with the specified fields excluded from DataScope filtering.
  // Call without arguments to skip ALL scope filters.
  pub fn (s DB) unscoped(unscoped_fields ...string) DB

  // update updates rows through the wrapped connection, with DataScope applied.
  pub fn (s DB) update(table Table, data QueryData, where QueryData) !

  // avg returns the average field value as an `AggregateValue`.
  pub fn (s QueryBuilder) avg(field string) !AggregateValue

  // count start a count query and return result
  pub fn (s QueryBuilder) count() !int

  // create create a table
  pub fn (s QueryBuilder) create() !&QueryBuilder[T]

  // delete delete record(s) in the database
  pub fn (s QueryBuilder) delete() !&QueryBuilder[T]

  // distinct marks the query as `SELECT DISTINCT`.
  pub fn (s QueryBuilder) distinct() !&QueryBuilder[T]

  // drop drop a table
  pub fn (s QueryBuilder) drop() !&QueryBuilder[T]

  // include loads a direct relationship when query runs. Unrequested relationships remain unloaded.
  pub fn (s QueryBuilder) include(field string) !&QueryBuilder[T]

  // insert insert a record into the database
  pub fn (s QueryBuilder) insert(value T) !&QueryBuilder[T]

  // insert_many insert records into the database
  // Uses batch INSERT for efficiency when inserting multiple records.
  pub fn (s QueryBuilder) insert_many(values []T) !&QueryBuilder[T]

  // last_id returns the last inserted id of the db
  pub fn (s QueryBuilder) last_id() int

  // limit create a `limit` clause
  pub fn (s QueryBuilder) limit(limit int) !&QueryBuilder[T]

  // max returns the largest field value as an `AggregateValue`.
  pub fn (s QueryBuilder) max(field string) !AggregateValue

  // min returns the smallest field value as an `AggregateValue`.
  pub fn (s QueryBuilder) min(field string) !AggregateValue

  // offset create a `offset` clause
  pub fn (s QueryBuilder) offset(offset int) !&QueryBuilder[T]

  // or_where create a `where` clause, it will `OR` with previous `where` clause.
  pub fn (s QueryBuilder) or_where(condition string, params ...Primitive) !&QueryBuilder[T]

  // order create a `order` clause
  pub fn (s QueryBuilder) order(order_type OrderType, field string) !&QueryBuilder[T]

  // query runs the query, loads requested relationships, and resets the builder.
  pub fn (s QueryBuilder) query() ![]T

  // reset reset a query object, but keep the connection and table name
  pub fn (s QueryBuilder) reset() &QueryBuilder[T]

  // select create a `select` clause
  pub fn (s QueryBuilder) select(fields ...string) !&QueryBuilder[T]

  // set create a `set` clause for `update`
  pub fn (s QueryBuilder) set(assign string, values ...Primitive) !&QueryBuilder[T]

  // sum returns the sum of the field values as an `AggregateValue`.
  pub fn (s QueryBuilder) sum(field string) !AggregateValue

  // then_include continues the last included path. query and reset clear that path.
  pub fn (s QueryBuilder) then_include(field string) !&QueryBuilder[T]

  // update updates records, rejecting assignments to sql_insert_only fields.
  pub fn (s QueryBuilder) update() !&QueryBuilder[T]

  // where create a `where` clause, it will `AND` with previous `where` clause.
  // valid token in the `condition` include: `field's names`, `operator`, `(`, `)`, `?`, `AND`, `OR`, `||`, `&&`,
  // valid `operator` incldue: `=`, `!=`, `<>`, `>=`, `<=`, `>`, `<`, `LIKE`, `ILIKE`, `IS NULL`, `IS NOT NULL`, `IN`, `NOT IN`
  // example: `where('(a > ? AND b <= ?) OR (c <> ? AND (x = ? OR y = ?))', a, b, c, x, y)`
  pub fn (s QueryBuilder) where(condition string, params ...Primitive) !&QueryBuilder[T]

  // release releases the savepoint without rolling back.
  pub fn (s Savepoint) release() !

  // rollback rolls back to the savepoint and releases it.
  pub fn (s Savepoint) rollback() !

  // commit commits an active transaction.
  pub fn (s Tx) commit() !

  // create forwards ORM create queries through the active transaction.
  pub fn (s Tx) create(table Table, fields []TableField) !

  // delete forwards ORM delete queries through the active transaction.
  pub fn (s Tx) delete(table Table, where QueryData) !

  // drop forwards ORM drop queries through the active transaction.
  pub fn (s Tx) drop(table Table) !

  // execute forwards raw SQL execution through the active transaction and returns the result rows.
  pub fn (s Tx) execute(query string) ![]Row

  // insert forwards ORM insert queries through the active transaction.
  pub fn (s Tx) insert(table Table, data QueryData) !

  // last_id forwards the last inserted id through the wrapped connection.
  pub fn (s Tx) last_id() int

  // rollback rolls back an active transaction.
  pub fn (s Tx) rollback() !

  // savepoint creates a manual savepoint inside an active transaction.
  pub fn (s Tx) savepoint() !Savepoint

  // select forwards ORM select queries through the active transaction.
  pub fn (s Tx) select(config SelectConfig, data QueryData, where QueryData) ![][]Primitive

  // transaction runs a nested transaction backed by a savepoint.
  pub fn (s Tx) transaction(f fn (mut Tx) !T) !T

  // update forwards ORM update queries through the active transaction.
  pub fn (s Tx) update(table Table, data QueryData, where QueryData) !

  // apply_data_scope applies DataScope filters to a WHERE QueryData and returns the scoped query data.
  pub fn apply_data_scope(scope DataScope, table Table, where QueryData, scope_skip_fields []string, has_joins bool) !QueryData

  // apply_data_scope_insert applies DataScope filters to an INSERT QueryData and returns the scoped query data.
  pub fn apply_data_scope_insert(scope DataScope, table Table, data QueryData, scope_skip_fields []string) !QueryData

  // apply_tenant_filter appends the configured tenant filter condition to `where`.
  pub fn apply_tenant_filter(table Table, where QueryData) QueryData

  // begin starts a new ORM transaction on the provided connection.
  pub fn begin(mut conn TransactionalConnection) !Tx

  // new_db creates a new DB with DataScope applied.
  pub fn new_db(conn Connection, scope DataScope) DB

  // new_table creates a Table with the given name and attributes.
  // Prefer using this constructor over positional initialization,
  // as new fields may be added to Table in future versions.
  pub fn new_table(name string, attrs []VAttribute) Table

  // Generates an sql select stmt, from universal parameter
  // orm - See SelectConfig
  // q, num, qm, start_pos - see orm_stmt_gen
  // where - See QueryData
  pub fn orm_select_gen(cfg SelectConfig, q string, num bool, qm string, start_pos int, where QueryData) string

  // orm_select_gen_with_dialect generates a select stmt like orm_select_gen, in the spelling of
  // `sql_dialect`. For `.vsql`, a limit and an offset use the SQL standard
  // `OFFSET n ROWS FETCH FIRST n ROWS ONLY`; their placeholders keep the numbering of
  // `LIMIT n OFFSET n`, so pass `num: true` when both are present.
  pub fn orm_select_gen_with_dialect(sql_dialect SQLDialect, cfg SelectConfig, q string, num bool, qm string, start_pos int, where QueryData) string

  // Generates an sql stmt, from universal parameter
  // q - The quotes character, which can be different in every type, so it's variable
  // num - Stmt uses nums at prepared statements (? or ?1)
  // qm - Character for prepared statement (qm for question mark, as in sqlite)
  // start_pos - When num is true, it's the start position of the counter
  pub fn orm_stmt_gen(sql_dialect SQLDialect, table Table, q string, kind StmtKind, num bool, qm string, start_pos int, data QueryData, where QueryData) (string, QueryData)
  // Orm table gen using the `orm` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn orm_table_gen(sql_dialect SQLDialect, table Table, q string, defaults bool, def_unique_len int, fields []TableField, sql_from_v fn (int) !string, alternative bool) !string

  // prepare_upsert resolves the filtered insert data and the conflict `WHERE` clause for an upsert.
  pub fn prepare_upsert(data QueryData, conflict_groups [][]string) UpsertData

  // save updates mapped fields except sql_insert_only fields, using the primary key or `id`.
  pub fn save(conn Connection, value T) !

  // transaction runs a callback inside a transaction and commits or rolls back automatically.
  pub fn transaction(mut conn TransactionalConnection, f fn (mut Tx) !T) !T

  // update_many updates multiple records by a key field, using batch CASE WHEN for efficiency.
  // key_field is the column used to match rows (e.g. 'id').
  // field_names selects columns to update; sql_insert_only fields are rejected.
  // If empty, all mapped fields except key_field and sql_insert_only fields are updated.
  pub fn update_many(mut conn Connection, values []T, key_field string, field_names ...string) !

  // upsert_ambiguous_error returns the standard ambiguous-match error for SQL upserts.
  pub fn upsert_ambiguous_error(table Table) !

  // upsert_count converts a `select count(*)` ORM result into an integer count.
  pub fn upsert_count(result [][]Primitive) int

  // upsert_missing_conflict_error returns the standard missing-conflict error for SQL upserts.
  pub fn upsert_missing_conflict_error(table Table) !

  // Interfaces gets called from the backend and can be implemented
  // Since the orm supports arrays aswell, they have to be returned too.
  // A row is represented as []Primitive, where the data is connected to the fields of the struct by their
  // index. The indices are mapped with the SelectConfig.field array. This is the mapping for a struct.
  // To have an array, there has to be an array of structs, basically [][]Primitive
  //
  // Every function without last_id() returns an optional, which returns an error if present
  // last_id returns the last inserted id of the db
  pub interface Connection

  // TransactionalConnection extends Connection with transaction primitives.
  pub interface TransactionalConnection
  // Represents aggregate value in `orm`. Returned by `orm.QueryBuilder.avg()` and `orm.QueryBuilder.max()`.
  pub struct AggregateValue {
  pub:
    // Whether `AggregateValue` has value. Example initializer: `has_value: true`. Used by `as_int()` and `as_f64()`.
    has_value bool
    // Value stored in this `AggregateValue` entry, represented by `Primitive`. Defaults to `Null{}`. Used by `as_int()` and `as_f64()`.
    value Primitive
  }

  // DB implements orm.Connection with DataScope support.
  // When the wrapped connection also implements TransactionalConnection,
  // the DB will transparently proxy transaction methods (orm_begin, orm_commit, ...).
  pub struct DB {
  pub:
    // Scope of `DB`. Used by `unscoped()` and `select()`.
    scope DataScope
    // Flag indicating skip all scopes for `DB`. Example initializer: `skip_all_scopes: false`. Used by `select()` and `insert()`.
    skip_all_scopes bool

    // specific scope filter fields to skip, when skip_all_scopes is false
    skip_fields []string
  }

  // DataScope holds the per-connection data scope configuration for automatic filtering.
  pub struct DataScope {
  pub:

    // Defaults to `true` when omitted from the `DataScope` initializer.
    enabled bool
    // Filters of `DataScope`. Iterate over `obj.filters` or inspect `obj.filters.len` before indexing.
    filters []QueryFilter
  }

  // InfixType describes an arithmetic SQL expression whose right operand is referenced.
  pub struct InfixType {
  pub:
    // Name identifying the `InfixType` entry in `orm`. Example initializer: `name: 'stock'`.
    name string
    // Operator of `InfixType`. Example initializer: `operator: .add`.
    operator MathOperationKind
    // Right referenced by `InfixType`. Ensure the referenced value remains valid while this field is in use. InfixType describes an arithmetic SQL expression whose right operand is referenced.
    right &Primitive
  }

  // JoinConfig holds configuration for a JOIN clause in a SELECT query
  pub struct JoinConfig {
  pub:
    // Set kind when constructing `JoinConfig`.
    kind JoinType

    // Column from the left table (e.g., 'user_id')
    on_left_col string

    // Table from the left side of the join predicate
    on_left_table string

    // Column from joined table (e.g., 'id')
    on_right_col string
    // Set table when constructing `JoinConfig`.
    table Table
  }
  // Represents null in `orm`. Refer to the type as `Null` in declarations that use this module.
  pub struct Null {
  }
  // Represents query builder in `orm`. Available operations include `avg`, `count` and `create`.
  pub struct QueryBuilder {
  pub:
    // Config stored as `SelectConfig` on `QueryBuilder`.
    config SelectConfig
    // Conn stored as `Connection` on `QueryBuilder`.
    conn Connection
    // Data stored as `QueryData` on `QueryBuilder`.
    data QueryData
    // Meta of `QueryBuilder`. Iterate over `obj.meta` or inspect `obj.meta.len` before indexing.
    meta []TableField
    // Valid SQL field names of `QueryBuilder`. Iterate over `obj.valid_sql_field_names` or inspect `obj.valid_sql_field_names.len` before indexing.
    valid_sql_field_names []string
    // Where stored as `QueryData` on `QueryBuilder`.
    where QueryData
  }

  // Examples for QueryData in SQL: abc == 3 && b == 'test'
  // => fields[abc, b]; data[3, 'test']; types[index of int, index of string]; kinds[.eq, .eq]; is_and[true];
  // Every field, data, type & kind of operation in the expr share the same index in the arrays
  // is_and defines how they're addicted to each other either and or or
  // parentheses defines which fields will be inside ()
  // auto_fields are indexes of fields where db should generate a value when absent in an insert
  pub struct QueryData {
  pub:
    // Auto fields of `QueryData`. Iterate over `obj.auto_fields` or inspect `obj.auto_fields.len` before indexing.
    auto_fields []int
    // Batch key of `QueryData`. Example initializer: `batch_key: 'id'`.
    batch_key string
    // Batch rows of `QueryData`. Example initializer: `batch_rows: 2`.
    batch_rows int
    // Data of `QueryData`. Iterate over `obj.data` or inspect `obj.data.len` before indexing.
    data []Primitive
    // Fields of `QueryData`. Used by `apply_tenant_filter()` and `select()`.
    fields []string
    // Is and of `QueryData`. Iterate over `obj.is_and` or inspect `obj.is_and.len` before indexing.
    is_and []bool
    // Kinds of `QueryData`. Iterate over `obj.kinds` or inspect `obj.kinds.len` before indexing.
    kinds []OperationKind
    // Parentheses of `QueryData`. Iterate over `obj.parentheses` or inspect `obj.parentheses.len` before indexing.
    parentheses [][]int
    // Types of `QueryData`. Iterate over `obj.types` or inspect `obj.types.len` before indexing.
    types []int
  }

  // QueryFilter represents a single filter condition in a DataScope.
  // `field` should normally be a struct field name rather than a SQL column name.
  // When `Table.fields`/`Table.columns` metadata is available, it is resolved to the
  // corresponding SQL column name at query time. If that metadata is unavailable,
  // the ORM may fall back to using `field` directly as the SQL column name. In
  // metadata-driven paths, unresolved fields are skipped for that table.
  // `mode` must be explicitly set to .static or .dynamic. Static filters are
  // reserved for future compiler-generated scope clauses. The runtime DB wrapper
  // applies only filters explicitly marked with .dynamic.
  pub struct QueryFilter {
  pub:
    // Field of `QueryFilter`. Example initializer: `field: 'deleted'`.
    field string

    // must be explicitly set to .static or .dynamic
    mode QueryFilterMode
    // Operator of `QueryFilter`. Defaults to `.eq`.
    operator OperationKind
    // Value stored in this `QueryFilter` entry, represented by `Primitive`. QueryFilter represents a single filter condition in a DataScope. `field` should normally be a struct field name rather than a SQL column name.
    value Primitive
  }

  // Row represents a single result row from a raw SQL exec query.
  pub struct Row {
  pub:

    // column names; populated by drivers that provide them
    names []string
    // Vals of `Row`. Iterate over `obj.vals` or inspect `obj.vals.len` before indexing.
    vals []string
  }

  // Savepoint is a manual savepoint handle created from an active transaction.
  pub struct Savepoint {
  }

  // table - Table struct
  // aggregate_kind - Select rows or return a single aggregate value
  // has_where - Select all or use a where expr
  // has_order - Order the results
  // order - Name of the column which will be ordered
  // order_type - Type of order (asc, desc)
  // has_limit - Limits the output data
  // primary - Name of the primary field
  // has_offset - Add an offset to the result
  // fields - Fields to select
  // types - Types to select
  // joins - JOIN clauses for this query
  pub struct SelectConfig {
  pub:
    // Set aggregate field when constructing `SelectConfig`. Pass to `orm.DB.select()` and `orm.Tx.select()`.
    aggregate_field string
    // Set aggregate kind when constructing `SelectConfig`. Pass to `orm.DB.select()` and `orm.Tx.select()`.
    aggregate_kind AggregateKind
    // Set fields when constructing `SelectConfig`. Iterate over `obj.fields` or inspect `obj.fields.len` before indexing.
    fields []string
    // Whether `SelectConfig` has distinct. Pass to `orm.DB.select()` and `orm.Tx.select()`.
    has_distinct bool
    // Whether `SelectConfig` has limit. Example initializer: `has_limit: true`.
    has_limit bool
    // Whether `SelectConfig` has offset. Example initializer: `has_offset: false`.
    has_offset bool
    // Whether `SelectConfig` has order. Example initializer: `has_order: true`.
    has_order bool
    // Whether `SelectConfig` has where. Example initializer: `has_where: true`.
    has_where bool

    // JOIN clauses for this query
    joins []JoinConfig
    // Set order when constructing `SelectConfig`. Example initializer: `order: 'name'`.
    order string
    // Set order type when constructing `SelectConfig`. Example initializer: `order_type: .asc`.
    order_type OrderType

    // should be set if primary is different than 'id' and 'has_limit' is false
    primary string
    // Set select exprs when constructing `SelectConfig`. Iterate over `obj.select_exprs` or inspect `obj.select_exprs.len` before indexing.
    select_exprs []string
    // Set table when constructing `SelectConfig`. Pass to `orm.DB.select()` and `orm.Tx.select()`.
    table Table
    // Set types when constructing `SelectConfig`. Iterate over `obj.types` or inspect `obj.types.len` before indexing.
    types []int
  }
  // Represents table in `orm`. Pass to `orm.DB.create()` and `orm.DB.delete()`.
  pub struct Table {
  pub:
    // Attrs of `Table`. Iterate over `obj.attrs` or inspect `obj.attrs.len` before indexing.
    attrs []VAttribute

    // SQL column names (parallel to fields), used for SQL generation
    columns []string

    // struct field names, used to skip scope filters that don't apply
    fields []string
    // Name identifying the `Table` entry in `orm`. Example initializer: `name: 'Test'`. Used by `upsert_missing_conflict_error()` and `upsert_ambiguous_error()`.
    name string
  }
  // Represents table field in `orm`. Pass to `orm.DB.create()` and `orm.Tx.create()`.
  pub struct TableField {
  pub:
    // Attrs of `TableField`. Iterate over `obj.attrs` or inspect `obj.attrs.len` before indexing.
    attrs []VAttribute
    // Default value of `TableField`. Pass to `orm.DB.create()` and `orm.Tx.create()`.
    default_val string
    // Whether `TableField` is arr. Pass to `orm.DB.create()` and `orm.Tx.create()`.
    is_arr bool
    // Name identifying the `TableField` entry in `orm`. Example initializer: `name: 'test'`.
    name string
    // Flag indicating nullable for `TableField`. Example initializer: `nullable: true`.
    nullable bool
    // Typ of `TableField`. Pass to `orm.DB.create()` and `orm.Tx.create()`.
    typ int
  }

  // Tx is an ORM transaction handle that can be used anywhere an orm.Connection is accepted.
  pub struct Tx {
  }
  // Represents upsert data in `orm`. Returned by `orm.prepare_upsert()`.
  pub struct UpsertData {
  pub:
    // Insert data of `UpsertData`. Returned by `orm.prepare_upsert()`.
    insert_data QueryData
    // Flag indicating valid for `UpsertData`. Example initializer: `valid: true`.
    valid bool
    // Where of `UpsertData`. Returned by `orm.prepare_upsert()`.
    where QueryData
  }
  // Represents primitive in `orm`. Pass to `orm.QueryBuilder.or_where()` and `orm.QueryBuilder.set()`.
  pub type Primitive
