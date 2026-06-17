class AITool {
  String name;
  String url;
  bool quotaReached;

  AITool({required this.name, required this.url, this.quotaReached = false});

  factory AITool.fromJson(Map<String, dynamic> json) {
    return AITool(
      name: json['name'],
      url: json['url'],
      quotaReached: json['quotaReached'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
      'quotaReached': quotaReached,
    };
  }
}
