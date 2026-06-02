import 'package:drift/drift.dart';
import 'package:flutter_provider_architecture/core/database/connection/connection_stub.dart'
    if (dart.library.html) 'package:flutter_provider_architecture/core/database/connection/connection_web.dart'
    if (dart.library.io) 'package:flutter_provider_architecture/core/database/connection/connection_native.dart';
import 'package:flutter_provider_architecture/core/database/tables/cache_table.dart';

part 'app_database.g.dart';

/// Central database managing all offline records.
@DriftDatabase(tables: [CacheTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 1;

  // ── Database Operations ──

  /// Insert or update a cache entry.
  Future<void> saveCache(String key, String value, Duration ttl) async {
    final entry = CacheTableCompanion.insert(
      key: key,
      value: value,
      expiresAt: DateTime.now().add(ttl),
      updatedAt: Value(DateTime.now()),
    );
    await into(cacheTable).insertOnConflictUpdate(entry);
  }

  /// Fetch a cache entry by key.
  Future<CacheTableData?> getCache(String key) async {
    final query = select(cacheTable)..where((t) => t.key.equals(key));
    final result = await query.getSingleOrNull();

    if (result == null) return null;

    // Check if expired
    if (DateTime.now().isAfter(result.expiresAt)) {
      await deleteCache(key);
      return null;
    }

    return result;
  }

  /// Delete a cache entry.
  Future<int> deleteCache(String key) {
    return (delete(cacheTable)..where((t) => t.key.equals(key))).go();
  }

  /// Clear all cache tables.
  Future<void> clearAllCache() async {
    await delete(cacheTable).go();
  }
}
