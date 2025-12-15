class HistoryItem {
  final String label;
  final DateTime timestamp;

  HistoryItem({required this.label, required this.timestamp});

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      label: json['label'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
