import 'package:drift/drift.dart';

/// Opens database connection on the correct platform.
QueryExecutor openConnection() => throw UnsupportedError(
    'No platform-specific database connection implementation found',);
