import 'package:equatable/equatable.dart';

/// Represents a queued offline-first sync transaction.
class SyncTask extends Equatable {
  final String id;
  final String url;
  final String method; // POST, PUT, DELETE
  final String? body; // JSON request payload
  final DateTime createdAt;
  final int retryCount;

  const SyncTask({
    required this.id,
    required this.url,
    required this.method,
    this.body,
    required this.createdAt,
    this.retryCount = 0,
  });

  /// Map raw JSON to SyncTask.
  factory SyncTask.fromJson(Map<String, dynamic> json) {
    return SyncTask(
      id: json['id'] as String,
      url: json['url'] as String,
      method: json['method'] as String,
      body: json['body'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      retryCount: json['retryCount'] as int? ?? 0,
    );
  }

  /// Convert SyncTask instance to JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'url': url,
      'method': method,
      'body': body,
      'createdAt': createdAt.toIso8601String(),
      'retryCount': retryCount,
    };
  }

  /// Create copied instance with updated retry count.
  SyncTask incrementRetry() {
    return SyncTask(
      id: id,
      url: url,
      method: method,
      body: body,
      createdAt: createdAt,
      retryCount: retryCount + 1,
    );
  }

  @override
  List<Object?> get props => [id, url, method, body, createdAt, retryCount];
}
