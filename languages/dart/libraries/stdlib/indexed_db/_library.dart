/// A client-side key-value store with support for indexes.
///
/// This core library is deprecated, and scheduled for removal in late 2025. It has been replaced by package:web. The migration guide has more details.
library indexed_db;

import 'dart:indexed_db';

/// Declared by `dart:indexed_db`. Use `typedef ObserverCallback = void Function(ObserverChanges changes);`.
typedef ObserverCallback = void Function(ObserverChanges changes);
