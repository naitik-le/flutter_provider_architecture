import 'package:drift/drift.dart';
import 'package:drift/web.dart';

/// Opens connection using Web IndexedDB on Web/Chrome browser platforms.
QueryExecutor openConnection() {
  return LazyDatabase(() async {
    return WebDatabase('app_cache', logStatements: false);
  });
}
