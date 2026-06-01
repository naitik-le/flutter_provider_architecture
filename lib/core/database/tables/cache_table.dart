import 'package:drift/drift.dart';

/// Drift table definition for generic offline cache.
class CacheTable extends Table {
  /// Cache key (usually the API endpoint or custom identifier).
  TextColumn get key => text()();

  /// Cached JSON string payload.
  TextColumn get value => text()();

  /// Cache expiration date/time.
  DateTimeColumn get expiresAt => dateTime()();

  /// Created/Updated timestamp.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {key};
}
