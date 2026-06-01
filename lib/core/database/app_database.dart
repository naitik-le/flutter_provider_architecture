import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_provider_architecture/core/database/tables/cache_table.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

/// Database connection setup.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app_cache.db'));
    return NativeDatabase.createInBackground(file);
  });
}

/// Central database managing all offline records.
@DriftDatabase(tables: [CacheTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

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
