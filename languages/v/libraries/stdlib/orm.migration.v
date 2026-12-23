// Use `import orm.migration` for migration support. The module provides `down`, `status`, `up` and `Migration`.
module migration

  // down reverts the `steps` most recently applied listed migrations, newest
  // first, forgetting each one from the journal. Applied versions missing from
  // the list are left alone: the runner only reverts what it can see.
  pub fn down(mut db T, migrations []Migration[T], steps int) !int

  // status pairs every listed migration, in list order, with whether the
  // journal holds it.
  pub fn status(mut db T, migrations []Migration[T]) ![]MigrationStatus

  // up applies every listed migration the journal does not hold yet, oldest
  // first, recording each one, and returns how many ran. An empty result means
  // the database is current, not that anything failed.
  pub fn up(mut db T, migrations []Migration[T]) !int

  // Migration is one versioned schema change: `up` applies it, `down` reverts
  // it, and `version` orders it. Versions sort as strings, so stamp them
  // `YYYYMMDDHHMMSS_name`, e.g. `20241015120000_create_users`; anything outside
  // `[A-Za-z0-9_]` is rejected rather than interpolated into SQL.
  //
  // A migration file conventionally lives at `db/migrations/<version>.v` and
  // returns its struct from a `migration()` function over the app's concrete
  // database type, so `up` bodies can use the full `sql db {}` DSL:
  //
  // ```v ignore
  // import db.sqlite
  // import orm.migration
  //
  // pub fn migration() migration.Migration[sqlite.DB] {
  //     return migration.Migration[sqlite.DB]{
  //         version: '20241015120000_create_users'
  //         up:      fn (mut db sqlite.DB) ! {
  //             sql db {
  //                 create table User
  //             }!
  //         }
  //         down:    fn (mut db sqlite.DB) ! {
  //             sql db {
  //                 drop table User
  //             }!
  //         }
  //     }
  // }
  // ```
  pub struct Migration {
  pub:
    // Down of `Migration`. This field is required when constructing the value.
    down fn (mut db T) !
    // Up of `Migration`. This field is required when constructing the value.
    up fn (mut db T) !
    // Version of `Migration`. This field is required when constructing the value.
    version string
  }

  // MigrationStatus pairs one listed migration with whether the journal holds it.
  pub struct MigrationStatus {
  pub:
    // Flag indicating applied for `MigrationStatus`. Example initializer: `applied: true`.
    applied bool
    // Version of `MigrationStatus`. Returned by `migration.status()`.
    version string
  }
