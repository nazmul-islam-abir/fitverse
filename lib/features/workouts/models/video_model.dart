class VideoModel {
  final String id;
  final String title;
  final String url;
  final String? description;
  final String? thumbnailUrl;
  final DateTime createdAt;

  VideoModel({
    required this.id,
    required this.title,
    required this.url,
    this.description,
    this.thumbnailUrl,
    required this.createdAt,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      title: json['title'],
      url: json['video_url'],
      description: json['description'],
      thumbnailUrl: json['thumbnail_url'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  String get displayName {
    return title
        .replaceAll('.mp4', '')
        .replaceAll('.mov', '')
        .replaceAll('.avi', '')
        .replaceAll('.mkv', '')
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .trim();
  }
}
