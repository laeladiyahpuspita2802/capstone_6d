class UserActivityItem {
  final String action;
  final DateTime timestamp;

  UserActivityItem({
    required this.action,
    required this.timestamp,
  });

  factory UserActivityItem.fromJson(Map<String, dynamic> json) {
    return UserActivityItem(
      action: json['action'] ?? '',
      timestamp: DateTime.parse(json['timestamp']).toLocal(), // ⬅️ penting
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'action': action,
      'timestamp': timestamp.toUtc().toIso8601String(), // jika perlu dikirim balik
    };
  }
}
